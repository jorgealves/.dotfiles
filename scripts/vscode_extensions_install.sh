#!/bin/bash

installed=$(code --list-extensions)

extensions_file="$(dirname "$0")/vscode_extensions.txt"

grep -vE '^\\s*(#|$)' "$extensions_file" | while read -r extension; do
  if echo "$installed" | grep -qix "$extension"; then
    echo "$extension ✅"
  else
    code --install-extension "$extension"
    echo "$extension ➕"
  fi
done
