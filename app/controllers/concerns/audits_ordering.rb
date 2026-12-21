module AuditsOrdering
  extend ActiveSupport::Concern

  DEFAULT_COLUMN = "last_audit_at".freeze
  DEFAULT_DIRECTION = "desc".freeze
  AUDIT_INFOS = {
    "evaluator" => "users.name",
    "last_audit_at" => "audits.completed_at",
    "organization_label" => "teams.organization_label",
    "site" => "regexp_replace(sites.normalized_url, '^www[0-9]?\\.', '')",
    "tags" => "NULLIF(sites.tags_count, 0)",
  }.freeze
  CHECKS = {
    "accessibility_mention" => { type: "Checks::AccessibilityMention", states: %w[completed], value: "checks.found" },
    "accessibility_page" => { type: "Checks::FindAccessibilityPage", states: %w[completed failed errored], value: "checks.found" },
    "auditor" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "checks.data->>'auditor'" },
    "automated_tests_applicable" => { type: "Checks::RunAxeOnHomepage", states: %w[completed], value: "(checks.data->>'passes')::int + (checks.data->>'incomplete')::int + (checks.data->>'violations')::int" },
    "automated_tests_inapplicable" => { type: "Checks::RunAxeOnHomepage", states: %w[completed], value: "(checks.data->>'inapplicable')::int" },
    "automated_tests_passed" => { type: "Checks::RunAxeOnHomepage", states: %w[completed], value: "(checks.data->>'passes')::int" },
    "automated_tests_result" => { type: "Checks::RunAxeOnHomepage", states: %w[completed], value: "(checks.data->>'passes')::numeric / ((checks.data->>'passes')::int + (checks.data->>'incomplete')::int + (checks.data->>'violations')::int)" },
    "compliance_rate" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "(checks.data->>'compliance_rate')::numeric" },
    "contact_email" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "checks.data->>'contact_email'" },
    "contact_form" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "checks.data->>'contact_form'" },
    "declaration_date" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "checks.data->>'audit_date'" },
    "declaration_format" => { type: "Checks::AccessibilityPageHeading", states: %w[completed], value: "checks.conform" },
    "declaration_quality" => { type: "Checks::FindAccessibilityPage", states: %w[completed], value: "CASE WHEN checks.found THEN audits.declaration_quality_score END" },
    "declared_level" => { type: "Checks::AccessibilityMention", states: %w[completed], value: "checks.data->>'mention'" },
    "law_article" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "(checks.data->>'mentions_article')::boolean" },
    "legal_obligations" => { type: "Checks::FindAccessibilityPage", states: %w[completed], value: "CASE WHEN checks.found THEN audits.legal_obligation_score END" },
    "plan" => { type: "Checks::AnalyzePlan", states: %w[completed failed errored], value: "CASE WHEN audits.accessibility_page_url IS NOT NULL THEN checks.found END" },
    "plan_quality" => { type: "Checks::AnalyzePlan", states: %w[completed], value: "COALESCE(checks.conform, false)" },
    "reachable" => { type: "Checks::Reachable", states: %w[completed failed errored], value: "checks.found" },
    "schema" => { type: "Checks::AnalyzeSchema", states: %w[completed failed errored], value: "CASE WHEN audits.accessibility_page_url IS NOT NULL THEN checks.found END" },
    "schema_quality" => { type: "Checks::AnalyzeSchema", states: %w[completed], value: "COALESCE(checks.conform, false)" },
    "standard" => { type: "Checks::AnalyzeAccessibilityPage", states: %w[completed], value: "checks.data->>'standard'" },
  }.freeze

  included do
    helper_method :sortable_column?
  end

  private

  def column_value(column)
    return AUDIT_INFOS[column] if AUDIT_INFOS.key?(column)
    return unless CHECKS.key?(column)

    config = CHECKS[column]
    "(#{Check.where(type: config[:type]).in_state(*config[:states]).where("checks.audit_id = audits.id").select(config[:value]).to_sql})"
  end

  def sortable_column?(column)
    column_value(column).present?
  end

  def order_audits(scope)
    column = params.fetch(:sort, {}).keys.first
    column = DEFAULT_COLUMN unless sortable_column?(column)
    direction = params.dig(:sort, column).presence_in(%w[asc desc]) || DEFAULT_DIRECTION

    scope.left_joins(user: :team).order(Arel.sql("#{column_value(column)} #{direction} NULLS LAST"), id: direction)
  end
end
