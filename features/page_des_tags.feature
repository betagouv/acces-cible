# language: fr

Fonctionnalité: Page des étiquettes

  Contexte:
    Sachant que je suis "Marie Curie" avec pour email "marie.curie@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte
    Sachant que je possède un fichier "tmp/sites.csv" qui contient
      """
      url;tags
      https://beta.gouv.fr;beta
      https://numerique.gouv.fr;gouv,secret
      https://www.suresnes.fr;secret
      """
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que je clique sur "Toutes les étiquettes"

  Scénario: Un agent peut voir les sites associés à un tag depuis la page des tags
    Et que je clique sur "Sites avec l'étiquette secret (2)"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | www.suresnes.fr   |
      | numerique.gouv.fr |

  Scénario: Un agent peut voir les sites associés à un tag sur sa page
    Et que je clique sur "secret"
    Et que je clique sur "Sites avec l'étiquette secret (2)"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | www.suresnes.fr   |
      | numerique.gouv.fr |
