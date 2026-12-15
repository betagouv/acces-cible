require "rails_helper"

RSpec.describe AuditsHelper do
  describe "#http_status_label" do
    it "adds the reason of a standard code" do
      expect(helper.http_status_label(403)).to eq("403 Forbidden")
    end

    it "shows only the code when it has no standard reason" do
      expect(helper.http_status_label(522)).to eq("522")
    end
  end

  describe "#http_error_advice" do
    it "explains a refused access" do
      expect(helper.http_error_advice(403)).to eq("Le site ne nous autorise pas à accéder à sa page d'accueil. Il peut bloquer les outils d'évaluation automatique comme Accès cible, être réservé à un réseau interne ou nécessiter une connexion à un compte. Contactez l'équipe technique du site pour permettre son évaluation.")
    end

    it "explains a missing page" do
      expect(helper.http_error_advice(404)).to eq("La page est introuvable à cette adresse. Vérifiez l'adresse du site, corrigez-la si nécessaire, puis lancez une nouvelle évaluation.")
    end

    it "explains a server error" do
      expect(helper.http_error_advice(522)).to eq("Le serveur du site a rencontré un problème. Cette erreur peut être temporaire. Relancez l'évaluation dans quelques instants. Si le problème persiste, contactez l'équipe technique du site.")
    end

    it "gives a generic advice for other codes" do
      expect(helper.http_error_advice(400)).to eq("Une erreur inattendue est survenue. Relancez l'évaluation dans quelques instants. Si le problème persiste, contactez l'équipe technique du site.")
    end
  end
end
