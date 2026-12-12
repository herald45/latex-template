# Contribuer

Merci de votre intérêt ! Les issues et pull requests sont les bienvenues.

## Avant d'ouvrir une pull request

1. Compilez, vérifiez et testez tous les modèles :
   ```sh
   make check
   make test
   ```
   `make check` échoue si un document ne compile pas, si le CV dépasse une
   page ou si une ligne déborde (`Overfull \hbox`). `make test` compile les
   cas limites de `tests/` (voir [`tests/README.md`](tests/README.md)).
2. Si vous modifiez une classe ou un thème, ajoutez un cas dans
   `tests/<modèle>/` qui prouve le comportement ; pour un bug, écrivez d'abord
   le cas qui échoue. Mettez aussi à jour le tableau des macros du
   `README.md` du modèle.
3. Si votre changement modifie l'apparence d'un modèle, régénérez les aperçus :
   ```sh
   make previews
   ```
4. Ne versionnez jamais de logo officiel ni de contenu confidentiel
   (rapport d'entreprise, captures internes). Les dossiers `branding/` sont
   ignorés par git pour cette raison.

## Messages de commit

Le dépôt suit [Conventional Commits](https://www.conventionalcommits.org/) :

```
<type>(<scope>): <description à l'impératif, en minuscules, sans point>
```

- Types : `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`.
- Langue : anglais pour les commits et le `README.md` racine, français pour
  le code et le reste de la doc.
- Scopes : `resume`, `report`, `report-partner`, `slides`, `ci`, `readme`.
- Exemple : `fix(report): wrap long section names in the page header`.
- Corps : obligatoire pour `feat`, `fix` et `test`, et pour tout changement
  dont la raison n'est pas évidente. Il explique le **pourquoi** (contexte,
  bug corrigé, choix fait), pas le détail du diff. Un changement trivial
  (`docs: add changelog for version 1.0.0`) peut s'en passer.

## Style LaTeX

- Code compilable avec pdfLaTeX, sans dépendance hors TeX Live.
- Un modèle = un dossier autonome, importable tel quel dans Overleaf.
- Commentaires en français, macros documentées en tête de fichier.
