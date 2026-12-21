# language: fr

Fonctionnalité: Partage d'une évaluation

  Contexte:
    Sachant que je suis "Marie Curie" avec pour email "marie.curie@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte
    Et que je rajoute un site "https://example.gouv.fr/"
    Et que le site "https://example.gouv.fr/" renvoie une réponse HTML normale pour la page d'accueil
    Et que le site "https://example.gouv.fr/" renvoie une réponse HTML normale pour la déclaration d'accessibilité
    Quand toutes les tâches de fond sont terminées
    Et que je recharge la page
    Et que je clique sur "Voir le résultat"
    Et que je clique sur "Partager"

  Scénario: Un agent voit qui peut ouvrir chaque lien de partage
    Alors la page contient "Réservé aux membres de votre organisation, connectés à Accès cible."
    Et la page contient "Toute personne disposant de ce lien pourra consulter cette évaluation, même sans compte Accès cible."

  Scénario: Une personne sans compte consulte l'évaluation par le lien public
    Quand je me déconnecte puis j'ouvre le "Lien public"
    Alors il y a un titre de premier niveau contenant "Résultat de l'évaluation du site example.gouv.fr"
    Et la page contient "Résumé de l'évaluation du site"
    Et la page ne contient pas de bouton "Partager"
    Et la page ne contient pas de bouton "Lancer une évaluation"
    Et la page n'est pas indexée par les moteurs de recherche

  Scénario: Une personne sans compte ne peut pas ouvrir le lien pour l'équipe
    Quand je me déconnecte puis j'ouvre le "Lien pour votre équipe"
    Alors la page contient "S'identifier avec ProConnect"
