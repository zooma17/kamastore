#!/bin/bash
echo "=== Test détaillé de la route ==="

for theme in aromatic electro furnito; do
    echo "Thème: $theme"
    echo "URL: https://kamastore.store/assets/theme/screenshot/$theme"
    echo "Réponse:"
    curl -I "https://kamastore.store/assets/theme/screenshot/$theme"
    echo "---"
done
