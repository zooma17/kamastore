<?php
echo "<h1>Diagnostic - " . date('Y-m-d H:i:s') . "</h1>";
echo "<p>PHP: " . phpversion() . "</p>";
echo "<p>Serveur: " . $_SERVER['SERVER_SOFTWARE'] . "</p>";
echo "<p>Functions chargées: " . (function_exists('loadScreenshot') ? 'OUI' : 'NON') . "</p>";
echo "<hr><p>Test terminé</p>";
?>
