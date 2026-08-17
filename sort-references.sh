#!/usr/bin/env bash

cat -- *-References.md | sort | uniq >.tmp-References.md
cat .tmp-References.md >*-References.md
rm .tmp-References.md
