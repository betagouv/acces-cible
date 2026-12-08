module Checks
  class AnalyzeSchema < Check
    store_accessor :data, :link_url, :link_text, :link_misplaced, :years, :reachable, :valid_years, :text
    include AccessibilityDocumentAnalyzer

    PRIORITY = 23
    MAX_YEAR_GAP = 2
    # Matches various forms of "schéma/schema" accessibility links:
    # - "schéma (pluri)annuel (de/d') accessibilité (numérique)" or "schéma pluriannuel RGAA"
    # - "schéma d'accessibilité numérique/pluriannuel"
    # - "accessibilité numérique — schéma annuel" (with various dash types)
    PATTERN = /
      sch[eé]mas?\s*
      (?:
        (?:pluri-?)?annuels?\s+\d{4}(?:\s*[-–]\s*\d{4})?|
        (?:pluri-?)?annuels?\s*(?:de\s+(?:mise\s+en\s+|l['’])?|d['’]?)?accessibilit[eé](?:\s+num[eé]rique)?(?:\s+\d{4}(?:\s*[-–]\s*\d{4})?)?|
        pluri-?annuels?\s+rgaa(?:\s+\d{4}(?:\s*[-–]\s*\d{4})?)?|
        d['’]?accessibilit[eé]\s+(?:num[eé]rique|pluri-?annuel)(?:\s+\d{4}(?:\s*[-–]\s*\d{4})?)?
      )|
      accessibilit[eé]\s+num[eé]rique\s+[—–-]\s+sch[eé]ma\s+annuel(?:\s+\d{4}(?:\s*[-–]\s*\d{4})?)?
    /xi
  end
end
