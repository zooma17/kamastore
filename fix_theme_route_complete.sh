#!/bin/bash
FILE="core/routes/web.php"
BACKUP="$FILE.backup.complete"

echo "=== Correction COMPLÈTE de la route theme.primary.screenshot ==="

# Sauvegarder
cp "$FILE" "$BACKUP"

# Chercher le bloc de la route
START_LINE=$(grep -n 'Route::get("assets/theme/screenshot/{theme}"' "$FILE" | cut -d: -f1)
if [ -z "$START_LINE" ]; then
    echo "Route non trouvée!"
    exit 1
fi

# Trouver la fin de la fonction (ligne avec });)
END_LINE=$((START_LINE + 1))
while true; do
    LINE_CONTENT=$(sed -n "${END_LINE}p" "$FILE")
    if [[ "$LINE_CONTENT" == *"});"* ]]; then
        break
    fi
    END_LINE=$((END_LINE + 1))
done

echo "Route trouvée de ligne $START_LINE à $END_LINE"

# Créer la nouvelle route corrigée
cat > /tmp/new_route.php << 'ROUTE'
Route::get("assets/theme/screenshot/{theme}", function ($theme){
    // Chemins à essayer pour trouver l'image du thème
    $paths = [
        // Chemin principal - où les images sont réellement stockées
        "/var/www/kamastore/assets/theme/screenshot/{$theme}.jpg",
        "/var/www/kamastore/assets/theme/screenshot/{$theme}.png",
        "/var/www/kamastore/assets/theme/screenshot/{$theme}-primary.jpg",
        
        // Chemins alternatifs
        "/var/www/kamastore/core/public/assets/theme/screenshot/{$theme}.jpg",
        "/var/www/kamastore/core/public/assets/theme/screenshot/{$theme}.png",
        
        // Pour le thème 'default'
        "/var/www/kamastore/core/resources/views/themes/default/screenshot/default.jpg",
    ];

    foreach ($paths as $path) {
        if (file_exists($path)) {
            $extension = pathinfo($path, PATHINFO_EXTENSION);
            $content_type = $extension == 'png' ? 'image/png' : 'image/jpeg';
            
            return response()->file($path, [
                'Content-Type' => $content_type,
                'Cache-Control' => 'public, max-age=31536000, immutable',
            ]);
        }
    }

    // Image par défaut si aucune image de thème n'est trouvée
    $default_paths = [
        "/var/www/kamastore/assets/theme/screenshot/default.jpg",
        "/var/www/kamastore/assets/img/no-image.jpeg",
        "/var/www/kamastore/core/public/assets/img/no-image.jpeg",
        "/var/www/kamastore/core/public/assets/common/no-image.png",
    ];

    foreach ($default_paths as $path) {
        if (file_exists($path)) {
            return response()->file($path, [
                'Content-Type' => 'image/jpeg',
                'Cache-Control' => 'public, max-age=31536000, immutable',
            ]);
        }
    }

    // 404
    abort(404);
})->name("theme.primary.screenshot");
ROUTE

# Remplacer l'ancienne route par la nouvelle
sed -i "${START_LINE},${END_LINE}d" "$FILE"
sed -i "${START_LINE}r /tmp/new_route.php" "$FILE"

echo "Route corrigée avec succès!"
echo "=== Vérification ==="
sed -n "${START_LINE},$((START_LINE+50))p" "$FILE"
