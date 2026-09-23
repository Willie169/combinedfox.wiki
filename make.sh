#!/usr/bin/env bash

sort -u 7-References.md >tmp-7-References.md
mv tmp-7-References.md 7-References.md
sed -i 's/[ \t]*$//' ./*.md
shopt -s globstar nullglob
for f in **/*; do
  (
  cd "$(dirname "$f")" || exit
  ff="$(basename "$f")"
  case "$f" in
    *.sh)
      chmod 755 "$ff"
      ;;
    *)
      chmod 644 "$ff"
      ;;
  esac
  )
done
