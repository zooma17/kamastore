#!/bin/bash
FILE="core/app/Helpers/funtions.php"

echo "=== Correction de l'erreur de syntaxe ==="

# Sauvegarder
cp "$FILE" "$FILE.backup.syntax"

# Voir ce qu'il y a après la fonction loadScreenshot
LINE_START=1843
echo "Contenu à partir de la ligne $LINE_START:"
sed -n "${LINE_START},${LINE_START}+20p" "$FILE"

# La fonction semble correcte, vérifions ce qui suit
echo -e "\n=== Vérification de la structure ==="

# Compter les accolades
sed -n '1840,1900p' "$FILE" | grep -n "[{}]"

# Solution simple: vérifier manuellement
echo -e "\n=== Correction manuelle ==="

# Créer une version corrigée
cat > /tmp/fixed_function.php << 'FUNC'
function loadScreenshot($theme_slug)
{
    // $theme_slug est déjà un slug comme "aromatic", "electro", etc.
    // Retourner DIRECTEMENT le chemin avec .jpg à la fin
    return "/assets/theme/screenshot/" . $theme_slug . ".jpg";
}
FUNC

# Remplacer la fonction complète (plus sûr)
sed -i '1843,1849d' "$FILE"  # Supprimer les anciennes lignes
sed -i '1843r /tmp/fixed_function.php' "$FILE"  # Insérer la nouvelle

echo "✓ Fonction remplacée"
