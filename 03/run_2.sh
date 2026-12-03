#!/usr/bin/env bash

n=$(wc -l < input)
fold -w 1 < input | awk -vN=$n '{forest[NR-1]=$1} END {\
    for (n=0;n<NR;n++)
    {
        if (forest[n] != "#") continue

        j = n%N
        i = (n-j)/N

        for (k=1;k<NR-n;k++)
        {
            m  = n+k
            jm = m%N
            im = (m-jm)/N

            dj = jm-j
            di = im-i

            if (dj <= 0) continue
            if (j-di < 0) continue

            if (forest[m] == "#")
            {
                p = n + dj*N - di
                q = n + (di+dj)*N + dj-di
                if (forest[p] == "#" && forest[q] == "#") {
                    count++
                }
            }
        }
    }

    print count
}'
