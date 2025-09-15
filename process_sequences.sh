#!/bin/bash

grep "^>" multi_seq.fa | wc -l
awk 'NR%4==1' multi_seq.fa | sed 's/.*|\(.*\)|.*/\1/' | grep -oE '[0-9]'
awk '!/^>/ { gsub(/T/, "U") } 1' multi_seq.fa
awk '!/^>/ { gsub (/ACG/, "x") } 1' multi_seq.fa

