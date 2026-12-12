#!/bin/sh
# Build plumbers.html by concatenating the source parts in order.
# Usage: ./build.sh   (writes plumbers.html into the repo root)
set -e
cd "$(dirname "$0")"
cat source/part1.html source/part2.html source/part3a.html source/part3b.html source/part3c.html source/part4.html > plumbers.html
echo "Built plumbers.html ($(wc -c < plumbers.html) bytes)"
