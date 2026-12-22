Rails.application.config.middleware.use OmniAuth::Builder do
  provider :developer, fields: [
    :uid,
    :email,
    :name,
    :siret,
    :organization_label
  ], uid_field: :uid if Rails.env.local?

  scope = "openid email given_name usual_name siret organization_label"

  provider :proconnect, Rails.application.credentials.proconnect.to_h.merge(scope:)
end

# Make Omniauth compatible with rack_csrf
OmniAuth::AuthenticityTokenProtection.default_options(key: "csrf.token", authenticity_param: "_csrf")
