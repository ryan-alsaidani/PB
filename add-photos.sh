#!/usr/bin/env bash
# Usage: bash add-photos.sh /path/to/photo1.jpg [more...]
cd "$(dirname "$0")" || exit 1
n=0
for f in "$@"; do
  e=$(echo "${f##*.}" | tr 'A-Z' 'a-z')
  case $e in jpg|jpeg|png|webp) n=$((n+1)); cp "$f" "photos/$(date +%Y%m%d%H%M%S)-$n.$e";; *) echo "Skipped: $f";; esac
done
{ echo 'const PHOTOS = ['; ls photos | grep -Ei '\.(jpe?g|png|webp)$' | sort -r | sed 's/.*/  "photos\/&",/'; echo '];'; } > photos.js
echo "Added $n photo(s)."
