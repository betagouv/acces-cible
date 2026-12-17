# language: fr

Fonctionnalité: Filtrage des évaluations depuis la modale "Plus de filtres"

  Contexte:
    Sachant que je suis "Marie Curie" avec pour email "marie.curie@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte
    Et que je possède un fichier "tmp/sites.csv" qui contient
      """
      url
      https://alpha.gouv.fr
      https://beta.gouv.fr
      """
    Et que le site "https://alpha.gouv.fr/" ne trouve pas de page d'accessibilité

  Scénario: Un agent peut filtrer les évaluations par niveau d'accessibilité déclaré
    Sachant que le site "https://alpha.gouv.fr/" renvoie "<p>Accessibilité : totalement conforme</p>" pour la page d'accueil
    Et que le site "https://beta.gouv.fr/" renvoie "<p>Accessibilité : non conforme</p>" pour la page d'accueil
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées
    Et que je clique sur "Mes évaluations"
    Quand je clique sur "Plus de filtres"
    Et que je coche "Totalement conforme" pour "Niveau d'accessibilité déclaré"
    Et que je clique sur "Filtrer"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | alpha.gouv.fr |

  Scénario: Un agent peut filtrer les évaluations sans mention d'accessibilité
    Sachant que le site "https://alpha.gouv.fr/" renvoie "<p>Accessibilité : non conforme</p>" pour la page d'accueil
    Et que le site "https://beta.gouv.fr/" renvoie "<p>Bienvenue</p>" pour la page d'accueil
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées
    Et que je clique sur "Mes évaluations"
    Quand je clique sur "Plus de filtres"
    Et que je coche "Absente" pour "Mention d'accessibilité"
    Et que je clique sur "Filtrer"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | beta.gouv.fr |

  Scénario: Un agent peut trier les évaluations par niveau d'accessibilité déclaré
    Sachant que le site "https://alpha.gouv.fr/" renvoie "<p>Accessibilité : totalement conforme</p>" pour la page d'accueil
    Et que le site "https://beta.gouv.fr/" renvoie "<p>Accessibilité : non conforme</p>" pour la page d'accueil
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées
    Et que je clique sur "Mes évaluations"
    Quand je clique sur "Trier par Niveau d'accessibilité déclaré croissant"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | beta.gouv.fr  |
      | alpha.gouv.fr |

  Scénario: Un agent peut trier les évaluations par site joignable
    Sachant que le site "https://alpha.gouv.fr/" renvoie une réponse HTML normale pour la page d'accueil
    Et que le site "https://beta.gouv.fr/" ne répond pas
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées
    Et que je clique sur "Mes évaluations"
    Et que je coche "Site joignable"
    Et que je clique sur le premier lien ou bouton "Appliquer"
    Quand je clique sur "Trier par Site joignable croissant"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | beta.gouv.fr  |
      | alpha.gouv.fr |

  Plan du scénario: Un agent peut trier les évaluations par qualité du schéma ou du plan
    Sachant que le site "https://alpha.gouv.fr/" renvoie une réponse HTML normale pour la page d'accueil
    Et que le site "https://beta.gouv.fr/" renvoie une réponse HTML normale pour la page d'accueil
    Et que je rajoute un site "https://alpha.gouv.fr/"
    Et que toutes les tâches de fond sont terminées
    Et que le site "https://beta.gouv.fr/" renvoie "<contenu>" pour la déclaration d'accessibilité
    Et que je rajoute un site "https://beta.gouv.fr/"
    Et que toutes les tâches de fond sont terminées
    Et que je clique sur "Mes évaluations"
    Et que je coche "<colonne>"
    Et que je clique sur le premier lien ou bouton "Appliquer"
    Quand je clique sur "Trier par <colonne> croissant"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | beta.gouv.fr  |
      | alpha.gouv.fr |

    Exemples:
      | colonne                         | contenu                       |
      | Schéma pluriannuel (qualité)    | schéma annuel d'accessibilité |
      | Plan d'action (qualité)         | plan annuel d'accessibilité   |
      | Respect des obligations légales | schéma annuel d'accessibilité |
      | Qualité de la déclaration       | schéma annuel d'accessibilité |
