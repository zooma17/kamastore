#!/bin/bash
FILE="core/app/Helpers/funtions.php"

echo "=== Fonction loadScreenshot() ==="
# Extraire la fonction complète
awk '/function loadScreenshot\(/ {p=1} p && /^[[:space:]]*}$/ {print; p=0} p' "$FILE"
