#!/usr/bin/env bash
cd "$(dirname "$0")" || exit 1
n=0
for f in "$@"; do n=$((n+1)); cp "$f" "photos/$(date +%Y%m%d%H%M%S)-$n.${f##*.}"; done
{ echo 'const PHOTOS = ['; ls photos | grep -Ei '\.(jpe?g|png|webp)$' | sort -r | sed 's/.*/  "photos\/&",/'; echo '];'; } > photos.js
