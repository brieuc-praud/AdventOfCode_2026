#!/usr/bin/env bash

input="$1"
extended="[none] "$(cat $input)

n=$(wc -w <<< $extended)

for i in $(seq $n)
do
    for j in $(seq $n)
    do
        for k in $(seq $n)
        do
            # for A->B buttons, A is 1 digit otherwise it is ambiguous
            awk -vi=$i -vj=$j -vk=$k '{print $i, $j, $k}' <<< $extended | tr -d '[]' | sed -E 's/(.)->/>\1/g'
        done
    done
done
