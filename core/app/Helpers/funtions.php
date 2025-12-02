<?php
// Version minimale sûre - Restauré le $(date)
if (!function_exists('loadScreenshot')) {
    function loadScreenshot($theme_slug) {
        return "/assets/theme/screenshot/default.jpg";
    }
}
