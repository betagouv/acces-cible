require "rails_helper"

RSpec.describe FindAccessibilityPageService do
  subject(:service) { described_class.new(audit) }

  let(:root_url) { "https://example.com" }
  let(:home_page_html) { '<a href="/accessibilite">Accessibilité</a>' }
  let(:site) { create(:site, url: root_url) }
  let(:audit) { create(:audit, :without_checks, site:, home_page_url: root_url) }

  describe ".call" do
    let(:matching_page_url) { "https://example.com/accessibility" }
    let(:matching_page_html) do
      "<html><body><h1>#{Checks::AccessibilityPageHeading.expected_headings[0]}</h1><h1>#{Checks::AccessibilityPageHeading.expected_headings[1]}</h1></body></html>"
    end
    let(:matching_page) do
      instance_double(Page,
                      url: matching_page_url,
                      actual_url: matching_page_url,
                      html: matching_page_html,
                      status: 200,
                      error: nil,
                      content_type: "text/html",
                      headings: Checks::AccessibilityPageHeading.expected_headings.first(2))
    end
    let(:crawler) { instance_double(Crawler) }

    before do
      create(:page_snapshot, audit:, kind: "home", html: home_page_html)
      allow(Crawler).to receive(:new).and_return(crawler)
    end

    context "when a valid accessibility page is found" do
      it "finds and updates the accessibility page" do
        allow(crawler).to receive(:find_page).and_return(matching_page)

        described_class.new(audit)

        expect(audit.reload.accessibility_page_url).to eq(matching_page_url)
      end

      it "stores a page snapshot with the fetched page's data" do
        allow(crawler).to receive(:find_page).and_return(matching_page)

        described_class.new(audit)

        expect(audit.page_snapshots.find_by(kind: "accessibility")).to have_attributes(
                                                                         requested_url: matching_page_url,
                                                                         current_url: matching_page_url,
                                                                         html: matching_page_html,
                                                                         status: 200,
                                                                         content_type: "text/html"
                                                                       )
      end
    end

    context "when several pages are crawled" do
      let(:blocked_page) do
        Page.new(url: "https://example.com/declaration", status: 403,
                 error: { type: "Ferrum::StatusError", message: "Request to https://example.com/declaration failed (net::ERR_HTTP_RESPONSE_CODE_FAILURE)" })
      end

      let(:contact_page) { Page.new(url: "https://example.com/contact", status: 200, html: "<h1>Contact</h1>") }

      it "keeps only the found page as the accessibility snapshot" do
        allow(crawler).to receive(:find_page).and_yield(blocked_page).and_yield(matching_page).and_return(matching_page)

        described_class.new(audit)

        expect(audit.page_snapshots.where.not(kind: "home").pluck(:kind, :requested_url)).to eq(
          [["accessibility", matching_page_url]]
        )
      end

      it "keeps the last crawled page as a candidate when no page is found" do
        allow(crawler).to receive(:find_page).and_yield(contact_page).and_yield(blocked_page).and_return(nil)

        described_class.new(audit)

        expect(audit.page_snapshots.where.not(kind: "home").pluck(:kind, :requested_url, :status)).to eq(
          [["accessibility_candidate", "https://example.com/declaration", 403]]
        )
      end
    end

    context "when prioritizing links" do
      let(:home_page_html) do
        <<-HTML
          <html lang="fr">
            <body>
              <a href="/contact">Contact</a>
              <a href="/accessibilite">Accessibilité</a>
              <a href="/RGAA">Référentiel</a>
              <a href="/declaration">Déclaration d'accessibilité</a>
              <a href="/declaration-accessibilite">Accessibilité : non conforme</a>
            </body>
          </html>
        HTML
      end

      let(:expected_link_list) { %w[https://example.com/declaration-accessibilite https://example.com/accessibilite https://example.com/declaration https://example.com/RGAA] }

      it "prioritizes links correctly in the crawler" do
        allow(crawler).to receive(:find_page).and_return(nil)

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: expected_link_list)
      end
    end

    context "when multiple accessibility pages exist" do
      let(:home_page_html) do
        <<-HTML
          <html lang="fr">
            <body>
              <a href="/accessibilite-et-inclusion">Accessibilité et inclusion</a>
              <a href="/accessibilite-et-voirie">Accessibilité et voirie</a>
              <a href="/accessibilite-conformite-partielle">Accessibilité - Conformité partielle</a>
            </body>
          </html>
        HTML
      end

      let(:expected_link_list) { %w[https://example.com/accessibilite-conformite-partielle https://example.com/accessibilite-et-inclusion https://example.com/accessibilite-et-voirie] }

      it "ranks the URLs matching the most terms first" do
        allow(crawler).to receive(:find_page).and_return(nil)

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: expected_link_list)
      end
    end

    context "when a link has accented French text but an unrelated href" do
      let(:home_page_html) do
        <<-HTML
          <html lang="fr">
            <body>
              <a href="/mentions-legales">Voir notre déclaration</a>
              <a href="/random">Voir notre déclaration accessibilité</a>
              <a href="/contact">Contact</a>
            </body>
          </html>
        HTML
      end

      let(:expected_link_list) { %w[https://example.com/random https://example.com/mentions-legales] }

      it "includes the link based on its accented text" do
        allow(crawler).to receive(:find_page).and_return(nil)

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: expected_link_list)
      end
    end

    context "when the homepage contains an external accessibility link" do
      let(:home_page_html) do
        "<a href=\"https://external.example.org/accessibilite\">Déclaration d'accessibilité</a>"
      end

      let(:expected_link_list) do
        ["https://external.example.org/accessibilite"]
      end

      it "adds the external link to the prioritized queue" do
        allow(crawler).to receive(:find_page).and_return(nil)

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: expected_link_list)
      end
    end

    context "when a crawled page is not the declaration" do
      let(:audit) { create(:audit, :without_checks, site:, home_page_url: "https://www.example.com/redirection") }
      let(:home_page_html) { "" }
      let(:crawled_page) { Page.new(url: "https://example.com/a", html: crawled_page_html) }
      let(:crawled_page_html) do
        <<-HTML
          <a href="https://example.com/">Accessibilité</a>
          <a href="https://example.com/redirection">Accessibilité</a>
          <a href="https://example.com/a">Accessibilité</a>
          <a href="https://example.com/a11y">Accessibilité</a>
        HTML
      end

      it "does not enqueue home, redirection and page url" do
        allow(crawler).to receive(:find_page) do |&block|
          block.call(crawled_page)
          nil
        end

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(audit.home_page_url, root_page_html: home_page_html, queue: ["https://example.com/a11y"])
      end
    end

    context "when a crawled external page is not the declaration" do
      let(:home_page_html) { "" }
      let(:crawled_page) { Page.new(url: "https://external.example.org/a", root: root_url, html: crawled_page_html) }
      let(:crawled_page_html) { '<a href="https://external.example.org/accessibilite">Accessibilité : totalement conforme</a>' }

      it "does not enqueue its links" do
        allow(crawler).to receive(:find_page) do |&block|
          block.call(crawled_page)
          nil
        end

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: [])
      end
    end

    context "when the declaration link only differs from the home page by its query" do
      let(:home_page_html) { '<a href="/?page_id=1">Déclaration d\'accessibilité</a>' }

      it "keeps the link" do
        allow(crawler).to receive(:find_page).and_return(nil)

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: ["https://example.com/?page_id=1"])
      end
    end

    context "when the homepage contains a link to a blocked domain" do
      let(:home_page_html) do
        <<-HTML
          <a href="https://twitter.com/share?url=https://example.com/accessibilite">Partager sur Twitter</a>
          <a href="/accessibilite">Accessibilité</a>
        HTML
      end

      it "excludes the link" do
        allow(crawler).to receive(:find_page).and_return(nil)

        described_class.new(audit)

        expect(Crawler).to have_received(:new).with(root_url, root_page_html: home_page_html, queue: ["https://example.com/accessibilite"])
      end
    end

    it "does nothing if no page is found" do
      allow(crawler).to receive(:find_page).and_return(nil)

      described_class.new(audit)

      expect(audit.reload.accessibility_page_url).to be_nil
      expect(audit.page_snapshots.where(kind: "accessibility")).to be_empty
    end
  end

  describe "#declaration_in_text?" do
    subject { described_class.allocate.send(:declaration_in_text?, page) }

    let(:page) { Page.new(url: "https://example.com/accessibilite", html:) }

    context "when the page contains the declaration text" do
      let(:html) { "<p>Cette déclaration d’accessibilité s'applique au site de la Mairie de Paris.</p>" }

      it { is_expected.to be(true) }
    end

    context "when only a link contains the declaration text" do
      let(:html) { "<h1>Mentions légales</h1><footer><a href='/accessibilite'>Déclaration d'accessibilité</a></footer>" }

      it { is_expected.to be(false) }
    end

    context "when the page does not contain the declaration text" do
      let(:html) { "<h1>Déclaration de conformité</h1>" }

      it { is_expected.to be(false) }
    end
  end
end
