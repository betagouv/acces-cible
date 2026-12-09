module Checks
  class AnalyzePlan < Check
    store_accessor :data, :link_url, :link_text, :link_misplaced, :years, :reachable, :valid_years, :text
    include AccessibilityDocumentAnalyzer

    MAX_YEAR_GAP = 1
    PRIORITY = 24
    # Matches various forms of "plan" accessibility links:
    # - "plan(s) annuel(s) 2025(-2026)"
    # - "plan(s) annuel(s) (de/d') accessibilité (numérique)"
    # - "plan(s) (2025) d'action(s)", also joined as "plandaction"
    # - "PlanAnnuel" joined in file names
    PATTERN = /
      plans?\s*
      (?:
        annuels?\s+\d{4}(?:\s*[-–]\s*\d{4})?|
        annuels?\s*(?:de\s+(?:mise\s+en\s+|l['’])?|d['’]?)?accessibilit[eé](?:\s+num[eé]rique)?(?:\s+\d{4}(?:\s*[-–]\s*\d{4})?)?|
        (?:\d{4}\s+)?d?['’]?actions?(?:\s+\d{4}(?:\s*[-–]\s*\d{4})?)?
      )|
      plans?annuels?\b
    /xi
  end
end
