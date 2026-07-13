#!/usr/bin/env bash

cat *-References.md | sort | uniq > .tmp.txt
cat .tmp.txt > *-References.md
