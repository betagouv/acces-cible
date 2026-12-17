module AuditsFiltering
  extend ActiveSupport::Concern
  include AuditsOrdering

  private

  def scoped_audits(ids: [])
    scope = current_audits.joins(:site)
    scope = scope.latest_per_site if latest_history?
    scope = scope.where(site_id: ids) if ids.any?
    scope = filter_audits(scope)

    order_audits(scope)
  end

  def current_audits
    team_scope? ? Audit.for_team(current_user.team) : Audit.for_user(current_user)
  end

  def latest_history?
    params.dig(:filter, :history) == "latest"
  end

  def team_scope?
    params.dig(:filter, :scope) == "team"
  end

  def filter_audits(scope)
    scope = filter_by_query(scope)
    scope = filter_by_tag(scope)

    AuditColumns::FILTERABLE.each do |column|
      options = helpers.audit_filter_options(column).map { |_label, value| value.to_s }
      values = [params.dig(:filter, column)].flatten & options
      scope = scope.where("#{filter_value(column)} IN (?)", values) if values.any?
    end

    scope
  end

  def filter_value(column)
    case column
    when "declaration_date", "standard", "auditor", "contact_email", "contact_form" then "(#{column_value(column)} IS NOT NULL)"
    when "reachable" then reachable_value
    else column_value(column)
    end
  end

  def reachable_value
    status = "CASE WHEN NOT checks.found THEN 'unreachable' WHEN checks.data->>'redirect_url' IS NOT NULL THEN 'redirected' ELSE 'reachable' END"

    "(#{Checks::Reachable.done.where("checks.audit_id = audits.id").select(status).to_sql})"
  end

  def filter_by_query(scope)
    return scope if search_query.blank?

    term = "%#{search_query}%"
    scope.where("sites.normalized_url ILIKE :term OR sites.url ILIKE :term", term:)
  end

  def filter_by_tag(scope)
    return scope if selected_tag_id.blank?

    scope.joins(site: :site_tags).where(site_tags: { tag_id: selected_tag_id })
  end

  def selected_tag_id
    params.dig(:filter, :tag_id).presence
  end

  def search_query
    params.dig(:filter, :q).to_s.strip.presence
  end
end
