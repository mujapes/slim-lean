#!/bin/sh
# strip.sh — remove modules slim lean does not need from a lean4 checkout (run in src/).
# v5: as v4 but unopen Grind only under src/Lean (Init/Grind/Tactics needs open Parser.Tactic.Grind).
set -e
cd "$1/src"
DROP="Lean/Meta/Tactic/Grind Lean/Elab/Tactic/Grind Lean/Meta/Tactic/BVDecide Lean/Elab/Tactic/BVDecide Lean/Elab/Tactic/VCGen Lean/Elab/Tactic/Try Lean/Meta/Tactic/Try Lean/Elab/Tactic/AutoTry Lean/LibrarySuggestions Lean/Cadical Lean/Meta/Sym/Grind Lean/Elab/Tactic/SimpTrace"
for d in $DROP; do
  rm -rf "$d" "$d.lean"
  mod=$(echo "$d" | tr / .)
  grep -rlE "^(public )?(meta )?import $mod(\.|\$| )" --include=*.lean . | xargs -r sed -i -E "/^(public )?(meta )?import ${mod}(\.[A-Za-z0-9.]*)?\s*$/d"
done
grep -rlE "^open .*Grind" --include=*.lean Lean | xargs -r sed -i -E '/^open /s/ [A-Za-z.]*Grind[A-Za-z.]*//g; /^open\s*$/d'
echo "stripped: $(echo $DROP | wc -w) modules/dirs"
