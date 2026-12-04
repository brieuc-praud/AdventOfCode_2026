#!/usr/bin/env -S awk -f

BEGIN {
    split("r o y g b v", ALL_COLORS, " ")
}

function pattern_matches(pattern,barcode,   n,m,i,color,expanded,pattern_color) {
    n = length(pattern)
    m = length(barcode)

    # 1) expand the pattern
    for (i=1; i<=n; i++) {
        color = substr(pattern,i,1)
        if (color == "?") {
            for (c in ALL_COLORS) {
                expanded = substr(pattern,1,i-1) ALL_COLORS[c] substr(pattern,i+1,n-i)
                if (pattern_matches(expanded, barcode) == 1) {
                    return 1
                }
            }
        }
    }

    # 2) check if the expanded pattern matches
    for (j=1; j<=m; j++) {
        color = substr(barcode,j,1)
        pattern_color = substr(pattern,(j-1)%n+1,1)
        if (color != "?" && color != pattern_color) return 0
    }

    return 1
}

{
    barcode = $0
    n = length(barcode)

    for (i=1; i<=n; i++) {
        if (pattern_matches(substr(barcode,1,i), barcode) == 1) {
            n_instruction += i
            next
        }
    }
}

END {
    print n_instruction
}
