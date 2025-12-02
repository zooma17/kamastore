<?php
// Inclure la fonction
require_once __DIR__ . '/core/app/Helpers/funtions.php';

// Tester plusieurs slugs
$slugs = ['aromatic', 'electro', 'furnito', 'medicom', 'food', 'grocery', 'martfury'];

foreach ($slugs as $slug) {
    $image = loadScreenshot($slug);
    echo "$slug -> $image\n";
    
    // Vérifier si le fichier existe
    $full_path = __DIR__ . $image;
    echo "  Fichier existe: " . (file_exists($full_path) ? 'OUI' : 'NON');
    if (file_exists($full_path)) {
        echo " (" . filesize($full_path) . " octets)";
    }
    echo "\n\n";
}

// Tester aussi ce que la vue utilise
echo "=== Test des données de la vue ===\n";
// Simuler la logique du contrôleur
$all_themes = getAllThemeDataForAdmin(); // Si cette fonction existe
?>
