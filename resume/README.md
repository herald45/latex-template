# CV une page (`resume.cls`)

CV d'une page, une colonne, lisible par les logiciels de tri (ATS).
Point d'entrée : [`main.tex`](main.tex). Compilation : `make resume` ou
Overleaf (pdfLaTeX).

## Utilisation minimale

```latex
\documentclass{resume}
\begin{document}
\cvheader{Prénom NOM}{prenom.nom@etu.utc.fr \cvsep +33\,6\,00\,00\,00\,00}
\section{Education}
\entry{Université de Technologie de Compiègne}{Compiègne, France}
      {Diplôme d'ingénieur}{2025 -- 2028}
\begin{itemize}
  \item Une réalisation, avec un résultat chiffré.
\end{itemize}
\end{document}
```

## Macros

| Macro | Arguments | Rôle |
| :--- | :--- | :--- |
| `\cvheader{nom}{contacts}` | nom ; contacts séparés par `\cvsep` | En-tête centré : nom en grand, ligne de contacts dessous. |
| `\cvsep` | aucun | Séparateur « · » entre deux contacts. |
| `\entry{organisation}{lieu}{poste}{dates}` | 4 textes | Entrée sur deux lignes : organisation en gras et lieu à droite, poste en italique et dates à droite. Les textes longs passent à la ligne. |
| `\oneline{texte}{dates}` | 2 textes | Entrée sur une ligne (projet, poste court), dates à droite. |
| `\gap` | aucun | Espace vertical entre deux entrées. |
| `\ph{texte}` | texte | Espace réservé `[texte]` en gras, à remplacer avant envoi. |
| `\section{titre}` | texte | Titre en MAJUSCULES suivi d'un filet. |

## Règles du modèle

- **Une page.** `make check` et `make test` échouent si le CV en fait deux.
- **Pas de petites capitales** : elles cassent l'extraction de texte des ATS.
  Les titres sont mis en majuscules par `\MakeUppercase`.
- **Palatino** (`mathpazo`) : le symbole € et les accents restent extractibles.
- Échappez `& % $ # _ { }` avec une barre oblique inverse (`R\&D`, `100\%`).

Tests : [`tests/resume/`](../tests/resume) (extraction ATS, entrées longues,
caractères spéciaux).
