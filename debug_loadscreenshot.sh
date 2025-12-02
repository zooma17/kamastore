#!/bin/bash
FILE="core/app/Helpers/funtions.php"

echo "=== Analyse de loadScreenshot() ==="
awk '/function loadScreenshot\(/ {p=1} p && /^[[:space:]]*}$/ {print; p=0} p' "$FILE"

echo -e "\n=== Ce que ça envoie à la route ==="
echo "La fonction appelle: route('theme.primary.screenshot', \$theme)"
echo "Mais \$theme est probablement un ID numérique, pas un slug!"
