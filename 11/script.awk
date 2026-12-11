#!/usr/bin/env -S awk -f

BEGIN {
    acc = 2026
}

{
    condition = 1
    if (NF > 5) {
        # condition parsing
        comparison = $8
        number     = $9
        if (comparison == ">") {
            condition = acc > number
        } else {
            condition = acc < number
        }
    }

    if (condition) {
        # operation parsing and evaluation
        operation = $4
        if ($3 == "acc") {
            number = $5
            if (operation == "-") acc = acc - number
        } else {
            number = $3
            if (operation == "-") acc = number - acc
        }

        if (operation == "+") acc += number
    }
}

END {
    print acc
}
