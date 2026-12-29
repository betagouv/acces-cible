# language: fr

Fonctionnalité: Évaluation impossible d'un site

  Contexte:
    Sachant que je suis "Marie Curie" avec pour email "marie.curie@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte
    Et que je rajoute un site "https://foobar.com/"

  Scénario: le code HTTP renvoyé par le site est affiché
    Sachant que le site "https://foobar.com/" répond avec le code HTTP 403
    Quand toutes les tâches de fond sont terminées
    Et que je recharge la page
    Et que je clique sur "Voir le résultat"
    Alors la page contient "Le site a retourné une erreur"
    Et la page contient "(code HTTP 403 Forbidden)"
    Et la page contient "Aucune évaluation exécutée"
    Et la page contient "Contactez l'équipe technique du site"

  Scénario: le site injoignable est signalé
    Sachant que le chargement du site "https://foobar.com/" échoue avec l'erreur "net::ERR_NAME_NOT_RESOLVED"
    Quand toutes les tâches de fond sont terminées
    Et que je recharge la page
    Et que je clique sur "Voir le résultat"
    Alors la page contient "Site injoignable"
    Et la page contient "Aucune évaluation exécutée"
    Et la page contient "Le site est-il temporairement injoignable ?"
