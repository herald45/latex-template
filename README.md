<div align="center">

# LaTeX Templates

**My LaTeX templates: one-page resume, UTC report, UTC × company report and defense slides.**

*Four pdfLaTeX templates, ready for Overleaf or a local build, each in its own folder.*

[![CI](https://img.shields.io/github/actions/workflow/status/herald45/latex-template/ci.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white&label=CI)](.github/workflows/ci.yml)
[![LaTeX](https://img.shields.io/badge/LaTeX-pdfLaTeX-008080?style=for-the-badge&logo=latex&logoColor=white)](#quick-start)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](LICENSE)

<p align="center">
  <a href="#overview">Overview</a> •
  <a href="#quick-start">Quick start</a> •
  <a href="#logos">Logos</a> •
  <a href="#commands">Commands</a> •
  <a href="#tests">Tests</a> •
  <a href="#reusing-a-template">Reuse</a> •
  <a href="#commit-conventions">Commits</a> •
  <a href="CONTRIBUTING.md">Contributing</a>
</p>

</div>

---

## Overview

### One-page resume (`resume.cls`)

A clean resume for consulting, banking and tech: one column, thin rules,
right-aligned dates. The Palatino font and uppercase headings keep the text
readable by applicant tracking systems (ATS), euro sign included.

<a href="docs/pdf/resume.pdf"><img src="docs/previews/resume.png" width="300" alt="One-page resume with Education, Experience, Projects and Skills sections"></a>

### UTC report (`utc-report.cls`)

Course or project report: cover page with yellow rules, running header with the
current section and the course code, yellow-underlined sections, yellow bullets,
`biblatex` bibliography and interview quotes read from a CSV file.

| Cover page | Content |
| :---: | :---: |
| <a href="docs/pdf/report.pdf"><img src="docs/previews/report-cover.png" width="240" alt="UTC report cover page"></a> | <a href="docs/pdf/report.pdf"><img src="docs/previews/report-page.png" width="240" alt="Page with a figure and a table"></a> |

### UTC × company report (`utc-partner-report.cls`)

Apprenticeship (AE01, AE02), internship or industrial project report co-branded
with a company: dual visual identity (UTC yellow + company colour), logos side
by side, fields for the UTC tutor, the company mentor, the department and the
period, and a Gantt timeline of the assignments. Built from my Safran report:
the company name, logo and colours are settings.

| Cover page | Appendix and timeline |
| :---: | :---: |
| <a href="docs/pdf/report-partner.pdf"><img src="docs/previews/report-partner-cover.png" width="240" alt="UTC x company cover page"></a> | <a href="docs/pdf/report-partner.pdf"><img src="docs/previews/report-partner-page.png" width="240" alt="Appendix with Gantt timeline"></a> |

### Defense slides (`beamerthemeUTCRouge.sty`)

A 16:9 Beamer theme taken from my AI03 defense: UTC red title band, rounded
blocks, three-part footer, hidden speaker notes, and macros for images, steps,
duration bars, company logos and demo slides linking to a backup slide.

| Title | Results |
| :---: | :---: |
| <a href="docs/pdf/slides.pdf"><img src="docs/previews/slides-cover.png" width="300" alt="Title slide"></a> | <a href="docs/pdf/slides.pdf"><img src="docs/previews/slides-frame.png" width="300" alt="Results slide"></a> |

---

## Quick start

**Requirements:** TeX Live (`pdflatex`, `biber`), `latexmk`, GNU Make, `poppler-utils`.

```sh
# macOS
brew install --cask mactex
# Ubuntu / Debian
sudo apt-get install make latexmk biber lmodern poppler-utils \
  texlive-fonts-recommended texlive-lang-french texlive-latex-extra \
  texlive-pictures texlive-science texlive-bibtex-extra texlive-plain-generic

git clone https://github.com/herald45/latex-template.git
cd latex-template
make check
```

| Template | Entry point | What to edit |
| :--- | :--- | :--- |
| Resume | [`resume/main.tex`](resume/main.tex) | the content of `main.tex` |
| UTC report | [`report/main.tex`](report/main.tex) | metadata in `main.tex`, [`report/sections/`](report/sections), `references.bib` |
| UTC × company report | [`report-partner/main.tex`](report-partner/main.tex) | metadata and colours in `main.tex`, [`report-partner/sections/`](report-partner/sections) |
| Slides | [`slides/main.tex`](slides/main.tex) | metadata and slides in `main.tex` |

**Overleaf:** zip one folder (`resume/`, `report/`, `report-partner/` or
`slides/`), upload it as a new project and select **pdfLaTeX**.

---

## Logos

**Official logos are not in this repository, on purpose.**

The UTC logo and company logos (Safran, etc.) are protected trademarks:
publishing them in a public repository requires permission. UTC regulates the
use of its logo in its [legal notice](https://www.utc.fr/mentions-legales/),
and the repository this project draws on,
[utc-latex-template](https://github.com/jonathan-is-working/utc-latex-template),
also chose not to publish the UTC logo.

**How to add your logos.** If you are allowed to use them (UTC student or
staff, apprentice authorised by their company), put them in the `branding/`
folder of the template:

| Template | File | Where it appears |
| :--- | :--- | :--- |
| `report/`, `report-partner/` | `branding/utc_su_logo.png` | cover page |
| `report/`, `report-partner/` | `branding/utc_icon.png` | header and footer |
| `report-partner/` | `branding/partner_logo.png` | cover page and footer (company logo) |
| `slides/` | `branding/utc_sigle.png` | title slide |
| `slides/` | `logos/<file>` | `\organisme{Name}{file}` blocks |

The official UTC logo can be downloaded from
[Graphismes-UTC](https://gitlab.utc.fr/LaTeX-UTC/Graphismes-UTC) (UTC login).

**Git ignores them.** `.gitignore` excludes the content of every `branding/`
folder (only its `README.md` is tracked), so `git add .` cannot publish a logo
by mistake. A test also fails if an image is ever tracked there.

**Everything compiles without logos.** Each template checks whether the file
exists: if not, the cover page shows the name as text ("UTC – Université de
Technologie de Compiègne", the company name), and the header or title slide
simply shows no image. The previews in this README are built without any logo.

---

## Commands

| Command | Effect |
| :--- | :--- |
| `make` | Builds the four templates. |
| `make resume` / `report` / `report-partner` / `slides` | Builds one template into `<folder>/build/`. |
| `make check` | Builds everything, checks that the resume fits on one page and that no line overflows. |
| `make test` | Runs the test suite (`make test T=report/` for one template). |
| `make previews` | Updates the PDFs in `docs/pdf/` and the README preview images. |
| `make clean` | Deletes the `build/` folders. |

---

## Tests

`make test` builds 20 edge cases in isolated copies of the templates, like an
Overleaf project imported from a fresh clone, and fails on any overflowing box,
undefined reference or missing character. The cases cover:

- **resume:** ATS-extractable text (uppercase headings, €, accents), very long
  entries, special characters, one page guaranteed;
- **reports:** with and without logos, very long section titles, default
  metadata, optional fields, CSV interview quotes, bibliography;
- **slides:** with and without logos, hidden and shown speaker notes, links to
  backup slides;
- **repository:** no tracked logo, identical UTC palette in both reports.

CI runs `make check` then `make test` on every push. Details and how to add a
case: [`tests/README.md`](tests/README.md).

---

## Reusing a template

Each folder is self-contained and documented: its `README.md` lists every
macro with its arguments, defaults and a minimal example.

| Template | Macro reference |
| :--- | :--- |
| Resume | [`resume/README.md`](resume/README.md) |
| UTC report | [`report/README.md`](report/README.md) |
| UTC × company report | [`report-partner/README.md`](report-partner/README.md) |
| Slides | [`slides/README.md`](slides/README.md) |

**With an AI coding assistant** (Claude Code, Codex, Cursor…):
[`AGENTS.md`](AGENTS.md) gives the repository map, the commands and the rules to
follow (self-contained folders, no tracked logo, zero overflow). `CLAUDE.md`
imports it.

---

## Commit conventions

History follows [Conventional Commits](https://www.conventionalcommits.org/):
`feat(report): …`, `fix(slides): …`, `docs: …`, `chore(ci): …`. Scopes in use:
`resume`, `report`, `report-partner`, `slides`, `ci`, `readme`. The message body
explains the why of every `feat`, `fix` or `test` commit.

---

## License

[MIT](LICENSE). Inspired by
[jonathan-is-working/utc-latex-template](https://github.com/jonathan-is-working/utc-latex-template).
See also the [CHANGELOG](CHANGELOG.md).
