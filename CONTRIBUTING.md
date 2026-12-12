# Contribuer

Merci de votre intérêt ! Les issues et pull requests sont les bienvenues.

## Avant d'ouvrir une pull request

1. Compilez et vérifiez tous les modèles :
   ```sh
   make check
   ```
   La commande échoue si un document ne compile pas, si le CV dépasse une page
   ou si une ligne déborde (`Overfull \hbox`).
2. Si votre changement modifie l'apparence d'un modèle, régénérez les aperçus :
   ```sh
   make previews
   ```
3. Ne versionnez jamais de logo officiel ni de contenu confidentiel
   (rapport d'entreprise, captures internes). Les dossiers `branding/` sont
   ignorés par git pour cette raison.

## Messages de commit

Le dépôt suit [Conventional Commits](https://www.conventionalcommits.org/) :

```
<type>(<scope>): <description à l'impératif, en minuscules, sans point>
```

- Types : `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`.
- Scopes : `resume`, `report`, `report-partner`, `slides`, `ci`, `readme`.
- Exemple : `fix(report): wrap long section names in the page header`.

## Style LaTeX

- Code compilable avec pdfLaTeX, sans dépendance hors TeX Live.
- Un modèle = un dossier autonome, importable tel quel dans Overleaf.
- Commentaires en français, macros documentées en tête de fichier.
