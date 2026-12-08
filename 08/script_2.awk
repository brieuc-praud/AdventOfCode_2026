#!/usr/bin/env -S awk -f

function ceil(x) {
    # round to upper integer
    return (x == int(x)) ? x : int(x)+1
}

function simplify_index(m) {
    # number of repetitions required to reach index m
    nrepeat = ceil((-1+sqrt(1+8*(m-length(pwd_seed))))/2)
    # relative position in the copied substring
    r = m - (nrepeat-1)*nrepeat/2 - length(pwd_seed)
    # position it has been copied from
    new_m = 2*nrepeat-r

    if (new_m <= length(pwd_seed)) return new_m
    return simplify_index(new_m)
}

BEGIN {
    FS=": "
}

NR == 1 { pwd_seed   = $2 }
NR == 2 { pwd_start  = $2 }
NR == 3 { pwd_length = $2 }

END {
    pwd_start += 100000000000000

    password = ""
    for (m=pwd_start;m<pwd_start+pwd_length;m++) {
        n = simplify_index(m)
        password = password substr(pwd_seed,n,1)
    }

    print password
}
