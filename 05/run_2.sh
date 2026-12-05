#!/usr/bin/env bash

awk -f script_2.awk input | sort -n | uniq | paste -sd'+' | bc
