# Changelog

Toutes les évolutions notables de ce dépôt. Format inspiré de
[Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), versions selon
[SemVer](https://semver.org/lang/fr/).

## [1.1.0] - 2026-12-12

### Ajouté
- `tests/` : 20 cas limites compilés en isolation (`make test`), lancés en CI,
  avec les logs joints en cas d'échec.
- Un `README.md` par modèle avec la référence complète des macros.
- `AGENTS.md` (et `CLAUDE.md`) : carte du dépôt et règles pour les assistants IA.

### Modifié
- CI : actions `checkout` et `upload-artifact` en v7 (Node.js 24).
- Le `README.md` racine est en anglais.
- `make check` lit le nombre de pages du CV dans le log : plus besoin de
  poppler.

### Corrigé
- Les titres de section longs passent à la ligne dans le corps des deux
  rapports (avant, ils débordaient de la page).
- Un nom d'entreprise long ne déborde plus du pied de page de
  `report-partner`.
- La CI et la commande d'installation du README incluent
  `texlive-plain-generic` (paquets `ulem` et `xstring`).

## [1.0.0] - 2026-12-12

### Ajouté
- `resume/` : CV une page lisible par les ATS (Palatino, titres en majuscules).
- `report/` : classe de rapport UTC avec bibliographie et citations d'entretien.
- `report-partner/` : classe de rapport UTC × entreprise (nom, logo et couleurs
  configurables, frise Gantt).
- `slides/` : thème Beamer `UTCRouge` et deck de soutenance d'exemple.
- `Makefile` (`make check`, `make previews`), CI GitHub Actions, aperçus.

### Corrigé
- Les titres de section longs ne débordent plus de l'en-tête de page.
