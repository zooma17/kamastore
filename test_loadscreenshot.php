<?php
// Inclure la fonction
require_once __DIR__ . '/core/app/Helpers/funtions.php';

// Tester avec tous les thèmes
$themes = ['aromatic', 'electro', 'furnito', 'medicom', 'bookpoint', 'casual', 'hexfashion'];

echo "Test de loadScreenshot():\n";
foreach ($themes as $theme) {
    $result = loadScreenshot($theme);
    echo "$theme: '$result'\n";
    
    // Vérifier si le fichier existe
    $full_path = __DIR__ . $result;
    echo "  Existe? " . (file_exists($full_path) ? 'OUI' : 'NON') . "\n";
    
    if (file_exists($full_path)) {
        echo "  Taille: " . filesize($full_path) . " octets\n";
    }
    echo "\n";
}
?>
