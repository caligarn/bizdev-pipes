#!/bin/bash
# Regenerates index.html with the latest sponsors.json data embedded inline.
# Usage: bash build.sh

DATA=$(python3 -c "import json,sys; print(json.dumps(json.load(open('sponsors.json')),separators=(',',':')))")

# Replace the DATA line between DATA_START and DATA_END markers
sed -i '' "/^\/\/ DATA_START/,/^\/\/ DATA_END/{
  /^\/\/ DATA_START/!{/^\/\/ DATA_END/!d;}
  /^\/\/ DATA_START/a\\
const DATA = ${DATA};
}" index.html

echo "index.html updated with latest sponsors.json data."
