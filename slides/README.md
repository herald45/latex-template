# Slides de soutenance (`beamerthemeUTCRouge.sty`)

Thème Beamer 16:9 : bandeau rouge UTC, blocs arrondis, pied de page en trois
zones, notes orales masquées.
Point d'entrée : [`main.tex`](main.tex). Compilation : `make slides` ou
Overleaf (pdfLaTeX).

## Utilisation minimale

```latex
\documentclass[aspectratio=169,11pt]{beamer}
\usepackage[T1]{fontenc}
\usepackage[french]{babel}
\usetheme{UTCRouge}
\title{Projet UV01}
\author{Prénom NOM}
\institute{Université de technologie de Compiègne}
\begin{document}
\utctitleframe
\begin{frame}{Première slide}
  Contenu.
\end{frame}
\end{document}
```

## Réglages (préambule)

| Macro | Défaut | Rôle |
| :--- | :--- | :--- |
| `\footleft{texte}` | `UTC` | Zone gauche du pied de page. |
| `\footcenter{texte}` | vide | Zone centrale du pied de page. |
| `\enseignant{nom}` | absent | Ligne « Enseignant : » sur la slide de titre. |
| `\setbeameroption{show notes on second screen=right}` | notes masquées | PDF présentateur avec les `\note{}`. |

## Macros

| Macro | Rôle |
| :--- | :--- |
| `\utctitleframe` | Slide de titre (titre, sous-titre, auteurs, établissement, enseignant, date). |
| `\visuel[hauteur]{fichier}` | Image centrée qui tient dans la slide (hauteur par défaut `.57\textheight`). |
| `\source{texte}` | Source en petit italique sous une figure. |
| `\etape{titre}{texte}` | Étape : titre en rouge foncé (numéro inclus, ex. `1. Mesurer`), texte dessous. |
| `\barreduree{label}{longueur en cm}{valeur}` | Ligne de barre de durée, dans un `tabular` à 3 colonnes (`l l r`). |
| `\organisme{nom}{fichier}` | Nom d'organisme et logo `logos/fichier` à droite ; logo absent ignoré. |
| `\demo{titre}{libellé}{consignes}{visuel}{label}` | Slide de démo complète, avec un bouton vers la slide `label` de secours. |

Couleurs : `rougeUTC`, `rougeFonce`, `roseGris`.

## Logos

`branding/utc_sigle.png` (slide de titre) et `logos/<fichier>` (blocs
`\organisme`). Tous facultatifs.

Tests : [`tests/slides/`](../tests/slides) (logos présents ou absents, notes
masquées ou affichées, macros de mise en page et liens).
