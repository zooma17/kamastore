#!/bin/bash
FILE="core/routes/web.php"

echo "=== Correction IMMÉDIATE de la route ==="

# Trouver et ajouter le chemin manquant
sed -i '/\$search_paths = array_merge(\$search_paths, \[/a\
                    "/var/www/kamastore/assets/theme/screenshot/{$slug}.jpg",\
                    "/var/www/kamastore/assets/theme/screenshot/{$slug}.png",' "$FILE"

echo "Chemin ajouté à la route!"
echo "=== Vérification ==="
grep -n -B5 -A5 "/var/www/kamastore/assets/theme/screenshot/{\$slug}.jpg" "$FILE"
