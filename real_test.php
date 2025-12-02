<?php
require_once __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';

try {
    $app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
    
    // Inclure le helper
    @include_once __DIR__ . '/app/Helpers/funtions.php';
    
    if (function_exists('loadScreenshot')) {
        echo "Fonction loadScreenshot existe\n";
        
        // Tester avec un slug
        $result = loadScreenshot('aromatic');
        echo "loadScreenshot('aromatic') = '$result'\n";
        
        // Vérifier la longueur
        echo "Longueur: " . strlen($result) . " caractères\n";
        
        // Afficher les caractères spéciaux
        echo "Hexdump: ";
        for ($i = 0; $i < strlen($result); $i++) {
            printf("%02X ", ord($result[$i]));
        }
        echo "\n";
        
        // Vérifier si ça finit par .jpg
        if (substr($result, -4) === '.jpg') {
            echo "✓ Termine par .jpg\n";
        } else {
            echo "✗ NE termine PAS par .jpg\n";
            echo "Derniers 10 caractères: '" . substr($result, -10) . "'\n";
        }
    } else {
        echo "Fonction loadScreenshot n'existe pas\n";
    }
} catch (Exception $e) {
    echo "Erreur: " . $e->getMessage() . "\n";
}
?>
