#!/bin/sh
# Sleek Charm — setup checklist
set -eu
cd "$(dirname "$0")"
# Hardware companion-device research / parts / build notes. No build step.
echo "1. Read RESEARCH.md, then PARTS.md, then BUILD.md."
echo "2. Prices/shipping were snapshots — re-check before ordering, and"
echo "   verify shipping/tax to your city at checkout."
echo "3. If flashing firmware: get your own SDK token from the vendor,"
echo "   keep it out of git (export it in your shell / password manager),"
echo "   and follow BUILD.md's flashing + pairing steps."
