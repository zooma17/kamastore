#!/bin/bash
echo "=== Diagnostic détaillé du problème des thèmes ==="

# 1. Vérifier la vue landlord
VIEW="core/resources/views/landlord/admin/themes/index.blade.php"
echo "1. Analyse de la vue: $VIEW"
if [ -f "$VIEW" ]; then
    echo "   - Vue existe"
    # Chercher les chemins d'images
    echo "   - Chemins d'images trouvés:"
    grep -o "src=[\"'][^\"']*[\"']" "$VIEW" | grep -i "theme\|screenshot" | head -10
    
    # Afficher un extrait
    echo "   - Extrait de la vue (lignes avec images):"
    grep -n -B2 -A2 "src=\|screenshot" "$VIEW" | head -30
else
    echo "   - Vue non trouvée!"
fi

# 2. Vérifier les assets
echo -e "\n2. Vérification des assets:"
echo "   - Screenshots dans assets/theme/screenshot/:"
ls -la /var/www/kamastore/assets/theme/screenshot/

# 3. Vérifier l'accès web
echo -e "\n3. Test d'accès web aux images:"
for img in aromatic.jpg electro.jpg furnito.jpg medicom.jpg; do
    echo -n "   https://kamastore.store/assets/theme/screenshot/$img : "
    curl -s -o /dev/null -w "%{http_code}" "https://kamastore.store/assets/theme/screenshot/$img"
    echo ""
done

# 4. Vérifier le lien symbolique
echo -e "\n4. Vérification du lien symbolique:"
ls -la /var/www/kamastore/core/public/assets_external/ 2>/dev/null || echo "   Lien symbolique non trouvé"
