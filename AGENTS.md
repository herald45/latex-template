# Guide pour les agents (IA et humains)

Ce dépôt contient quatre modèles LaTeX indépendants pour étudiants UTC. Ce
fichier donne le contexte et les règles à respecter avant de modifier quoi que
ce soit. Les dossiers ont chacun un `README.md` avec la référence complète de
leurs macros.

## Carte du dépôt

| Chemin | Contenu | Doc |
| :--- | :--- | :--- |
| `resume/` | CV une page, classe `resume.cls` | [`resume/README.md`](resume/README.md) |
| `report/` | Rapport UTC, classe `utc-report.cls` | [`report/README.md`](report/README.md) |
| `report-partner/` | Rapport UTC × entreprise, classe `utc-partner-report.cls` | [`report-partner/README.md`](report-partner/README.md) |
| `slides/` | Thème Beamer `beamerthemeUTCRouge.sty` | [`slides/README.md`](slides/README.md) |
| `tests/` | Suite de tests LaTeX et son script `run.sh` | [`tests/README.md`](tests/README.md) |
| `docs/pdf/`, `docs/previews/` | PDF d'exemple et aperçus PNG du README, générés par `make previews` | |
| `.github/workflows/ci.yml` | CI : `make check` puis `make test` sur Ubuntu | |

Chaque modèle a pour point d'entrée `<dossier>/main.tex` et compile dans
`<dossier>/build/`.

## Commandes

```sh
make check            # compile les 4 modèles, CV sur 1 page, aucune boîte qui déborde
make test             # suite de tests complète (~1 min 30)
make test T=report/   # seulement les cas dont le chemin contient « report/ »
make previews         # régénère docs/pdf et docs/previews (demande poppler)
make clean            # supprime tous les dossiers build/
```

Prérequis : TeX Live avec `pdflatex`, `biber`, `latexmk`, GNU Make ;
`poppler-utils` pour `make previews` et les vérifications de texte des tests.

## Règles à respecter

1. **Un modèle = un dossier autonome.** Il doit s'importer seul dans Overleaf.
   Aucun fichier partagé entre dossiers : `utc-colors.sty` est copié dans
   `report/` et `report-partner/` exprès, et les deux copies doivent rester
   identiques (un test le vérifie).
2. **pdfLaTeX et TeX Live uniquement.** Un nouveau paquet LaTeX doit exister
   dans TeX Live ; ajoutez le paquet Debian qui le fournit à
   `.github/workflows/ci.yml` et à la commande d'installation du `README.md`.
3. **Aucun logo officiel ni contenu confidentiel versionné.** Les logos UTC et
   d'entreprise sont des marques protégées. Les dossiers `branding/` sont
   ignorés par git ; chaque logo est chargé avec `\IfFileExists` et a un repli
   en texte. Un test échoue si une image est versionnée dans `branding/` ou
   `logos/`. Le contenu d'exemple reste générique (« Prénom NOM »,
   « Entreprise »).
4. **Zéro débordement.** Aucun `Overfull \hbox` ni `\vbox`, et le CV tient sur
   une page.
5. **CV lisible par les ATS** : pas de petites capitales, police Palatino, texte
   extractible (vérifié par `tests/resume/ats-text.tex`).
6. **CSV des citations séparé par `|`**, car babel french rend `;` actif.
7. **Les macros publiques sont une API.** Changer la signature ou le sens d'une
   macro documentée casse les documents des utilisateurs : c'est un
   `BREAKING CHANGE` (version majeure). Préférez ajouter une macro.

## Modifier un modèle

1. Modifiez la classe ou le thème.
2. Ajoutez ou adaptez un cas dans `tests/<modèle>/` qui prouve le
   comportement (voir [`tests/README.md`](tests/README.md)). Pour un bug,
   écrivez d'abord le cas qui échoue.
3. Lancez `make check` et `make test`.
4. Mettez à jour le tableau des macros dans `<modèle>/README.md`.
5. Si l'apparence change, lancez `make previews` et versionnez les PDF et PNG
   régénérés.
6. Ajoutez une ligne dans la section `[Unreleased]` du `CHANGELOG.md`.

## Conventions

- **Langue** : `README.md` racine et messages de commit en anglais ;
  commentaires LaTeX et reste de la documentation en français.
- **Commits** : [Conventional Commits](https://www.conventionalcommits.org/)
  v1.0.0-beta.3, sans `!` (un changement cassant s'écrit
  `BREAKING CHANGE:` en début de corps). Types : `feat`, `fix`, `docs`,
  `style`, `refactor`, `perf`, `test`, `chore`. Scopes : `resume`, `report`,
  `report-partner`, `slides`, `ci`, `readme`. Le corps explique le pourquoi ;
  il est attendu pour tout `feat`, `fix` ou `test` et pour tout changement non
  évident.
- **Style LaTeX** : indentation de 2 espaces, UTF-8, macros internes préfixées
  `\utc@` ou `\partner@`. Commentez toute nouvelle macro publique au-dessus
  de sa définition, avec un exemple d'appel.
