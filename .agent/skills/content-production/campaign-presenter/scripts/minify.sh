#!/bin/bash
# Minify HTML output for production
# Usage: ./minify.sh input.html output.html

INPUT="${1}"
OUTPUT="${2:-${INPUT%.html}.min.html}"

if [ -z "$INPUT" ]; then
    echo "Usage: ./minify.sh input.html [output.html]"
    exit 1
fi

if ! command -v sed &> /dev/null; then
    echo "Error: sed not found"
    exit 1
fi

# Basic HTML minification:
# 1. Remove HTML comments (except conditional)
# 2. Remove leading whitespace
# 3. Remove blank lines
# 4. Collapse multiple spaces
sed -e 's/<!--[^[].*-->//g' \
    -e 's/^[[:space:]]*//' \
    -e '/^$/d' \
    -e 's/  */ /g' \
    "$INPUT" > "$OUTPUT"

ORIG_SIZE=$(wc -c < "$INPUT")
MIN_SIZE=$(wc -c < "$OUTPUT")
SAVED=$((ORIG_SIZE - MIN_SIZE))
PERCENT=$((SAVED * 100 / ORIG_SIZE))

echo "✅ Minified: $INPUT → $OUTPUT"
echo "   Original: ${ORIG_SIZE} bytes"
echo "   Minified: ${MIN_SIZE} bytes"
echo "   Saved:    ${SAVED} bytes (${PERCENT}%)"
