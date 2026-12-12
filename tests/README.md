# Tests

`make test` (ou `bash tests/run.sh [filtre]`) compile chaque fichier
`tests/<modèle>/<cas>.tex` dans une copie isolée du dossier du modèle,
`build/tests/<modèle>/<cas>/`, comme un projet Overleaf importé depuis un
clone neuf : seuls les fichiers connus de git sont copiés, sans les dossiers
`build/` ni les logos déposés en local.

Si le dépôt est dans un dossier synchronisé (iCloud, Dropbox), les copies
peuvent expirer : compilez ailleurs avec
`TEST_OUT=/tmp/latex-tests make test`.

## Ce qui est vérifié

Pour chaque cas, dans le `.log` :

- la compilation réussit ;
- aucune boîte ne déborde (`Overfull \hbox` ou `\vbox`) ;
- aucune référence, citation ou cible de lien n'est indéfinie ;
- aucun caractère ne manque dans la police.

Plus deux vérifications du dépôt : `utc-colors.sty` est identique dans
`report/` et `report-partner/`, et aucun fichier autre qu'un `README.md`
n'est versionné dans un dossier `branding/` ou `logos/`.

## Ajouter un cas

Créez `tests/<modèle>/<cas>.tex` : un document complet qui utilise la classe
ou le thème du modèle. En tête, un commentaire dit ce que le cas garantit,
puis les directives :

| Directive | Effet |
| :--- | :--- |
| `% test: logos` | Dépose des logos factices (images du paquet `mwe`) dans `branding/` et `logos/`. |
| `% test: pages=N` | Le PDF doit faire exactement N pages. |
| `% test: text=CHAÎNE` | Le texte extrait du PDF doit contenir CHAÎNE. |
| `% test: notext=CHAÎNE` | Le texte extrait du PDF ne doit pas contenir CHAÎNE. |

Les fichiers annexes d'un cas (CSV, `.bib`) s'écrivent dans le cas lui-même
avec `filecontents*`, avant `\documentclass`.

Pièges connus :

- L'apostrophe `'` devient `’` dans le PDF : évitez-la dans `text=` et
  `notext=`.
- Un `notext=` ne prouve rien seul : vérifiez dans un autre cas, avec
  `text=`, que la même chaîne apparaît quand elle le doit.
- Les vérifications de texte demandent `pdftotext` (paquet `poppler-utils`,
  ou `brew install poppler`). Sans lui, elles sont ignorées en local et
  tournent en CI.

## Lire un échec

Le script affiche la ligne fautive (débordement, référence indéfinie…). Le log
complet est dans `build/tests/<modèle>/<cas>/test.log` ; en CI, il est joint au
run comme artefact `test-logs`.
