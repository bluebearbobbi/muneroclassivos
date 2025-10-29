#!/bin/bash

# Usage: ./count-jar-classes.sh [directory]
# Defaults to current directory if no arg provided.

DIR="${1:-.}"

find "$DIR" -name "*.jar" -exec sh -c '
  for jar do
    count=$(jar tf "$jar" 2>/dev/null | grep -c "\.class$" || echo "0")
    printf "%s: %s\n" "$jar" "$count"
  done
' sh {} + | sort -k2 -nr | head -50
