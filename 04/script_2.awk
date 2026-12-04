#!/usr/bin/env -S awk -f

{
    barcode = $0
    n = length(barcode)

    for (i=1; i<=n; i++) {
        pattern = substr(barcode,1,i)
        for (j=1; j<=n; j++) {
            # corresponding index in the pattern
            jp = (j-1)%i+1
            color         = substr(barcode,j,1)
            pattern_color = substr(pattern,jp,1)
            if (color != pattern_color && color != "?") {
                if (pattern_color != "?") break

                if (color != "?") {
                    # the current color adds a new constraint to the pattern
                    pattern = substr(pattern,1,jp-1) color substr(pattern,jp+1,i-jp)
                }
            }
        }

        if (j == n+1) {
            # the whole barcode has been matched by the pattern
            n_instruction += i
            break
        }
    }
}

END {
    print n_instruction
}
