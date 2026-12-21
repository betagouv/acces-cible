# frozen_string_literal: true

def fake_auth_hash(email, siret, org, name)
  user = FactoryBot.build(:user, email:, siret:, name:)

  OmniAuth::AuthHash.new(
    {
      provider: "proconnect-cucumber",
      uid: user.uid,
      info: {
        email: user.email,
        name: user.name
      },
      extra: {
        raw_info: {
          siret: user.siret,
          organization_label: org
        }
      }
    }
  )
end

Quand("je suis {string} avec pour email {string} et le SIRET {int} de l'organisation {string}") do |name, email, siret, org|
  OmniAuth.config.mock_auth[:proconnect] = fake_auth_hash(email, siret, org, name)
end

Quand("je me pro-connecte") do
  steps %(
    Quand je me rends sur la page d'accueil
    Et que je clique sur "Se connecter"
    Et que je clique sur "S'identifier avec ProConnect"
  )
end
