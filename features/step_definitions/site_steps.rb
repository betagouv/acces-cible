# frozen_string_literal: true

def current_user
  @current_user ||= User.find_by(email: OmniAuth.config.mock_auth[:proconnect][:info][:email])
end

def team
  current_user.team
end

def fake_html
  <<~HTML
    <html>
      <head>
        <title>Site title</title>
      </head>
      <body>
        <h1>Hello</h1>
      </body>
    </html>
  HTML
end

Quand("je rajoute un site {string} qui renvoie une réponse HTML normale") do |url|
  steps %(
   Sachant que le site "#{url}" renvoie une réponse HTML normale
   Et que je rajoute un site "#{url}"
  )
end

Sachantque("les sites suivants renvoient des réponses HTML normales pour leur page d'accueil et leur déclaration d'accessibilité :") do |table|
  table.raw.flatten.each do |url|
    steps %(
      Sachant que le site "#{url}" renvoie une réponse HTML normale pour la page d'accueil
      Et que le site "#{url}" renvoie une réponse HTML normale pour la déclaration d'accessibilité
    )
  end
end

# FIXME: because Chrome goes through the "real" network, we cannot use
# Webmock to mock the requests: Webmock will hijack `net/http` and
# other low-level Ruby network libraries but not the actual network,
# which means our test Chrome does go fetch actual websites. A good
# solution would be using toxiproxy[1] to feed as a proxy to
# Chrome and then mock responses + potential outages, etc.
#
# [1]: https://github.com/Shopify/toxiproxy

# In the meantime mock our Browser.get method instead but that is NOT
# NICE and we should do something about it soon.
Sachantque("le site {string} renvoie une réponse HTML normale pour la page d'accueil") do |url|
  allow(Browser)
    .to receive(:get)
          .with(url)
          .and_return(
            body: fake_html,
            status: 200,
            content_type: "text/html",
            current_url: url
          )
end

Sachantque("le site {string} redirige vers {string}") do |url, redirect_url|
  allow(Browser)
    .to receive(:get)
          .with(url)
          .and_return(
            body: fake_html,
            status: 200,
            content_type: "text/html",
            current_url: redirect_url
          )
end

Sachantque("le site {string} répond avec le code HTTP {int}") do |url, status|
  allow(Browser)
    .to receive(:get)
          .with(url)
          .and_return(
            body: fake_html,
            status:,
            error: nil,
            content_type: "text/html",
            current_url: url
          )
end

Sachantque("le chargement du site {string} échoue avec l'erreur {string}") do |url, net_error|
  allow(Browser)
    .to receive(:get)
          .with(url)
          .and_return(
            body: nil,
            status: nil,
            error: { type: "Ferrum::StatusError", message: "Request to #{url} failed (#{net_error})" },
            content_type: nil,
            current_url: nil
          )
end

Sachantque("le site {string} ne répond pas") do |url|
  allow(Browser).to receive(:get).with(url).and_return({})
end

Sachantque("le site {string} renvoie {string} pour la page d'accueil") do |url, html|
  allow(Browser)
    .to receive(:get)
          .with(url)
          .and_return(
            body: html,
            status: 200,
            content_type: "text/html",
            current_url: url
          )
end

Sachantque("l'adresse {string} renvoie {string}") do |url, html|
  allow(Browser)
    .to receive(:get)
          .with(url)
          .and_return(
            body: html,
            status: 200,
            content_type: "text/html",
            current_url: url
          )
end

Sachantque("le site {string} renvoie {string} pour la déclaration d'accessibilité") do |url, str|
  step(%(le site "#{url}" renvoie "#{str}" à l'adresse "#{url}/accessibilité" pour la déclaration d'accessibilité))
end

Sachantque("le site {string} renvoie {string} à l'adresse {string} pour la déclaration d'accessibilité") do |_url, str, declaration_url|
  page = Page.new(url: declaration_url, root: declaration_url, html: str)

  allow(Crawler).to receive(:new).and_return(instance_double(Crawler, find_page: page))
end

Quand("le site {string} ne trouve pas de page d'accessibilité") do |string|
  allow(Crawler).to receive(:new).and_return(instance_double(Crawler, find_page: nil))
end

