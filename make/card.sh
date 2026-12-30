#!/bin/sh
# The share card is the top of the page itself, squeezed into 1200x630.
# sh make/card.sh SHOT.mjs   (a script that takes URL OUT WIDTH HEIGHT), with docs/ served on port 8123
set -e
cd "$(dirname "$0")/.."
{ cat docs/index.html; echo '<style>main > section, footer { display: none } .top { padding-top: 14px !important } .top p { display: none } h1 { font-size: 88px !important } #drawer { padding-bottom: 60px !important } #drawer span { font-size: 17px }</style>'; } > docs/card.html
node "$1" http://localhost:8123/card.html docs/card.png 1200 630
rm docs/card.html
