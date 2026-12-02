#!/usr/bin/env bash
# Génère le site de démonstration : un CV par thème et par langue + une page d'accueil
# avec un menu des thèmes. Usage :
#   bash .scripts/generate.sh                    # CV d'exemple (exemple/cv-fictif.fr.json et cv-fictif.en.json)
#   CV_FR=mon-cv.json CV_EN=my-cv.json bash .scripts/generate.sh
#   THEMES="flat elegant" bash .scripts/generate.sh
set -euo pipefail

cd "$(dirname "$0")/.."

SORTIE="${SORTIE:-site}"
CV_FR="${CV_FR:-exemple/cv-fictif.fr.json}"
CV_EN="${CV_EN:-exemple/cv-fictif.en.json}"
THEMES="${THEMES:-flat stackoverflow elegant kendall macchiato onepage-plus}"
export PUPPETEER_SKIP_DOWNLOAD=1 PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1

rm -rf "$SORTIE"
mkdir -p "$SORTIE/cv"

# Dépendances (resume-cli + thèmes listés dans package.json)
if [ ! -d node_modules/resume-cli ]; then
  npm install --no-audit --no-fund
fi

OPTIONS=""
for theme in $THEMES; do
  if [ ! -d "node_modules/jsonresume-theme-$theme" ]; then
    npm install --no-audit --no-fund --no-save "jsonresume-theme-$theme"
  fi
  for langue in fr en; do
    if [ "$langue" = fr ]; then cv="$CV_FR"; else cv="$CV_EN"; fi
    [ -f "$cv" ] || { echo "CV introuvable : $cv" >&2; exit 1; }
    echo "--- thème $theme ($langue)"
    npx --no-install resume export "$SORTIE/cv/$theme.$langue.html" --resume "$cv" --theme "$theme"
  done
  OPTIONS="${OPTIONS}<option value=\"$theme\">$theme</option>"
done

# Images référencées par les CV (avatar…) : copiées à côté des pages
for cv in "$CV_FR" "$CV_EN"; do
  for f in "$(dirname "$cv")"/*.svg "$(dirname "$cv")"/*.png "$(dirname "$cv")"/*.jpg; do
    [ -f "$f" ] && cp "$f" "$SORTIE/cv/"
  done
done

# Page d'accueil : menu des thèmes injecté dans le modèle
sed "s|{{OPTIONS}}|${OPTIONS}|g" page/accueil.html > "$SORTIE/index.html"
cp page/favicon.svg "$SORTIE/"
touch "$SORTIE/.nojekyll"

echo "=== Fichiers générés dans $SORTIE ==="
ls -la "$SORTIE" "$SORTIE/cv"
