require "rails_helper"

RSpec.describe "Shared audits" do
  let(:audit) { create(:audit) }

  describe "GET /shared_audits/:token" do
    it "returns success without a session" do
      get shared_audit_path(audit.signed_id(purpose: :share))

      expect(response).to have_http_status(:ok)
    end

    it "returns not found for the audit id" do
      get shared_audit_path(audit.id)

      expect(response).to have_http_status(:not_found)
    end
  end
end
