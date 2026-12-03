#!/usr/bin/env bash

n=$(wc -l < input)
fold -w 1 < input | awk -vN=$n '{forest[NR-1]=$1} END {\
    for (n=0;n<NR;n++)
    {
        if (forest[n] != "#") continue

        j=n%N
        i=(n-j)/N

        for (k=j+1;k<N;k++)
        {
            if (i+(k-j) >= N) break

            m = i*N+k
            if (forest[m] == "#")
            {
                p = n+(k-j)*N
                q = m+(k-j)*N
                if (forest[p] == "#" && forest[q] == "#") count++
            }
        }
    }

    print count
}'
