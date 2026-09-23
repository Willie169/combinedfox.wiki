#!/usr/bin/env bash

shellcheck "$0"
shfmt -w "$0"
sort -u 7-References.md >tmp-7-References.md
mv tmp-7-References.md 7-References.md
sed -i 's/[ \t]*$//' ./*.md
shopt -s globstar nullglob
for f in **/*; do
  (
    cd "$(dirname "$f")" || exit
    ff="$(basename "$f")"
    if [ -d "$f" ]; then
      chmod 755 "$ff"
    else
      case "$f" in
        *.sh)
          chmod 755 "$ff"
          ;;
        *)
          chmod 644 "$ff"
          ;;
      esac
    fi
  )
done
