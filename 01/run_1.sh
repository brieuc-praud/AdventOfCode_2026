#!/usr/bin/env bash

sort -g input | uniq -c | sed 's/^ *//' | sort -g | tail -n 3 | cut -d' ' -f 2 | paste -sd '*' | bc
