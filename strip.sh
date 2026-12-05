#!/bin/sh
# strip.sh — remove modules slim lean does not need from a lean4 checkout (run in src/).
# v3: keeps Sym/Arith (core simp needs it); drops Try + AutoTry; unopens Grind namespaces.
set -e
cd "$1/src"
DROP="Lean/Meta/Tactic/Grind Lean/Elab/Tactic/Grind Lean/Meta/Tactic/BVDecide Lean/Elab/Tactic/BVDecide Lean/Elab/Tactic/VCGen Lean/Elab/Tactic/Try Lean/Meta/Tactic/Try Lean/Elab/Tactic/AutoTry Lean/LibrarySuggestions Lean/Cadical Lean/Meta/Sym/Grind Lean/Elab/Tactic/SimpTrace Lean/Meta/Tactic/LibrarySearch Lean/Elab/Tactic/LibrarySearch Lean/Elab/Tactic/SolveByElim"
for d in $DROP; do
  rm -rf "$d" "$d.lean"
  mod=$(echo "$d" | tr / .)
  grep -rlE "^(public )?(meta )?import $mod(\.|\$| )" --include=*.lean . | xargs -r sed -i -E "/^(public )?(meta )?import ${mod}(\.[A-Za-z0-9.]*)?\s*$/d"
done
grep -rlE "^open .*Grind" --include=*.lean . | xargs -r sed -i -E '/^open /s/ [A-Za-z.]*Grind[A-Za-z.]*//g; /^open\s*$/d'
echo "stripped: $(echo $DROP | wc -w) modules/dirs"
