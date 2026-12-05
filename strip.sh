#!/bin/sh
# strip.sh — remove modules slim lean does not need from a lean4 checkout (run in src/).
# v1: the grind/bv_decide/vcgen/try/library-search tactic cluster + cadical.
set -e
cd "$1/src"
DROP="Lean/Elab/Tactic/Grind/BVDecide Lean/Elab/Tactic/Grind/BVDecide.lean"
for d in $DROP; do
  rm -rf "$d" "$d.lean"
  mod=$(echo "$d" | tr / .)
  grep -rlE "^(public )?(meta )?import $mod(\.|\$| )" --include=*.lean . | xargs -r sed -i -E "/^(public )?(meta )?import ${mod}(\.[A-Za-z0-9.]*)?\s*$/d"
done
echo "stripped: $(echo $DROP | wc -w) modules/dirs"
