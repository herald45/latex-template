# Rapport UTC (`utc-report.cls`)

Rapport d'UV, de projet ou de TX : page de garde à filets jaunes, en-tête avec
la section courante et le code d'UV, sections soulignées en jaune, puces
jaunes, citations d'entretien tirées d'un CSV.
Point d'entrée : [`main.tex`](main.tex). Compilation : `make report` ou
Overleaf (pdfLaTeX, biber).

## Structure

| Fichier | Contenu |
| :--- | :--- |
| `main.tex` | Métadonnées, bibliographie, ordre des sections. |
| `sections/*.tex` | Le corps du rapport, un fichier par partie. |
| `annexes/annexes.tex` | Annexes (section non numérotée). |
| `annexes/citations.csv` | Citations d'entretien (voir plus bas). |
| `references.bib` | Bibliographie biblatex. |
| `utc-colors.sty` | Palette UTC (identique dans `report-partner/`). |
| `branding/` | Logos officiels, non versionnés (voir `branding/README.md`). |

## Métadonnées (préambule)

| Macro | Défaut | Rôle |
| :--- | :--- | :--- |
| `\UV{code}` | `UV` | Code d'UV : page de garde et en-tête à droite. |
| `\title{texte}` | `Titre du rapport` | Titre de la page de garde (`\\` pour couper). |
| `\subtitle{texte}` | absent | Sous-titre en italique, facultatif. |
| `\author{A \\ B}` | `Auteur` | Auteurs, un par ligne ; séparés par des virgules dans le pied de page. |
| `\supervisor{texte}` | absent | Ligne sous les auteurs, facultative (ex. `Enseignant : Prénom NOM`). |
| `\partnerlogotitle{fichier}` | absent | Logo partenaire sur la page de garde, facultatif. |
| `\partnerlogofooter{fichier}` | absent | Logo partenaire dans le pied de page, facultatif. |
| `\citationsfile{fichier}` | `annexes/citations.csv` | CSV lu par `\citeentretien`. |
| `\disableutcitemize` | puces jaunes | Revient aux puces LaTeX standard. |

## Commandes (document)

| Macro | Rôle |
| :--- | :--- |
| `\maketitlepage` | Page de garde (page 0, sans en-tête). |
| `\citeentretien{id}` | Affiche la citation de la ligne `id` du CSV ; un `id` absent n'affiche rien. |
| `\longtitle[ligne 1]{ligne 2}` | Titre en gras sur deux lignes, par exemple dans un tableau. |

## Citations d'entretien

Le CSV est séparé par des **barres verticales**, car babel french rend le
point-virgule actif :

```text
id|texte|entretien|participant
E1|Une citation, reprise mot pour mot.|1|Participant A
```

## Logos et couleurs

- `branding/utc_su_logo.png` (page de garde) et `branding/utc_icon.png`
  (en-tête, pied de page). Sans eux, le nom de l'UTC s'affiche en texte.
- Couleurs disponibles : `utcyellow`, `utcyellowlight`, `utcgray`,
  `utcgraylight`, `utcpink`, `utcresearchgreen`, `utcorangelearning`,
  `utcbluetraining`.

Tests : [`tests/report/`](../tests/report) (logos présents ou absents, titres
longs, métadonnées par défaut, citations, bibliographie, auteurs multiples).
