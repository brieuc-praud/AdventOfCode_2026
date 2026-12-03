#!/usr/bin/env bash

cat input | tr 'roygbv' '612345' | fold -w 1 | sort -nr | awk -vpos=6 '{distance=($1-pos+6)%6; pos=$1; if (distance == 0) {distance=6}; count=count+distance;} END {print count}'
