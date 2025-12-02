#!/bin/bash
FILE="Modules/Attributes/Resources/views/backend/child-category/all.blade.php"

# Trouver la ligne problématique
LINE_NUM=$(grep -n "@if(isset(\$all_status)" "$FILE" | head -1 | cut -d: -f1)

if [ ! -z "$LINE_NUM" ]; then
    # Afficher 5 lignes avant et après
    echo "Problème trouvé à la ligne $LINE_NUM:"
    sed -n "$((LINE_NUM-5)),$((LINE_NUM+5))p" "$FILE"
    
    # Remplacer le bloc problématique
    sed -i '/@if(isset(\$all_status)/,/@endif/{
        /@if(isset(\$all_status)/ {
            a\@if(isset($all_status) \&\& $all_status->count() > 0)
            a\    @foreach($all_status as $status)
            a\        <option value="{{ $status->id }}">{{ $status->name }}</option>
            a\    @endforeach
            a\@else
            a\    <option value="1">Active</option>
            a\    <option value="0">Inactive</option>
            a\@endif
            d
        }
        /@endif/d
    }' "$FILE"
fi
