module AccessibilityDocumentAnalyzer
  extend ActiveSupport::Concern

  REQUIREMENTS = Check::REQUIREMENTS + [:find_accessibility_page]
  YEAR_PATTERN = /20\d{2}/

  included do
    def years_how_to_fix
      scope = "checks.#{model_name.element}"
      return t("#{scope}.years_not_found_how_to_fix") if years.blank?
      return t("#{scope}.obsolete_how_to_fix") if years.last < Date.current.year
      return t("#{scope}.future_how_to_fix") if years.first > Date.current.year

      t("#{scope}.range_how_to_fix")
    end

    private

    def analyze!
      link = find_link
      text_in_main = find_text_in_main
      return unless link || text_in_main

      years = extract_valid_years(link&.text, link&.href, text_in_main)

      {
        years:,
        link_url: link&.href,
        link_text: link&.text,
        link_misplaced: link ? !link_between_headings : nil,
        valid_years: within_range?(years),
        reachable: Browser.reachable?(link&.href),
        text: link ? nil : text_in_main
      }
    end

    def within_range?(years)
      return false if years.blank?
      return false if years.last - years.first > self.class::MAX_YEAR_GAP

      Date.current.year.between?(years.first, years.last)
    end


    def find_link
      return unless accessibility_page

      accessibility_page.links(skip_files: false, main_content: true)
                        .select { |link| link.text.match? self.class::PATTERN }
                        .max_by { |link| extract_valid_years(link.text) }
    end

    def link_between_headings
      return unless accessibility_page

      accessibility_page.links(skip_files: false, between_headings: [:previous, "État de conformité"], main_content: true)
                        .select { |link| link.text.match? self.class::PATTERN }
                        .max_by { |link| extract_valid_years(link.text) }
    end

    def find_text_in_main
      return unless accessibility_page

      accessibility_page.text(main_content: true)
                        .scan(self.class::PATTERN)
                        .flatten
                        .compact
                        .max_by { |match| extract_valid_years(match) }
    end

    def all_passed?
      link_url && valid_years && reachable
    end

    def custom_badge_status
      if all_passed?
        :success
      elsif link_url.present? || text.present?
        :warning
      else
        :error
      end
    end

    def custom_badge_text
      if all_passed?
        t("checks.#{model_name.element}.all_passed")
      elsif years.present? && !valid_years
        t("checks.#{model_name.element}.invalid_years")
      elsif years.blank? && (link_url.present? || text.present?)
        t("checks.#{model_name.element}.years_not_found")
      elsif text.present?
        t("checks.#{model_name.element}.in_main_text")
      else
        t("checks.#{model_name.element}.link_not_found")
      end
    end


    def compute_found
      !data.nil?
    end

    def compute_conform
      all_passed?
    end

    def extract_valid_years(*sources)
      sources
        .compact
        .map { |source| source.to_s.scan(YEAR_PATTERN).map(&:to_i).uniq.sort }
        .find(&:any?) || []
    end
  end
end
