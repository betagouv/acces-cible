require "rails_helper"

RSpec.describe Checks::RunAxeOnHomepage do
  let(:check) { create(:check, :run_axe_on_homepage) }

  describe ".axe_check", :aggregate_failures do
    subject(:axe_check) { check.send(:run_axe_check) }

    let(:html_content) { "<html><head><title>Test</title></head><body>Test</body></html>" }
    let(:home_snapshot) { instance_double(PageSnapshot, html: html_content) }
    let(:axe_results) do
      {
        "violations" => [
          { "id" => "document-title" },
          { "id" => "html-has-lang" }
        ],
        "passes" => [],
        "incomplete" => [],
        "inapplicable" => []
      }
    end

    before do
      allow(check.audit.page_snapshots).to receive(:find_by).with(kind: "home").and_return(home_snapshot)
      allow(Browser).to receive(:run_script_on_html)

      allow(File).to receive(:read).and_call_original

      allow(File)
        .to receive(:read)
              .with(described_class.const_get("AXE_LOCALE_PATH"))
              .and_return("localized axe JSON")

      allow(File)
        .to receive(:read)
              .with(described_class.const_get("AXE_SOURCE_PATH"))
              .and_return("axe JS mock")

      stub_const("#{described_class}::RGAA_AXE_RULES", "mock rules")
    end

    it "runs and configures Axe with the right locale and rules" do
      axe_check

      expect(Browser)
        .to have_received(:run_script_on_html)
              .with(
                html_content,
                an_instance_of(String)
                  .and(matching(/locale: localized axe JSON/))
                  .and(matching(/values: mock rules/)),
                "axe JS mock"
              )
    end
  end

  describe "#analyze!" do
    subject(:analysis) { check.send(:analyze!) }

    let(:rule) { { "id" => "list", "nodes" => [] } }

    before { allow(check).to receive(:run_axe_check).and_return(axe_results) }

    context "when a rule is both passed and violated" do
      let(:axe_results) { { "passes" => [rule], "violations" => [rule] } }

      it "counts it as a violation" do
        expect(analysis).to include(passes: 0, violations: 1)
      end
    end

    context "when a rule is both passed and incomplete" do
      let(:axe_results) { { "passes" => [rule], "incomplete" => [rule] } }

      it "counts it as incomplete" do
        expect(analysis).to include(passes: 0, incomplete: 1)
      end
    end

    context "when a rule is both incomplete and violated" do
      let(:axe_results) { { "incomplete" => [rule], "violations" => [rule] } }

      it "counts it as a violation" do
        expect(analysis).to include(incomplete: 0, violations: 1)
      end
    end
  end

  describe "#violation_data" do
    subject(:violation_data) { check.violation_data }

    context "when data is nil" do
      before { check.data = nil }

      it "returns empty array" do
        expect(violation_data).to eq([])
      end
    end

    context "when stored axe_rule_results is empty" do
      before do
        check.data = { "axe_rule_results" => [] }
      end

      it "returns empty array" do
        expect(violation_data).to eq([])
      end
    end

    context "when stored axe_rule_results has a violation" do
      let(:violation_hash) do
        {
          "id" => "color-contrast",
          "status" => "violations",
          "impact" => "serious",
          "description" => "Color contrast issue",
          "help" => "Fix color contrast",
          "help_url" => "https://example.com/help",
          "nodes" => [
            {
              "html" => "<div>Test</div>",
              "impact" => "serious",
              "target" => ["div"],
              "failure_summary" => "Contrast ratio is too low"
            }
          ]
        }
      end

      before { check.data = { "axe_rule_results" => [violation_hash] } }

      it "maps it to an AxeRule with a symbolized status" do
        expect(violation_data).to contain_exactly(have_attributes(id: "color-contrast", status: :violations))
      end
    end

    context "when stored axe_rule_results has no violation" do
      before do
        check.data = {
          "axe_rule_results" => [
            {
              "id" => "document-title",
              "status" => "passes",
              "impact" => nil,
              "description" => "Document has a title",
              "help" => "Documents must have a title",
              "help_url" => "https://example.com/help",
              "nodes" => []
            }
          ]
        }
      end

      it "returns empty array" do
        expect(violation_data).to eq([])
      end
    end
  end

  describe "#applicable_total" do
    subject(:applicable_total) { check.applicable_total }

    context "when check is not completed" do
      before { allow(check).to receive(:completed?).and_return(false) }

      it "returns nil" do
        expect(applicable_total).to be_nil
      end
    end

    context "when check is completed" do
      before do
        allow(check).to receive(:completed?).and_return(true)
        check.passes = 10
        check.incomplete = 5
        check.violations = 3
      end

      it "returns sum of passes, incomplete, and violations" do
        expect(applicable_total).to eq(18)
      end
    end
  end

  describe "#success_rate" do
    subject(:success_rate) { check.success_rate }

    context "when check is not completed" do
      before { allow(check).to receive(:completed?).and_return(false) }

      it "returns nil" do
        expect(success_rate).to be_nil
      end
    end

    context "when check is completed" do
      before do
        allow(check).to receive(:completed?).and_return(true)
        check.passes = 15
        check.incomplete = 3
        check.violations = 2
      end

      it "calculates success rate as percentage" do
        expect(success_rate).to eq(90.0)
      end
    end
  end

  describe "#custom_badge_status" do
    subject(:badge_status) { check.custom_badge_status }

    {
      100 => :success,
      90 => :new,
      75 => :new,
      50 => :new,
      25 => :warning,
      10 => :warning,
      1 => :warning,
      0 => :error,
      nil => :error
    }.each do |rate, expected_status|
      context "when success_rate is #{rate || 'nil'}" do
        before { allow(check).to receive(:success_rate).and_return(rate) }

        it "returns #{expected_status}" do
          expect(badge_status).to eq(expected_status)
        end
      end
    end
  end

  describe "#skip?" do
    subject(:skip) { check.skip? }

    context "when the audit does not belong to a batch" do
      it { is_expected.to be false }
    end

    context "when the audit belongs to a batch running the automated test" do
      before { check.audit.update!(audit_batch: create(:audit_batch, run_axe_on_homepage: true)) }

      it { is_expected.to be false }
    end

    context "when the audit belongs to a batch skipping the automated test" do
      before { check.audit.update!(audit_batch: create(:audit_batch, run_axe_on_homepage: false)) }

      it { is_expected.to be true }
    end
  end

  describe "#tooltip?" do
    subject(:tooltip) { check.tooltip? }

    context "when check is completed" do
      before { allow(check).to receive(:completed?).and_return(true) }

      it "returns false" do
        expect(tooltip).to be false
      end
    end

    context "when check is not completed" do
      before { allow(check).to receive(:completed?).and_return(false) }

      it "returns true" do
        expect(tooltip).to be true
      end
    end
  end
end
