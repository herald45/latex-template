# Rapport UTC × entreprise (`utc-partner-report.cls`)

Rapport co-signé avec une entreprise (apprentissage AE01/AE02, stage, projet
industriel) : jaune UTC + couleur de l'entreprise, logos côte à côte, champs
tuteur et maître d'apprentissage, frise Gantt.
Point d'entrée : [`main.tex`](main.tex). Compilation : `make report-partner`
ou Overleaf (pdfLaTeX).

## Structure

| Fichier | Contenu |
| :--- | :--- |
| `main.tex` | Métadonnées, couleurs de l'entreprise, ordre des sections. |
| `sections/*.tex` | Les cinq parties du rapport d'apprentissage. |
| `annexes/annexes.tex` | Remerciements, confidentialité, glossaire, frise. |
| `annexes/gantt.tex` | Frise des missions (demande `\usepackage{pgfgantt}` dans `main.tex`). |
| `utc-colors.sty` | Palette UTC (identique dans `report/`). |
| `branding/` | Logos UTC et entreprise, non versionnés. |

## Métadonnées (préambule)

| Macro | Défaut | Rôle |
| :--- | :--- | :--- |
| `\UV{code}` | `UV` | Code (AE01, AE02…) : page de garde et en-tête. |
| `\title{texte}` | `Titre du rapport` | Titre (`\\` pour couper). |
| `\subtitle{texte}` | absent | Sous-titre, facultatif. |
| `\author{A \\ B}` | `Auteur` | Auteurs ; virgules dans le pied de page. |
| `\partner{nom}` | `Entreprise` | Nom affiché quand le logo de l'entreprise manque. |
| `\partnerlogo{fichier}` | `branding/partner_logo.png` | Logo de l'entreprise. |
| `\supervisor{nom}` | absent | Ligne « Tuteur UTC ». |
| `\tuteurentreprise{nom}` | absent | Ligne « Maître d'apprentissage ». |
| `\service{texte}` | absent | Ligne « Service ». |
| `\periode{texte}` | absent | Ligne « Période ». |
| `\citationsfile{fichier}` | `annexes/citations.csv` | CSV lu par `\citeentretien` (à créer si vous l'utilisez). |
| `\disableutcitemize` | puces jaunes | Revient aux puces LaTeX standard. |

Les champs facultatifs non renseignés disparaissent de la page de garde.

## Couleurs de l'entreprise

À redéfinir dans `main.tex`, après `\documentclass` :

```latex
\definecolor{partner}{RGB}{78,93,120}       % titres, filets, pied de page
\definecolor{partnerlight}{RGB}{134,154,184} % sous-sous-sections
\definecolor{partnerdark}{RGB}{45,55,75}     % code d'UV, auteur, sous-sections
```

## Commandes (document)

| Macro | Rôle |
| :--- | :--- |
| `\maketitlepage` | Page de garde avec les deux logos et les champs renseignés. |
| `\bicolorrule{épaisseur}` | Filet moitié jaune UTC, moitié couleur entreprise. |
| `\citeentretien{id}` | Citation d'entretien (même format CSV que `report/`). |
| `\longtitle[ligne 1]{ligne 2}` | Titre en gras sur deux lignes. |

## Logos

`branding/utc_su_logo.png`, `branding/utc_icon.png` et
`branding/partner_logo.png`. Sans eux, les noms s'affichent en texte ; un nom
d'entreprise trop long passe à la ligne dans le pied de page.

Tests : [`tests/report-partner/`](../tests/report-partner) (logos présents ou
absents, identité personnalisée, champs facultatifs, titres longs).
