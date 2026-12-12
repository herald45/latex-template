#!/usr/bin/env bash
# Suite de tests LaTeX du dépôt.
#
# Chaque fichier tests/<modèle>/<cas>.tex est compilé dans une copie isolée
# du dossier du modèle (build/tests/<modèle>/<cas>/), comme un projet
# Overleaf importé depuis un clone neuf, puis vérifié.
#
# Usage : tests/run.sh [filtre]
#   tests/run.sh             tous les tests
#   tests/run.sh report/     seulement les tests du rapport UTC
#   tests/run.sh logos       tous les cas dont le chemin contient « logos »
#
# Directives, en tête du fichier de test (une par ligne) :
#   % test: logos          dépose des logos factices (images du paquet mwe)
#                          dans branding/ et logos/
#   % test: pages=N        le PDF doit faire exactement N pages
#   % test: text=CHAÎNE    le texte extrait du PDF doit contenir CHAÎNE
#   % test: notext=CHAÎNE  le texte extrait du PDF ne doit pas contenir CHAÎNE
#
# Vérifié pour chaque cas, dans le .log : compilation sans erreur, aucune
# boîte qui déborde (Overfull \hbox ou \vbox), aucune référence, citation ou
# cible de lien indéfinie, aucun caractère absent de la police.
#
# Les vérifications de texte demandent pdftotext (poppler-utils) ; sans lui,
# elles sont ignorées et signalées. Compatible bash 3.2 (macOS) et Linux.

ROOT=$(cd "$(dirname "$0")/.." && pwd)
FILTER=${1:-}
# Dossier de travail ; TEST_OUT permet de compiler hors d'un dossier
# synchronisé (iCloud, Dropbox) où les copies peuvent échouer.
OUT=${TEST_OUT:-$ROOT/build/tests}

# Lignes de log non coupées à 79 caractères, pour que les motifs ci-dessous
# trouvent les avertissements longs.
export max_print_line=10000 error_line=254 half_error_line=238

HAVE_PDFTOTEXT=0
command -v pdftotext >/dev/null 2>&1 && HAVE_PDFTOTEXT=1

passed=0
failed=0
text_skipped=0
failures=""

report() { # report <nom> <erreurs>
  if [ -z "$2" ]; then
    passed=$((passed + 1))
    printf 'ok    %s\n' "$1"
  else
    failed=$((failed + 1))
    failures="$failures $1"
    printf 'FAIL  %s\n%s\n' "$1" "$2"
  fi
}

# --- Vérifications du dépôt (sans compilation) ---------------------------

repo_checks() {
  if [ -n "$FILTER" ] && ! printf 'repo' | grep -qF -- "$FILTER"; then return; fi

  errors=""
  if ! cmp -s "$ROOT/report/utc-colors.sty" "$ROOT/report-partner/utc-colors.sty"; then
    errors="      report/utc-colors.sty et report-partner/utc-colors.sty divergent"
  fi
  report "repo/utc-colors-identiques" "$errors"

  if git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1; then
    tracked=$(git -C "$ROOT" ls-files '*/branding/*' '*/logos/*' | grep -v '/README\.md$')
    errors=""
    [ -n "$tracked" ] && errors="      fichiers versionnés dans branding/ ou logos/ :
$tracked"
    report "repo/aucun-logo-versionne" "$errors"
  fi
}

# --- Cas LaTeX -----------------------------------------------------------

add_logos() { # add_logos <dossier de travail>
  png=$(kpsewhich example-image.png)
  pdf=$(kpsewhich example-image.pdf)
  if [ -d "$1/branding" ]; then
    for f in utc_su_logo.png utc_icon.png partner_logo.png utc_sigle.png; do
      cp "$png" "$1/branding/$f"
    done
  fi
  if [ -d "$1/logos" ]; then
    cp "$pdf" "$1/logos/entreprise-a.pdf"
    cp "$pdf" "$1/logos/entreprise-b.pdf"
  fi
}

check_log() { # check_log <fichier .log> ; écrit les problèmes sur stdout
  log=$1
  grep -E 'Overfull \\[hv]box' "$log" | sed 's/^/      déborde : /'
  grep -E 'LaTeX Warning: (Reference|Citation) .* undefined' "$log" | sed 's/^/      indéfini : /'
  grep -F 'has been referenced but does not exist' "$log" | sed 's/^/      lien cassé : /'
  grep -F 'Missing character: There is no' "$log" | sed 's/^/      caractère absent : /'
  grep -E 'Label\(s\) may have changed|Please \(re\)run Biber' "$log" | sed 's/^/      non stabilisé : /'
}

