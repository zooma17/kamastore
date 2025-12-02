#!/bin/bash
FILE="core/routes/web.php"

echo "=== Route theme.primary.screenshot ==="
# Trouver la ligne de la route
LINE=$(grep -n "theme.primary.screenshot" "$FILE" | cut -d: -f1)

if [ ! -z "$LINE" ]; then
    # Afficher 20 lignes avant
    START=$((LINE - 20))
    if [ $START -lt 1 ]; then
        START=1
    fi
    sed -n "$START,$LINE p" "$FILE"
fi
