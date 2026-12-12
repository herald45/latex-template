# Changelog

Toutes les évolutions notables de ce dépôt. Format inspiré de
[Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), versions selon
[SemVer](https://semver.org/lang/fr/).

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