Sachantque("le site {string} renvoie une réponse HTML normale pour la déclaration d'accessibilité") do |url|
  step(%(le site "#{url}" renvoie "#{fake_html}" pour la déclaration d'accessibilité))
end

Quand("je coche {string} pour {string}") do |option, fieldset|
  within("#filters-modal fieldset", text: fieldset) do
    check option
  end
end

Quand("je filtre par étiquette {string}") do |tag|
  steps %(
    Quand je sélectionne "#{tag}" pour "Filtrer par étiquette"
    Et que je clique sur "Rechercher un site"
  )
end

Quand("je recherche {string}") do |term|
  fill_in "Rechercher un site", with: term
  click_button "Rechercher un site"
end

Quand("je rajoute un site {string}") do |url|
  steps %(
    Quand je choisis "Mes évaluations" dans le menu principal
    Et que je clique sur "Lancer une évaluation"
    Et que je choisis "Saisir des adresses"
    Et que je clique sur "Continuer"
    Et que je remplis "Adresse du site" avec "#{url}"
    Et que je clique sur "Continuer"
    Et que je clique sur "Continuer"
    Et que je clique sur "Lancer l'évaluation"
    Et que le lancement est terminé
    Et que je choisis "Mes évaluations" dans le menu principal
    Et que je clique sur "#{Link.url_without_scheme_and_www(url)}"
  )
end

Quand("je rajoute un site {string} sans lancer les tests automatiques") do |url|
  steps %(
    Quand je choisis "Mes évaluations" dans le menu principal
    Et que je clique sur "Lancer une évaluation"
    Et que je choisis "Saisir des adresses"
    Et que je clique sur "Continuer"
    Et que je remplis "Adresse du site" avec "#{url}"
    Et que je clique sur "Continuer"
    Et que je clique sur "Continuer"
    Et que je décoche "Lancer les tests automatiques sur la page d'accueil"
    Et que je clique sur "Lancer l'évaluation"
    Et que toutes les tâches de fond sont terminées
    Et que je recharge la page
    Et que je clique sur "#{Link.url_without_scheme_and_www(url)}"
  )
end

Quand("je possède un site {string} avec des données") do |url|
  site = FactoryBot.create(:site, :with_data, url:, team:)
  site.last_audit.update!(user: current_user)
end

Quand("je crée l'étiquette {string} pour le site {string}") do |tag, site|
  within(find("li", text: site)) do
    fill_in "Nouvelle étiquette", with: tag
    click_button "Ajouter"
  end
end

Alors("l'étiquette {string} est sélectionnée pour le site {string}") do |tag, site|
  within(find("li", text: site)) do
    expect(page).to have_checked_field(tag)
  end
end

Quand("le site {string} a les étiquettes {string}") do |url, tags_str|
  site = team.sites.find_by(url:)
  tag_names = tags_str.split(",").map(&:strip)
  tag_names.each do |name|
    tag = FactoryBot.create(:tag, name:, team:)
    site.tags << tag
  end
end

Alors("la page contient un lien vers {string}") do |url|
  url_without_scheme_and_www = Link.url_without_scheme_and_www(url)
  expect(page).to have_content(url_without_scheme_and_www)
end

Alors("la page contient un tableau") do
  expect(page).to have_css("table")
end

Alors("le tableau {string} contient la colonne {string}") do |caption, column|
  within_table(caption) { expect(page).to have_css("thead th", exact_text: column) }
end

Alors("le tableau {string} ne contient pas la colonne {string}") do |caption, column|
  within_table(caption) { expect(page).to have_no_css("thead th", exact_text: column) }
end

Alors("le tableau {string} contient les colonnes :") do |caption, table|
  within_table(caption) do
    table.raw.flatten.each { |column| expect(page).to have_css("thead th", exact_text: column) }
  end
end

Alors('la carte {string} indique {string}') do |title, str|
  expect(find("section.bordered-card", text: title)).to have_content(str)
end

Alors('la carte {string} n\'indique pas {string}') do |title, str|
  expect(find("section.bordered-card", text: title)).not_to have_content(str)
end

Alors("la mise en avant {string} contient un lien {string}") do |title, link|
  expect(find(".fr-callout", text: title)).to have_link(link)
end

Alors('le résumé {string} indique {string}') do |label, str|
  expect(find(".summary-section", text: label)).to have_content(str)
end

Alors('la vérification {string} de la carte {string} indique {string}') do |check_name, card_title, str|
  card = find("section.bordered-card", text: card_title)
  expect(card.find("th", text: check_name).ancestor("tr")).to have_content(str)
end

Alors('la vérification {string} de la carte {string} contient un lien vers {string}') do |check_name, card_title, href|
  card = find("section.bordered-card", text: card_title)
  expect(card.find("th", text: check_name).ancestor("tr")).to have_link(href: href)
end

Alors('le tableau des titres contient :') do |table|
  within("#headings-modal") do
    table.diff!(all("tr").map { |row| row.all("th, td").map(&:text) }, surplus_row: false)
  end
end

Quand("je choisis {string} dans le menu principal") do |item|
  within("nav[aria-label='Menu principal']") do
    click_link_or_button(item)
  end
end

Alors('la page retourne un CSV dont une ligne commence par {string}') do |str|
  expect(page.body.lines.one? { |line| line.start_with?(str) }).to be_truthy
end

Alors('la page retourne un CSV qui contient strictement les sites {string}') do |str|
  sites = str.delete(' ').split(",")
  expect(page.body.lines.count).to eq(sites.count + 1)

  sites.each do |site|
    expect(page.body.lines.one? { |line| line.start_with?(site) }).to be_truthy
  end
end

Sachantque("nous sommes en {int}") do |year|
  travel_to Time.zone.local(year, 6, 1)
end

Quand("je coche toutes les cases de la modale des colonnes") do
  within("#columns-modal") do
    all(:checkbox).each(&:check)
  end
end

Sachantque("les documents suivants sont joignables :") do |table|
  allow(Browser).to receive(:reachable?).and_call_original
  table.raw.flatten.each { |url| allow(Browser).to receive(:reachable?).with(url).and_return(true) }
end

Alors("les colonnes {string} et {string} du tableau {string} contiennent dans l'ordre :") do |first_column, second_column, caption, table|
  within_table(caption) do
    headers = all("thead th").map(&:text)
    rows = all("tbody tr").map do |row|
      cells = row.all("th, td")
      [first_column, second_column].map do |column|
        cell = cells[headers.index(column)]
        rating = cell.first("[role=img]", minimum: 0)
        rating ? rating["aria-label"] : cell.text.squish
      end
    end

    expect(rows).to eq(table.raw)
  end
end
