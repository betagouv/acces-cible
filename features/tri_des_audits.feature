# language: fr

Fonctionnalité: Tri des évaluations

  Contexte:
    Sachant que nous sommes en 2022
    Et que je suis "Marie Curie" avec pour email "marie.curie@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte

    Sachant que le site "https://injoignable.example.com/" ne répond pas
    Et que je possède un fichier "tmp/sites.csv" qui contient
      """
      url
      https://injoignable.example.com
      """
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées

    Sachant que nous sommes en 2023
    Et que je me pro-connecte
    Et que le site "https://mauvais.example.com/" renvoie "<p>Accessibilité : non conforme</p><ul><li>Un</li></ul><marquee>Défilant</marquee><blink>Clignotant</blink>" pour la page d'accueil
    Et que le site "https://mauvais.example.com/" renvoie "<h1>Déclaration</h1><p>Cette déclaration a été établie le 11 mars 2023.</p><p>Audit réalisé par Access42.</p><p>Ce site respecte le RGAA v3.</p><p>12 % des critères sont respectés.</p><p>Contact : a@example.com</p>" pour la déclaration d'accessibilité
    Et que je possède un fichier "tmp/sites.csv" qui contient
      """
      url;tags
      https://mauvais.example.com;local
      """
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées

    Sachant que nous sommes en 2024
    Et que je me pro-connecte
    Et que le site "https://moyen.example.com/" renvoie "<p>Accessibilité : partiellement conforme</p>" pour la page d'accueil
    Et que le site "https://moyen.example.com/" renvoie "<h1>Déclaration</h1><p>Cette déclaration a été établie le 11 mars 2024.</p><p>Audit réalisé par Ipedis.</p><p>Ce site respecte le RGAA v4.</p><p>50 % des critères sont respectés.</p><p>Conformément à la loi n° 2005-102.</p><p>Schéma annuel d'accessibilité 2015 - 2020</p><p>Plan annuel d'accessibilité 2020 - 2024</p><p><a href='/contact'>Formulaire de contact</a></p>" pour la déclaration d'accessibilité
    Et que je possède un fichier "tmp/sites.csv" qui contient
      """
      url
      https://moyen.example.com
      """
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées

    Sachant que nous sommes en 2025
    Et que je suis "Amanda Rousseau" avec pour email "amanda.rousseau@gouv.fr" et le SIRET 123 de l'organisation "DINUM"
    Et que je me pro-connecte
    Et que le site "https://sans-declaration.example.com/" renvoie une réponse HTML normale pour la page d'accueil
    Et que le site "https://sans-declaration.example.com/" ne trouve pas de page d'accessibilité
    Et que je possède un fichier "tmp/sites.csv" qui contient
      """
      url
      https://sans-declaration.example.com
      """
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées

    Sachant que nous sommes en 2026
    Et que je me pro-connecte
    Et que le site "https://bon.example.com/" renvoie "<html lang='fr'><head><title>Bon</title></head><body><main><p>Accessibilité : totalement conforme</p></main></body></html>" pour la page d'accueil
    Et que le site "https://bon.example.com/" renvoie "<h1>Déclaration d'accessibilité</h1><h2>État de conformité</h2><p>Conformément à la loi n° 2005-102.</p><h3>Résultats des tests</h3><p>Audit réalisé par Tanaguru.</p><p>100 % des critères sont respectés.</p><h2>Contenus non accessibles</h2><h3>Non-conformités</h3><h3>Dérogations pour charge disproportionnée</h3><h3>Contenus non soumis à l'obligation d'accessibilité</h3><h2>Établissement de cette déclaration d'accessibilité</h2><p>Cette déclaration a été établie le 11 mars 2025.</p><p>Ce site respecte le RGAA v4.1.</p><h3>Technologies utilisées pour la réalisation du site</h3><h3>Environnement de test</h3><h3>Outils pour évaluer l'accessibilité</h3><h3>Pages du site ayant fait l'objet de la vérification de conformité</h3><h2>Retour d'information et contact</h2><p>z@example.com</p><p><a href='/contact'>Formulaire de contact</a></p><h2>Voies de recours</h2><p><a href='/schema.pdf'>Schéma annuel d'accessibilité 2026 - 2028</a></p><p><a href='/plan.pdf'>Plan annuel d'accessibilité 2026</a></p>" pour la déclaration d'accessibilité
    Et que les documents suivants sont joignables :
      | https://bon.example.com/schema.pdf |
      | https://bon.example.com/plan.pdf   |
    Et que je possède un fichier "tmp/sites.csv" qui contient
      """
      url;tags
      https://bon.example.com;local,public
      """
    Et que j'importe le fichier CSV "tmp/sites.csv"
    Et que toutes les tâches de fond sont terminées

    Et que je clique sur "Mes évaluations"
    Et que je sélectionne "Mon organisation (DINUM)" pour "Périmètre des évaluations affichées"
    Et que je clique sur "Rechercher un site"
    Et que je coche toutes les cases de la modale des colonnes
    Et que je clique sur le premier lien ou bouton "Appliquer"

  Scénario: Un agent trie les évaluations par site
    Quand je clique sur "Trier par Site croissant"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | bon.example.com              |
      | injoignable.example.com      |
      | mauvais.example.com          |
      | moyen.example.com            |
      | sans-declaration.example.com |
    Quand je clique sur "Trier par Site décroissant"
    Alors la colonne "Site" du tableau "Mes évaluations" contient dans l'ordre :
      | sans-declaration.example.com |
      | moyen.example.com            |
      | mauvais.example.com          |
      | injoignable.example.com      |
      | bon.example.com              |

  Scénario: Un agent trie les évaluations par site joignable
    Quand je clique sur "Trier par Site joignable croissant"
    Alors les colonnes "Site" et "Site joignable" du tableau "Mes évaluations" contiennent dans l'ordre :
      | injoignable.example.com      | Non |
      | mauvais.example.com          | Oui |
      | moyen.example.com            | Oui |
      | sans-declaration.example.com | Oui |
      | bon.example.com              | Oui |
    Quand je clique sur "Trier par Site joignable décroissant"
    Alors les colonnes "Site" et "Site joignable" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Oui |
      | sans-declaration.example.com | Oui |
      | moyen.example.com            | Oui |
      | mauvais.example.com          | Oui |
      | injoignable.example.com      | Non |

  Scénario: Un agent trie les évaluations par déclaration d'accessibilité
    Quand je clique sur "Trier par Déclaration d'accessibilité croissant"
    Alors les colonnes "Site" et "Déclaration d'accessibilité" du tableau "Mes évaluations" contiennent dans l'ordre :
      | sans-declaration.example.com | Absent  |
      | mauvais.example.com          | Présent |
      | moyen.example.com            | Présent |
      | bon.example.com              | Présent |
      | injoignable.example.com      | -       |
    Quand je clique sur "Trier par Déclaration d'accessibilité décroissant"
    Alors les colonnes "Site" et "Déclaration d'accessibilité" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Présent |
      | moyen.example.com            | Présent |
      | mauvais.example.com          | Présent |
      | sans-declaration.example.com | Absent  |
      | injoignable.example.com      | -       |

  Scénario: Un agent trie les évaluations par mention d'accessibilité
    Quand je clique sur "Trier par Mention d'accessibilité croissant"
    Alors les colonnes "Site" et "Mention d'accessibilité" du tableau "Mes évaluations" contiennent dans l'ordre :
      | sans-declaration.example.com | Absent  |
      | mauvais.example.com          | Présent |
      | moyen.example.com            | Présent |
      | bon.example.com              | Présent |
      | injoignable.example.com      | -       |
    Quand je clique sur "Trier par Mention d'accessibilité décroissant"
    Alors les colonnes "Site" et "Mention d'accessibilité" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Présent |
      | moyen.example.com            | Présent |
      | mauvais.example.com          | Présent |
      | sans-declaration.example.com | Absent  |
      | injoignable.example.com      | -       |

  Scénario: Un agent trie les évaluations par taux d'accessibilité déclaré
    Quand je clique sur "Trier par Taux d'accessibilité déclaré croissant"
    Alors les colonnes "Site" et "Taux d'accessibilité déclaré" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | 12%  |
      | moyen.example.com            | 50%  |
      | bon.example.com              | 100% |
      | injoignable.example.com      | -    |
      | sans-declaration.example.com | -    |
    Quand je clique sur "Trier par Taux d'accessibilité déclaré décroissant"
    Alors les colonnes "Site" et "Taux d'accessibilité déclaré" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | 100% |
      | moyen.example.com            | 50%  |
      | mauvais.example.com          | 12%  |
      | sans-declaration.example.com | -    |
      | injoignable.example.com      | -    |

  Scénario: Un agent trie les évaluations par niveau d'accessibilité déclaré
    Quand je clique sur "Trier par Niveau d'accessibilité déclaré croissant"
    Alors les colonnes "Site" et "Niveau d'accessibilité déclaré" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Non conforme           |
      | moyen.example.com            | Partiellement conforme |
      | bon.example.com              | Totalement conforme    |
      | injoignable.example.com      | -                      |
      | sans-declaration.example.com | -                      |
    Quand je clique sur "Trier par Niveau d'accessibilité déclaré décroissant"
    Alors les colonnes "Site" et "Niveau d'accessibilité déclaré" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Totalement conforme    |
      | moyen.example.com            | Partiellement conforme |
      | mauvais.example.com          | Non conforme           |
      | sans-declaration.example.com | -                      |
      | injoignable.example.com      | -                      |

  Scénario: Un agent trie les évaluations par respect des obligations légales
    Quand je clique sur "Trier par Respect des obligations légales croissant"
    Alors les colonnes "Site" et "Respect des obligations légales" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Respect des obligations légales : 2 sur 4 |
      | moyen.example.com            | Respect des obligations légales : 4 sur 4 |
      | bon.example.com              | Respect des obligations légales : 4 sur 4 |
      | injoignable.example.com      | -                                         |
      | sans-declaration.example.com | -                                         |
    Quand je clique sur "Trier par Respect des obligations légales décroissant"
    Alors les colonnes "Site" et "Respect des obligations légales" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Respect des obligations légales : 4 sur 4 |
      | moyen.example.com            | Respect des obligations légales : 4 sur 4 |
      | mauvais.example.com          | Respect des obligations légales : 2 sur 4 |
      | sans-declaration.example.com | -                                         |
      | injoignable.example.com      | -                                         |

  Scénario: Un agent trie les évaluations par qualité de la déclaration
    Quand je clique sur "Trier par Qualité de la déclaration croissant"
    Alors les colonnes "Site" et "Qualité de la déclaration" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Qualité de la déclaration : 2.0 sur 4 |
      | moyen.example.com            | Qualité de la déclaration : 2.5 sur 4 |
      | bon.example.com              | Qualité de la déclaration : 4.0 sur 4 |
      | injoignable.example.com      | -                                     |
      | sans-declaration.example.com | -                                     |
    Quand je clique sur "Trier par Qualité de la déclaration décroissant"
    Alors les colonnes "Site" et "Qualité de la déclaration" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Qualité de la déclaration : 4.0 sur 4 |
      | moyen.example.com            | Qualité de la déclaration : 2.5 sur 4 |
      | mauvais.example.com          | Qualité de la déclaration : 2.0 sur 4 |
      | sans-declaration.example.com | -                                     |
      | injoignable.example.com      | -                                     |

  Scénario: Un agent trie les évaluations par schéma pluriannuel
    Quand je clique sur "Trier par Schéma pluriannuel croissant"
    Alors les colonnes "Site" et "Schéma pluriannuel" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Absent  |
      | moyen.example.com            | Présent |
      | bon.example.com              | Présent |
      | injoignable.example.com      | -       |
      | sans-declaration.example.com | -       |
    Quand je clique sur "Trier par Schéma pluriannuel décroissant"
    Alors les colonnes "Site" et "Schéma pluriannuel" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Présent |
      | moyen.example.com            | Présent |
      | mauvais.example.com          | Absent  |
      | sans-declaration.example.com | -       |
      | injoignable.example.com      | -       |

  Scénario: Un agent trie les évaluations par plan d'action
    Quand je clique sur "Trier par Plan d'action croissant"
    Alors les colonnes "Site" et "Plan d'action" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Absent  |
      | moyen.example.com            | Présent |
      | bon.example.com              | Présent |
      | injoignable.example.com      | -       |
      | sans-declaration.example.com | -       |
    Quand je clique sur "Trier par Plan d'action décroissant"
    Alors les colonnes "Site" et "Plan d'action" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Présent |
      | moyen.example.com            | Présent |
      | mauvais.example.com          | Absent  |
      | sans-declaration.example.com | -       |
      | injoignable.example.com      | -       |

  Scénario: Un agent trie les évaluations par article de loi
    Quand je clique sur "Trier par Article de loi croissant"
    Alors les colonnes "Site" et "Article de loi" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Absent  |
      | moyen.example.com            | Présent |
      | bon.example.com              | Présent |
      | injoignable.example.com      | -       |
      | sans-declaration.example.com | -       |
    Quand je clique sur "Trier par Article de loi décroissant"
    Alors les colonnes "Site" et "Article de loi" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Présent |
      | moyen.example.com            | Présent |
      | mauvais.example.com          | Absent  |
      | sans-declaration.example.com | -       |
      | injoignable.example.com      | -       |

  Scénario: Un agent trie les évaluations par date de déclaration
    Quand je clique sur "Trier par Date de déclaration croissant"
    Alors les colonnes "Site" et "Date de déclaration" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | 11/03/2023 |
      | moyen.example.com            | 11/03/2024 |
      | bon.example.com              | 11/03/2025 |
      | injoignable.example.com      | -          |
      | sans-declaration.example.com | -          |
    Quand je clique sur "Trier par Date de déclaration décroissant"
    Alors les colonnes "Site" et "Date de déclaration" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | 11/03/2025 |
      | moyen.example.com            | 11/03/2024 |
      | mauvais.example.com          | 11/03/2023 |
      | sans-declaration.example.com | -          |
      | injoignable.example.com      | -          |

  Scénario: Un agent trie les évaluations par référentiel
    Quand je clique sur "Trier par Référentiel croissant"
    Alors les colonnes "Site" et "Référentiel" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | RGAA v3   |
      | moyen.example.com            | RGAA v4   |
      | bon.example.com              | RGAA v4.1 |
      | injoignable.example.com      | -         |
      | sans-declaration.example.com | -         |
    Quand je clique sur "Trier par Référentiel décroissant"
    Alors les colonnes "Site" et "Référentiel" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | RGAA v4.1 |
      | moyen.example.com            | RGAA v4   |
      | mauvais.example.com          | RGAA v3   |
      | sans-declaration.example.com | -         |
      | injoignable.example.com      | -         |

  Scénario: Un agent trie les évaluations par auditeur
    Quand je clique sur "Trier par Auditeur croissant"
    Alors les colonnes "Site" et "Auditeur" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Access42 |
      | moyen.example.com            | Ipedis   |
      | bon.example.com              | Tanaguru |
      | injoignable.example.com      | -        |
      | sans-declaration.example.com | -        |
    Quand je clique sur "Trier par Auditeur décroissant"
    Alors les colonnes "Site" et "Auditeur" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Tanaguru |
      | moyen.example.com            | Ipedis   |
      | mauvais.example.com          | Access42 |
      | sans-declaration.example.com | -        |
      | injoignable.example.com      | -        |

  Scénario: Un agent trie les évaluations par format de la déclaration
    Quand je clique sur "Trier par Format de la déclaration croissant"
    Alors les colonnes "Site" et "Format de la déclaration" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | Invalide |
      | moyen.example.com            | Invalide |
      | bon.example.com              | Valide   |
      | injoignable.example.com      | -        |
      | sans-declaration.example.com | -        |
    Quand je clique sur "Trier par Format de la déclaration décroissant"
    Alors les colonnes "Site" et "Format de la déclaration" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Valide   |
      | moyen.example.com            | Invalide |
      | mauvais.example.com          | Invalide |
      | sans-declaration.example.com | -        |
      | injoignable.example.com      | -        |

  Scénario: Un agent trie les évaluations par schéma pluriannuel (qualité)
    Quand je clique sur "Trier par Schéma pluriannuel (qualité) croissant"
    Alors les colonnes "Site" et "Schéma pluriannuel (qualité)" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | Invalide |
      | bon.example.com              | Valide   |
      | injoignable.example.com      | -        |
      | mauvais.example.com          | -        |
      | sans-declaration.example.com | -        |
    Quand je clique sur "Trier par Schéma pluriannuel (qualité) décroissant"
    Alors les colonnes "Site" et "Schéma pluriannuel (qualité)" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Valide   |
      | moyen.example.com            | Invalide |
      | sans-declaration.example.com | -        |
      | mauvais.example.com          | -        |
      | injoignable.example.com      | -        |

  Scénario: Un agent trie les évaluations par plan d'action (qualité)
    Quand je clique sur "Trier par Plan d'action (qualité) croissant"
    Alors les colonnes "Site" et "Plan d'action (qualité)" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | Invalide |
      | bon.example.com              | Valide   |
      | injoignable.example.com      | -        |
      | mauvais.example.com          | -        |
      | sans-declaration.example.com | -        |
    Quand je clique sur "Trier par Plan d'action (qualité) décroissant"
    Alors les colonnes "Site" et "Plan d'action (qualité)" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | Valide   |
      | moyen.example.com            | Invalide |
      | sans-declaration.example.com | -        |
      | mauvais.example.com          | -        |
      | injoignable.example.com      | -        |

  Scénario: Un agent trie les évaluations par adresse email
    Quand je clique sur "Trier par Adresse email croissant"
    Alors les colonnes "Site" et "Adresse email" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | a@example.com |
      | bon.example.com              | z@example.com |
      | injoignable.example.com      | -             |
      | moyen.example.com            | -             |
      | sans-declaration.example.com | -             |
    Quand je clique sur "Trier par Adresse email décroissant"
    Alors les colonnes "Site" et "Adresse email" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | z@example.com |
      | mauvais.example.com          | a@example.com |
      | sans-declaration.example.com | -             |
      | moyen.example.com            | -             |
      | injoignable.example.com      | -             |

  Scénario: Un agent trie les évaluations par formulaire de contact
    Quand je clique sur "Trier par Formulaire de contact croissant"
    Alors les colonnes "Site" et "Formulaire de contact" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | https://bon.example.com/contact   |
      | moyen.example.com            | https://moyen.example.com/contact |
      | injoignable.example.com      | -                                 |
      | mauvais.example.com          | -                                 |
      | sans-declaration.example.com | -                                 |
    Quand je clique sur "Trier par Formulaire de contact décroissant"
    Alors les colonnes "Site" et "Formulaire de contact" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | https://moyen.example.com/contact |
      | bon.example.com              | https://bon.example.com/contact   |
      | sans-declaration.example.com | -                                 |
      | mauvais.example.com          | -                                 |
      | injoignable.example.com      | -                                 |

  Scénario: Un agent trie les évaluations par résultat des tests auto RGAA
    Quand je clique sur "Trier par Résultat des tests auto RGAA croissant"
    Alors les colonnes "Site" et "Résultat des tests auto RGAA" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | 1 / 4 réussis |
      | mauvais.example.com          | 3 / 8 réussis |
      | sans-declaration.example.com | 2 / 4 réussis |
      | bon.example.com              | 5 / 5 réussis |
      | injoignable.example.com      | -             |
    Quand je clique sur "Trier par Résultat des tests auto RGAA décroissant"
    Alors les colonnes "Site" et "Résultat des tests auto RGAA" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | 5 / 5 réussis |
      | sans-declaration.example.com | 2 / 4 réussis |
      | mauvais.example.com          | 3 / 8 réussis |
      | moyen.example.com            | 1 / 4 réussis |
      | injoignable.example.com      | -             |

  Scénario: Un agent trie les évaluations par tests auto RGAA réussis
    Quand je clique sur "Trier par Tests auto RGAA réussis croissant"
    Alors les colonnes "Site" et "Tests auto RGAA réussis" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | 1 |
      | sans-declaration.example.com | 2 |
      | mauvais.example.com          | 3 |
      | bon.example.com              | 5 |
      | injoignable.example.com      | - |
    Quand je clique sur "Trier par Tests auto RGAA réussis décroissant"
    Alors les colonnes "Site" et "Tests auto RGAA réussis" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | 5 |
      | mauvais.example.com          | 3 |
      | sans-declaration.example.com | 2 |
      | moyen.example.com            | 1 |
      | injoignable.example.com      | - |

  Scénario: Un agent trie les évaluations par tests auto RGAA applicables
    Quand je clique sur "Trier par Tests auto RGAA applicables croissant"
    Alors les colonnes "Site" et "Tests auto RGAA applicables" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | 4 |
      | sans-declaration.example.com | 4 |
      | bon.example.com              | 5 |
      | mauvais.example.com          | 8 |
      | injoignable.example.com      | - |
    Quand je clique sur "Trier par Tests auto RGAA applicables décroissant"
    Alors les colonnes "Site" et "Tests auto RGAA applicables" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | 8 |
      | bon.example.com              | 5 |
      | sans-declaration.example.com | 4 |
      | moyen.example.com            | 4 |
      | injoignable.example.com      | - |

  Scénario: Un agent trie les évaluations par tests auto non applicables
    Quand je clique sur "Trier par Tests auto non applicables croissant"
    Alors les colonnes "Site" et "Tests auto non applicables" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | 20 |
      | bon.example.com              | 23 |
      | moyen.example.com            | 24 |
      | sans-declaration.example.com | 24 |
      | injoignable.example.com      | -  |
    Quand je clique sur "Trier par Tests auto non applicables décroissant"
    Alors les colonnes "Site" et "Tests auto non applicables" du tableau "Mes évaluations" contiennent dans l'ordre :
      | sans-declaration.example.com | 24 |
      | moyen.example.com            | 24 |
      | bon.example.com              | 23 |
      | mauvais.example.com          | 20 |
      | injoignable.example.com      | -  |

  Scénario: Un agent trie les évaluations par étiquettes
    Quand je clique sur "Trier par Étiquettes croissant"
    Alors les colonnes "Site" et "Étiquettes" du tableau "Mes évaluations" contiennent dans l'ordre :
      | mauvais.example.com          | local        |
      | bon.example.com              | local public |
      | injoignable.example.com      | -            |
      | moyen.example.com            | -            |
      | sans-declaration.example.com | -            |
    Quand je clique sur "Trier par Étiquettes décroissant"
    Alors les colonnes "Site" et "Étiquettes" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | local public |
      | mauvais.example.com          | local        |
      | sans-declaration.example.com | -            |
      | moyen.example.com            | -            |
      | injoignable.example.com      | -            |

  Scénario: Un agent trie les évaluations par évaluateur
    Quand je clique sur "Trier par Évaluateur croissant"
    Alors les colonnes "Site" et "Évaluateur" du tableau "Mes évaluations" contiennent dans l'ordre :
      | sans-declaration.example.com | Amanda Rousseau |
      | bon.example.com              | Amanda Rousseau |
      | injoignable.example.com      | Marie Curie     |
      | mauvais.example.com          | Marie Curie     |
      | moyen.example.com            | Marie Curie     |
    Quand je clique sur "Trier par Évaluateur décroissant"
    Alors les colonnes "Site" et "Évaluateur" du tableau "Mes évaluations" contiennent dans l'ordre :
      | moyen.example.com            | Marie Curie     |
      | mauvais.example.com          | Marie Curie     |
      | injoignable.example.com      | Marie Curie     |
      | bon.example.com              | Amanda Rousseau |
      | sans-declaration.example.com | Amanda Rousseau |

  Scénario: Un agent trie les évaluations par organisation
    Quand je clique sur "Trier par Organisation croissant"
    Alors les colonnes "Site" et "Organisation" du tableau "Mes évaluations" contiennent dans l'ordre :
      | injoignable.example.com      | DINUM |
      | mauvais.example.com          | DINUM |
      | moyen.example.com            | DINUM |
      | sans-declaration.example.com | DINUM |
      | bon.example.com              | DINUM |
    Quand je clique sur "Trier par Organisation décroissant"
    Alors les colonnes "Site" et "Organisation" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | DINUM |
      | sans-declaration.example.com | DINUM |
      | moyen.example.com            | DINUM |
      | mauvais.example.com          | DINUM |
      | injoignable.example.com      | DINUM |

  Scénario: Un agent trie les évaluations par date de fin
    Quand je clique sur "Trier par Terminée le croissant"
    Alors les colonnes "Site" et "Terminée le" du tableau "Mes évaluations" contiennent dans l'ordre :
      | injoignable.example.com      | 01/06/2022 00h00 |
      | mauvais.example.com          | 01/06/2023 00h00 |
      | moyen.example.com            | 01/06/2024 00h00 |
      | sans-declaration.example.com | 01/06/2025 00h00 |
      | bon.example.com              | 01/06/2026 00h00 |
    Quand je clique sur "Trier par Terminée le décroissant"
    Alors les colonnes "Site" et "Terminée le" du tableau "Mes évaluations" contiennent dans l'ordre :
      | bon.example.com              | 01/06/2026 00h00 |
      | sans-declaration.example.com | 01/06/2025 00h00 |
      | moyen.example.com            | 01/06/2024 00h00 |
      | mauvais.example.com          | 01/06/2023 00h00 |
      | injoignable.example.com      | 01/06/2022 00h00 |
