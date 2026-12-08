class SharedAuditsController < ApplicationController
  allow_unauthenticated_access

  # GET /shared_audits/:token
  def show
    @audit = Audit.displayable.find_signed!(params[:token], purpose: :share)
    @title = t(".title", url: @audit.site.normalized_url)
  end
end
