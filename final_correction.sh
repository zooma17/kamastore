#!/bin/bash
FILE="core/app/Helpers/funtions.php"

echo "=== Remplacement FINAL de loadScreenshot ==="

# Vérifier le contenu actuel
if grep -q "return route('theme.primary.screenshot'" "$FILE"; then
    echo "Ancienne version détectée. Remplacement..."
    
    # Créer la nouvelle version
    cat > /tmp/loadscreenshot_final.php << 'FUNCTION'
function loadScreenshot($theme_slug)
{
    // Retourne le chemin DIRECT avec .jpg à la fin
    // $theme_slug est déjà un slug comme "aromatic", "electro", etc.
    return "/assets/theme/screenshot/" . $theme_slug . ".jpg";
}
FUNCTION

    # Remplacer
    sed -i '/function loadScreenshot/,/^[[:space:]]*}/{
        /function loadScreenshot/,/^[[:space:]]*}/ {
            /function loadScreenshot/ {
                r /tmp/loadscreenshot_final.php
                d
            }
            /^[[:space:]]*}/!d
        }
    }' "$FILE"
    
    echo "✓ Fonction remplacée"
else
    echo "✓ Fonction déjà corrigée"
fi

echo "=== Vérification finale ==="
grep -n -A5 "function loadScreenshot" "$FILE"
