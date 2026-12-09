class FindAccessibilityPageService
  DECLARATION_TERMS = { "accessibilit" => 2, "rgaa" => 2, "declaration" => 1, "conform" => 1 }.freeze
  REQUIRED_DECLARATION_HEADINGS = 2
  DECLARATION_TEXT_REGEX = /d[ée]claration d['’]accessibilit[ée]/iu

  def initialize(audit)
    @audit = audit

    call
  end

  def call
    home_page_html = @audit.page_snapshots.find_by(kind: "home")&.html
    queue = prioritize_queue!
    crawler = Crawler.new(@audit.home_page_url, root_page_html: home_page_html, queue: queue)
    page = find_page(crawler, queue)

    return if page.nil?

    save_snapshot(page, @audit, "accessibility")
    @audit.update!(accessibility_page_url: page.actual_url)
  end

  private

  def prioritize_queue!
    home_page = @audit.page_for(:home)
    return [] unless home_page

    links_by_priority(home_page).map(&:href)
  end

  def find_page(crawler, queue)
    crawler.find_page do |current_page|
      save_snapshot(current_page, @audit, "accessibility_candidate")

      if required_headings_present?(current_page) || declaration_in_text?(current_page)
        true
      else
        enqueue_children(current_page, queue)
        false
      end
    end
  end

  def save_snapshot(page, audit, kind)
    Rails.logger.silence do
      audit.page_snapshots.find_or_initialize_by(kind: "accessibility_candidate").update!(
        kind:,
        requested_url: page.url,
        current_url: page.actual_url,
        html: page.html,
        status: page.status,
        error: page.error,
        content_type: page.content_type
      )
    end
  end

  def enqueue_children(page, queue)
    return unless Link.internal?(page.url, page.root)

    children_links = links_by_priority(page).first(Crawler::MAX_CRAWLED_PAGES)

    queue.concat(children_links.map(&:href))
  end

  def required_headings_present?(current_page)
    matching_headings = current_page.headings.select do |heading|
      Checks::AccessibilityPageHeading.expected_headings.any? do |required_heading|
        fuzzy_match?(heading, required_heading)
      end
    end

    matching_headings.size >= REQUIRED_DECLARATION_HEADINGS
  end

  def declaration_in_text?(page)
    dom = page.dom.dup
    dom.css("a").remove
    dom.text.match?(DECLARATION_TEXT_REGEX)
  end

  def fuzzy_match?(a, b)
    StringComparison.match?(a, b, ignore_case: true, fuzzy: 0.8)
  end

  def links_by_priority(page)
    excluded_urls = [page.url, @audit.site.url, @audit.home_page_url].map { |url| Link.url_without_scheme_and_www(url) }
    links = page.links
                .reject { |link| link.href.to_s.match?(Browser::BLOCKED_DOMAIN_PATTERN) }
                .reject { |link| Link.parse(link.href).query.blank? && Link.url_without_scheme_and_www(link.href).in?(excluded_urls) }

    (
      links.select { |link| link.text.match?(Checks::AccessibilityMention::MENTION_REGEX) } +
        links.select { |link| declaration_term_count(link) }
             .sort_by { |link| [-declaration_term_count(link), links.index(link)] }
    ).uniq(&:href)
  end

  def declaration_term_count(link)
    normalized_text = I18n.transliterate(link.text).downcase
    normalized_href = I18n.transliterate(link.href).downcase

    [normalized_href, normalized_text].sum { |string| DECLARATION_TERMS.sum { |term, weight| string.include?(term) ? weight : 0 } }.nonzero?
  end
end
