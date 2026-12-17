# language: fr

Fonctionnalité: Vérifications de la présence d'une déclaration d'accessibilité

  Contexte:
    Sachant que je suis "Marie Curie" avec pour email "marie.curie@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte
    Et que je rajoute un site "https://foobar.com/"

  Plan du scénario: indique la présence d'une déclaration d'accessibilité
    Sachant que le site "https://foobar.com/" renvoie "<contenu>" pour la page d'accueil
    Sachant que le site "<url>" renvoie une réponse HTML normale pour la déclaration d'accessibilité
    Quand toutes les tâches de fond sont terminées
    Et que je recharge la page
    Et que je clique sur "Voir le résultat"
    Alors la vérification "Présence d'une déclaration d'accessibilité" de la carte "Obligations légales" indique "Déclaration d'accessibilité"
    Et la vérification "Présence d'une déclaration d'accessibilité" de la carte "Obligations légales" indique "<résultat>"

    Exemples:
      | contenu                                                                              | url                                        | résultat                                           |
      | <a href='https://external.example.org/accessibilite'>Déclaration d'accessibilité</a> | https://external.example.org/accessibilite | Cette déclaration est hébergée hors du site audité |
      | <a href='https://foobar.com/accessibilite'>Déclaration d'accessibilité</a>           | https://foobar.com/accessibilite           | Déclaration d'accessibilité                        |

  Scénario: aucune déclaration ne déclenche pas de message supplémentaire
    Sachant que le site "https://foobar.com/" renvoie "<p>Bienvenue</p>" pour la page d'accueil
    Et que toutes les tâches de fond sont terminées
    Et que je recharge la page
    Et que je clique sur "Voir le résultat"
    Alors la vérification "Présence d'une déclaration d'accessibilité" de la carte "Obligations déclaratives" indique "Absent"
    Et la carte "Obligations déclaratives" n'indique pas "Cette déclaration est hébergée hors du site audité"
