#!/usr/bin/env bash

sort -u 7-References.md >tmp-7-References.md
mv tmp-7-References.md 7-References.md
sed -i 's/[ \t]*$//' ./*.md
