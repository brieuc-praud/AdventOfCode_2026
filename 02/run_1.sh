#!/usr/bin/env bash

cat input | tr 'roygbv' '123456' | fold -w 1 | awk -vpos=1 '{distance=($1-pos+6)%6; pos=$1; if (distance == 0) {distance=6}; count=count+distance;} END {print count}'
