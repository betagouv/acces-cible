module AuditsHelper
  def obligation_badge(check)
    badge(**AuditColumns.obligation(check))
  end

  def obligation_comment(check)
    return if check.conform? || !check.found?

    case check
    when Checks::FindAccessibilityPage then t("checks.find_accessibility_page.external_explanation")
    when Checks::AnalyzeSchema then t("checks.analyze_schema.in_main_text") if check.text.present?
    when Checks::AnalyzePlan then t("checks.analyze_plan.in_main_text") if check.text.present?
    else
      muted_dash
    end
  end

  def obligation_value(check)
    case check
    when Checks::FindAccessibilityPage
      return muted_dash unless check.found?

      external_link_to(check.url, t("checks.find_accessibility_page.link_to_page"))
    when Checks::AccessibilityMention
      check.found? ? truncated_value("#{check.mention_text}") : muted_dash
    when Checks::AnalyzeSchema, Checks::AnalyzePlan
      if check.link_url.present?
        label = check.link_text.presence || check.link_url
        external_link_to(check.link_url, truncated(label), label:)
      else
        truncated_value(check.text).presence || muted_dash
      end
    else
      muted_dash
    end
  end

  def presence_badge(present)
    badge(**AuditColumns.presence(present))
  end

  def validity_badge(check)
    return presence_badge(false) unless check.found?

    badge(**AuditColumns.validity(check.conform))
  end

  def validity_value(check)
    case check
    when Checks::AccessibilityPageHeading
      return muted_dash unless check.completed? && check.comparison.present?

      safe_join(check.human_explanation.split("\n"), tag.br)
    when Checks::AnalyzeSchema, Checks::AnalyzePlan
      check.years.present? ? check.years.join("-") : muted_dash
    else
      muted_dash
    end
  end

  def validity_comment(check)
    return nil if check.valid_years || !check.found?

    case check
    when Checks::AnalyzeSchema, Checks::AnalyzePlan then check.years_how_to_fix
    else
      muted_dash
    end
  end

  def page_heading_levels(check)
    check.page_headings.to_h { |level, heading| [heading, level] }
  end

  def headings_fix_hints(check)
    statuses = check.heading_statuses
    hints = []
    hints << t("audits.show.headings_fix.missing") if statuses.any?(&:missing?)
    hints << t("audits.show.headings_fix.incorrect_level") if statuses.any?(&:incorrect_level?)
    hints << t("audits.show.headings_fix.incorrect_order") if statuses.any?(&:incorrect_order?)

    hints
  end

  def heading_issues(check)
    statuses = check.heading_statuses
    missing = statuses.count(&:missing?)
    levels = statuses.count(&:incorrect_level?)
    orders = statuses.count(&:incorrect_order?)

    issues = []
    issues << t("audits.modals.headings.missing_alert", count: missing) if missing.positive?
    issues << t("audits.modals.headings.incorrect_level_alert", count: levels) if levels.positive?
    issues << t("audits.modals.headings.incorrect_order_alert", count: orders) if orders.positive?
    issues
  end

  def declaration_template_link
    external_link_to(Checks::AccessibilityPageHeading::TEMPLATE_URL, t("audits.modals.headings.template_link"))
  end

  def declaration_level_offset_notice(check)
    return if check.heading_offset.zero?

    section_level = check.heading_statuses.map(&:expected_level).min
    t("audits.modals.headings.level_offset", expected: section_level, found: section_level + check.heading_offset)
  end

  def heading_severity(heading_status)
    case
    when heading_status.ok? then :success
    when heading_status.warning? then :warning
    else :error
    end
  end

  def heading_status_badge(heading_status)
    badge(status: heading_severity(heading_status), text: heading_status.message)
  end

  def found_level_badge(level)
    return muted_dash unless level

    badge(status: nil, text: "H#{level}", no_icon: true)
  end

  def expected_level_badge(heading_status, offset:)
    return muted_dash unless heading_status.missing? || heading_status.incorrect_level?

    badge(status: heading_severity(heading_status), text: "H#{heading_status.expected_level + offset}", no_icon: true)
  end

  def automated_test_status_badge(automated_test_result)
    status = automated_test_result[:status]
    label = t("audits.show.status_#{status}")

    case status
    when :violations then dsfr_badge(status: :error, html_attributes: { class: "fr-badge--sm fr-mb-0" }) { label }
    when :passes then dsfr_badge(status: :success, html_attributes: { class: "fr-badge--sm fr-mb-0" }) { label }
    else tag.p(label, class: "fr-badge fr-badge--sm fr-badge--no-icon fr-mb-0")
    end
  end

  def results_bar_segment_widths(counts_by_status, total_count)
    return {} if total_count.zero?

    counts_by_status.transform_values { |count| (count.fdiv(total_count) * 20).round * 5 }
  end

  def star_rating(filled:, total:, color:, label:, size: :m)
    filled_star_count = filled.floor
    has_half_star = filled - filled_star_count >= 0.5

    tag.span(class: "star-rating star-rating--#{color} star-rating--#{size}", role: "img", "aria-label": t("audits.show.rating_aria_label", label:, filled:, total:)) do
      safe_join(Array.new(total) { |position| tag.i("★", class: star_modifier_class(position, filled_star_count, has_half_star)) })
    end
  end

  def audit_cell(audit, column)
    value = AuditColumns.value(audit, column)
    return tag.td(muted_dash, class: "fr-cell--center") if value == AuditColumns::DASH

    case column
    when "site" then tag.th(site_link(audit.site))
    when "evaluator", "organization_label" then tag.td(truncated_value(value))
    when "last_audit_at" then tag.td(audit_date_link(audit))
    when "tags" then tag.td(site_tags(audit.site), class: "fr-cell--multiline")
    else tag.td(audit_cell_content(column, value), class: "fr-cell--center")
    end
  end

  def audit_filter_options(column)
    case column
    when "reachable" then %w[reachable unreachable redirected].map { [t("audits.modals.filters.choices.#{it}"), it] }
    when "declared_level" then %w[totalement partiellement non].map { [t("audits.modals.filters.choices.#{it}"), it] }
    when "legal_obligations" then (0..4).map { [safe_join([tag.span(it, class: "score-value"), star_rating(filled: it, total: 4, color: "blue", label: t("audits.audit.legal_obligations"), size: :s)], " "), it] }
    when "declaration_quality" then %w[0 0.5 1 1.5 2 2.5 3 3.5 4].map { [safe_join([tag.span(it, class: "score-value"), star_rating(filled: it.to_f, total: 4, color: "gold", label: t("audits.audit.declaration_quality"), size: :s)], " "), it] }
    when "declaration_format", "schema_quality", "plan_quality" then [[t("shared.valid"), true], [t("shared.invalid"), false]]
    when "accessibility_page", "accessibility_mention", "declaration_date", "contact_email" then [[t("audits.modals.filters.choices.present_feminine"), true], [t("audits.modals.filters.choices.absent_feminine"), false]]
    else [[t("shared.present"), true], [t("shared.absent"), false]]
    end
  end

  def http_status_label(status)
    reason = HTTP::Response::Status.new(status).reason
    reason ? "#{status} #{reason}" : status.to_s
  end

  def not_auditable_title(snapshot)
    if snapshot&.responded?
      t("audits.show.not_auditable.http_error.title")
    else
      t("audits.show.not_auditable.unreachable.title")
    end
  end

  def not_auditable_intro(audit)
    url = audit.site.normalized_url
    snapshot = audit.home_page_snapshot
    return t("audits.show.not_auditable.unreachable.intro", site: url) unless snapshot&.responded?

    t("audits.show.not_auditable.http_error.intro", site: url, status: http_status_label(snapshot.status))
  end

  def http_error_advice(status)
    case status
    when 401, 403, 429 then t("audits.show.not_auditable.http_error.advice.access_denied")
    when 404, 410 then t("audits.show.not_auditable.http_error.advice.not_found")
    when 500.. then t("audits.show.not_auditable.http_error.advice.server_error")
    else t("audits.show.not_auditable.http_error.advice.other")
    end
  end

  def site_link(site)
    site_label = t("audits.audit.row_label", url: site.normalized_url)

    dsfr_link_to(truncated(site.normalized_url), site_path(site), class: "ac-row-link__above", "aria-label": site_label, title: site_label)
  end

  private

  def audit_cell_content(column, value)
    case column
    when "legal_obligations" then star_rating(filled: value, total: 4, color: "blue", label: t("audits.audit.legal_obligations"))
    when "declaration_quality" then star_rating(filled: value, total: 4, color: "gold", label: t("audits.audit.declaration_quality"))
    else value.is_a?(Hash) ? badge(**value) : value
    end
  end

  def audit_date_link(audit)
    local_time = audit.created_at.in_time_zone
    date = l(local_time, format: :complete)
    label = t("audits.audit.audit_label", url: audit.site.normalized_url, date:)

    dsfr_link_to site_audit_path(audit.site, audit), class: "ac-row-link__stretched", "aria-label": label do
      time_tag local_time, date
    end
  end

  def site_tags(site)
    names = site.tags.collect(&:name)

    safe_join([
                *names.take(3).map { dsfr_tag(title: it.truncate(ApplicationHelper::TRUNCATION_LENGTH), size: :sm) },
                (dsfr_tooltip(t("shared.x_more", x: names.size - 3), type: :link, title: names[3..].to_sentence) if names.size > 3)
              ])
  end

  def star_modifier_class(position, filled_star_count, has_half_star)
    if position < filled_star_count
      "filled"
    elsif position == filled_star_count && has_half_star
      "half-filled"
    end
  end
end
