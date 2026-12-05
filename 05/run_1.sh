#!/usr/bin/env bash

./combinations.sh input | awk -f script.awk | sort -n | uniq | paste -sd'+' | bc
