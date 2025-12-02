<?php
// Page d'urgence - SANS Laravel
http_response_code(200);
header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html>
<head><title>Test Urgence - Kamastore</title></head>
<body>
<h1>Test d'urgence - <?= date('Y-m-d H:i:s') ?></h1>
<p>Si vous voyez ceci, PHP fonctionne mais Laravel a un problème.</p>
<p>PHP Version: <?= phpversion() ?></p>
<p>Problèmes connus:</p>
<ul>
    <li>Vérifier le fichier /var/www/kamastore/core/storage/logs/laravel.log</li>
    <li>Vérifier vendor/autoload.php</li>
    <li>Vérifier .env configuration</li>
</ul>
<hr>
<p>Logs Nginx: sudo tail -f /var/log/nginx/error.log</p>
<p>Logs PHP-FPM: sudo tail -f /var/log/php8.3-fpm.log</p>
</body>
</html>
