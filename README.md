<div align="center">

# LaTeX Templates

**Mes modèles LaTeX : CV une page, rapport UTC, rapport UTC × entreprise et slides de soutenance.**

*Quatre modèles pdfLaTeX prêts pour Overleaf ou une compilation locale, chacun dans son dossier.*

[![CI](https://img.shields.io/github/actions/workflow/status/herald45/latex-template/ci.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white&label=CI)](.github/workflows/ci.yml)
[![LaTeX](https://img.shields.io/badge/LaTeX-pdfLaTeX-008080?style=for-the-badge&logo=latex&logoColor=white)](#démarrage-rapide)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

<p align="center">
  <a href="#aperçu">Aperçu</a> •
  <a href="#démarrage-rapide">Démarrage rapide</a> •
  <a href="#logos">Logos</a> •
  <a href="#commandes">Commandes</a> •
  <a href="#conventions-de-commit">Commits</a> •
  <a href="CONTRIBUTING.md">Contribuer</a>
</p>

</div>

---

## Aperçu

### CV une page (`resume.cls`)

CV sobre pour le conseil, la banque et la tech : une colonne, filets fins, dates
alignées à droite. La police Palatino et les titres en majuscules gardent le
texte lisible par les logiciels de tri (ATS), symbole € compris.

<a href="docs/pdf/resume.pdf"><img src="docs/previews/resume.png" width="300" alt="CV une page avec sections Education, Experience, Projects, Skills"></a>

### Rapport UTC (`utc-report.cls`)

Rapport d'UV ou de projet : page de garde à filets jaunes, en-tête avec la
section courante et le code d'UV, sections soulignées en jaune, puces jaunes,
bibliographie `biblatex` et citations d'entretien tirées d'un CSV.

| Page de garde | Contenu |
| :---: | :---: |
| <a href="docs/pdf/report.pdf"><img src="docs/previews/report-cover.png" width="240" alt="Page de garde du rapport UTC"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-page.png" width="240" alt="Page avec figure et tableau"></a> |

### Rapport UTC × entreprise (`utc-partner-report.cls`)

Rapport d'apprentissage (AE01, AE02), de stage ou de projet industriel co-signé
avec une entreprise : double identité visuelle (jaune UTC + couleur de
l'entreprise), logos côte à côte, champs tuteur UTC, maître d'apprentissage,
service et période, frise Gantt des missions. Conçu à partir de mon rapport
Safran : le nom, le logo et les couleurs de l'entreprise sont des réglages.

| Page de garde | Annexes et frise |
| :---: | :---: |
| <a href="docs/pdf/report-partner.pdf"><img src="docs/previews/report-partner-cover.png" width="240" alt="Page de garde UTC x entreprise"></a> | <a href="docs/pdf/report-partner.pdf"><img src="docs/previews/report-partner-page.png" width="240" alt="Annexes avec frise Gantt"></a> |

### Slides de soutenance (`beamerthemeUTCRouge.sty`)

Thème Beamer 16:9 issu de ma soutenance AI03 : bandeau rouge UTC, blocs
arrondis, pied de page en trois zones, notes orales masquées, macros pour les
images, les étapes, les barres de durée, les logos d'entreprise et les slides de
démo avec lien vers une slide de secours.

| Titre | Résultats |
| :---: | :---: |
| <a href="docs/pdf/slides.pdf"><img src="docs/previews/slides-cover.png" width="300" alt="Slide de titre"></a> | <a href="docs/pdf/slides.pdf"><img src="docs/previews/slides-frame.png" width="300" alt="Slide de résultats"></a> |

---

## Démarrage rapide

**Prérequis :** TeX Live (`pdflatex`, `biber`), `latexmk`, GNU Make, `poppler-utils`.

```sh
# macOS
brew install --cask mactex
# Ubuntu / Debian
sudo apt-get install make latexmk biber lmodern poppler-utils \
  texlive-fonts-recommended texlive-lang-french texlive-latex-extra \
  texlive-pictures texlive-science texlive-bibtex-extra

git clone https://github.com/herald45/latex-template.git
cd latex-template
make check
```

| Modèle | Point d'entrée | À modifier |
| :--- | :--- | :--- |
| CV | [`resume/main.tex`](resume/main.tex) | le contenu de `main.tex` |
| Rapport UTC | [`report/main.tex`](report/main.tex) | métadonnées de `main.tex`, [`report/sections/`](report/sections), `references.bib` |
| Rapport UTC × entreprise | [`report-partner/main.tex`](report-partner/main.tex) | métadonnées et couleurs de `main.tex`, [`report-partner/sections/`](report-partner/sections) |
| Slides | [`slides/main.tex`](slides/main.tex) | métadonnées et slides de `main.tex` |

**Overleaf :** zippez un dossier (`resume/`, `report/`, `report-partner/` ou
`slides/`), importez-le comme nouveau projet et choisissez **pdfLaTeX**.

---

## Logos

**Les logos officiels ne sont pas dans ce dépôt, et c'est voulu.**

Le logo de l'UTC et ceux des entreprises (Safran, etc.) sont des marques
protégées : les publier dans un dépôt public demande une autorisation. L'UTC
encadre l'usage de son logo dans ses
[mentions légales](https://www.utc.fr/mentions-legales/), et le dépôt dont
s'inspire ce projet,
[utc-latex-template](https://github.com/jonathan-is-working/utc-latex-template),
fait le même choix de ne pas publier le logo UTC.

**Comment ajouter vos logos.** Si vous avez le droit de les utiliser (étudiant
ou personnel UTC, alternant autorisé par son entreprise), déposez-les dans le
dossier `branding/` du modèle concerné :

| Modèle | Fichier | Où il apparaît |
| :--- | :--- | :--- |
| `report/`, `report-partner/` | `branding/utc_su_logo.png` | page de garde |
| `report/`, `report-partner/` | `branding/utc_icon.png` | en-tête et pied de page |
| `report-partner/` | `branding/partner_logo.png` | page de garde et pied de page (logo de l'entreprise) |
| `slides/` | `branding/utc_sigle.png` | slide de titre |
| `slides/` | `logos/<fichier>` | blocs `\organisme{Nom}{fichier}` |

Le logo UTC officiel se télécharge sur
[Graphismes-UTC](https://gitlab.utc.fr/LaTeX-UTC/Graphismes-UTC) (accès UTC).

**Git les ignore.** Le `.gitignore` exclut le contenu de chaque `branding/`
(seul son `README.md` est versionné) : vous ne pouvez pas publier un logo par
erreur en faisant `git add .`.

**Sans logo, tout compile quand même.** Chaque modèle teste la présence du
fichier : s'il manque, la page de garde affiche le nom en texte (« UTC –
Université de Technologie de Compiègne », le nom de l'entreprise), et l'en-tête
ou la slide de titre s'affichent simplement sans image. Les aperçus de ce README
sont générés sans aucun logo.

---

## Commandes

| Commande | Effet |
| :--- | :--- |
| `make` | Compile les quatre modèles. |
| `make resume` / `report` / `report-partner` / `slides` | Compile un seul modèle dans `<dossier>/build/`. |
| `make check` | Compile tout, vérifie que le CV tient sur une page et qu'aucune ligne ne déborde. |
| `make previews` | Met à jour les PDF de `docs/pdf/` et les aperçus PNG du README. |
| `make clean` | Supprime les dossiers `build/`. |

---

## Conventions de commit

L'historique suit [Conventional Commits](https://www.conventionalcommits.org/) :
`feat(report): …`, `fix(slides): …`, `docs: …`, `chore(ci): …`. Scopes utilisés :
`resume`, `report`, `report-partner`, `slides`, `ci`, `readme`.

---

## Licence

Voir aussi le [CHANGELOG](CHANGELOG.md).

[MIT](LICENSE). Inspiré de
[jonathan-is-working/utc-latex-template](https://github.com/jonathan-is-working/utc-latex-template).