# Copie le contenu d'un clone neuf du modèle : fichiers suivis par git et
# nouveaux fichiers non ignorés. Les dossiers build/ et les logos déposés en
# local (ignorés par git) ne sont pas copiés.
copy_template() { # copy_template <modèle> <dossier de travail>
  if git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1; then
    files=$(cd "$ROOT" && git ls-files --cached --others --exclude-standard -- "$1")
    [ -n "$files" ] || return 1
    (cd "$ROOT" && printf '%s\n' "$files" | while IFS= read -r f; do
       [ -f "$f" ] || continue   # fichier supprimé mais encore suivi
       mkdir -p "$2/$(dirname "${f#"$1"/}")" && cp "$f" "$2/${f#"$1"/}" || exit 1
     done)
  else
    cp -R "$ROOT/$1/." "$2/" || return 1
    rm -rf "$2/build"
    for d in branding logos; do
      [ -d "$2/$d" ] && find "$2/$d" -type f ! -name README.md -exec rm -f {} +
    done
    return 0
  fi
}

run_case() { # run_case <chemin du .tex>
  src=$1
  rel=${src#"$ROOT/tests/"}
  tpl=${rel%%/*}
  name=${rel%.tex}
  work="$OUT/$name"

  rm -rf "$work"
  mkdir -p "$work"
  if ! copy_template "$tpl" "$work" || ! cp "$src" "$work/test.tex"; then
    report "$name" "      copie du modèle échouée vers $work"
    return
  fi

  directives=$(sed -n 's/^% test: //p' "$src")
  printf '%s\n' "$directives" | grep -qx 'logos' && add_logos "$work"

  if ! (cd "$work" && latexmk -pdf -interaction=nonstopmode -halt-on-error \
        -file-line-error test.tex) >"$work/latexmk.out" 2>&1; then
    first=$(grep -m1 -E '^\./[^:]+:[0-9]+:|^! ' "$work/test.log" 2>/dev/null)
    report "$name" "      compilation échouée : ${first:-voir $work/latexmk.out}"
    return
  fi

  errors=$(check_log "$work/test.log")

  expected=$(printf '%s\n' "$directives" | sed -n 's/^pages=//p')
  if [ -n "$expected" ]; then
    got=$(sed -n 's/^Output written on test\.pdf (\([0-9]*\) page.*/\1/p' "$work/test.log")
    [ "$got" = "$expected" ] || errors="$errors
      pages : $got au lieu de $expected"
  fi

  if printf '%s\n' "$directives" | grep -qE '^(no)?text='; then
    if [ "$HAVE_PDFTOTEXT" = 1 ]; then
      # Texte sur une seule ligne, espaces normalisés : une phrase coupée en
      # fin de ligne reste trouvable.
      pdftotext -enc UTF-8 "$work/test.pdf" - | tr '\n\f\t' '   ' | tr -s ' ' >"$work/test.txt"
      while IFS= read -r line; do
        case $line in
          text=*)
            grep -qF -- "${line#text=}" "$work/test.txt" \
              || errors="$errors
      texte absent du PDF : ${line#text=}" ;;
          notext=*)
            grep -qF -- "${line#notext=}" "$work/test.txt" \
              && errors="$errors
      texte inattendu dans le PDF : ${line#notext=}" ;;
        esac
      done <<EOF
$directives
EOF
    else
      text_skipped=$((text_skipped + 1))
    fi
  fi

  # Supprime la ligne vide de tête laissée par les concaténations.
  errors=$(printf '%s\n' "$errors" | sed '/^$/d')
  report "$name" "$errors"
}

repo_checks

for src in "$ROOT"/tests/*/*.tex; do
  case ${src#"$ROOT/tests/"} in
    *"$FILTER"*) run_case "$src" ;;
  esac
done

echo
[ "$text_skipped" -gt 0 ] && \
  echo "Note : pdftotext absent, vérifications de texte ignorées pour $text_skipped cas (elles tournent en CI)."
echo "$passed réussi(s), $failed échoué(s)."
if [ "$failed" -gt 0 ]; then
  echo "Échecs :$failures"
  echo "Logs : $OUT/<modèle>/<cas>/test.log"
  exit 1
fi
