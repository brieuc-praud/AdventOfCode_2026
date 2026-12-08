#!/usr/bin/env -S awk -f

BEGIN {
    FS=": "
}

NR == 1 { pwd_seed = $2 }
NR == 2 { pwd_start = $2 }
NR == 3 { pwd_length = $2 }

END {
    # compute the required number of steps to reach a length of pwd_start+pwd_length-1
    nmax = (-1+sqrt(1+8*(pwd_start+pwd_length-1-length(seed))))/2 + 1

    string = pwd_seed
    for (n=1;n<=nmax;n++) {
        # copy string in reverse
        for (m=2*n-1;m>=n;m--) {
            string = string substr(string, m, 1)
        }
    }

    print substr(string, pwd_start, pwd_length)
}
