#!/bin/bash
echo "=== Remplacement COMPLET de loadScreenshot ==="

# 1. D'abord, modifier la fonction dans funtions.php
FILE="core/app/Helpers/funtions.php"

echo "1. Modification de la fonction dans $FILE"
cp "$FILE" "$FILE.backup.final"

# Remplacer la fonction
cat > /tmp/new_function.php << 'FUNC'
function loadScreenshot($theme_slug)
{
    // $theme_slug est déjà un slug comme "aromatic", "electro", etc.
    // Retourner DIRECTEMENT le chemin avec .jpg à la fin
    return "/assets/theme/screenshot/" . $theme_slug . ".jpg";
}
FUNC

sed -i '/function loadScreenshot/,/^[[:space:]]*}/{
    /function loadScreenshot/,/^[[:space:]]*}/ {
        /function loadScreenshot/ {
            r /tmp/new_function.php
            d
        }
        /^[[:space:]]*}/!d
    }
}' "$FILE"

echo "✓ Fonction remplacée"

# 2. Vérifier et corriger aussi dans la vue au cas où
VIEW="core/resources/views/landlord/admin/themes/index.blade.php"
if grep -q "loadScreenshot" "$VIEW"; then
    echo "2. Vérification de la vue: $VIEW"
    # S'assurer que la vue utilise bien le slug
    if grep -q "\$theme_slug = \$theme->slug" "$VIEW"; then
        echo "✓ Vue utilise déjà \$theme_slug"
    fi
fi

echo "=== Vérification finale ==="
echo "Nouvelle fonction:"
grep -n -A5 "function loadScreenshot" "$FILE"
