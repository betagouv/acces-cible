# frozen_string_literal: true

Quand("je recharge la page") do
  refresh
end

Alors("le champ {string} contient {string}") do |label, value|
  expect(page).to have_field(label, with: value)
end

Quand("je me déconnecte puis j'ouvre le {string}") do |label|
  url = find_field(label).value
  step(%(je clique sur "Se déconnecter"))
  visit url
end

Alors("la page n'est pas indexée par les moteurs de recherche") do
  expect(page).to have_css("meta[name=robots][content=noindex]", visible: :all)
end
