#!/bin/bash
# PostToolUse hook: runs a linter/formatter check after every Edit/Write.
# Customize this for your project's linter (eslint, prettier, ruff, etc.)
#
# The hook receives JSON on stdin with the tool input. Extract the file path:
f=$(jq -r '.tool_input.file_path')

# Example: run prettier on JS/TS/Svelte files
# echo "$f" | grep -qE '\.(js|ts|tsx|svelte)$' || exit 0
# cd "$(git rev-parse --show-toplevel)" && npx prettier --check "$f" 2>&1 | head -5

# Example: run ruff on Python files
# echo "$f" | grep -qE '\.py$' || exit 0
# ruff check "$f" 2>&1 | head -5
