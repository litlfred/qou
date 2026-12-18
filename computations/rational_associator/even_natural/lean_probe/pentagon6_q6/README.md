# Degree-6 pentagon, budgeted kernel check (bean qou-rat8, step 3)

Scratch harness (not part of the QOU library build). Uses `U4NormalFormSort` (number-keyed merge
sort collection, `normS`/`mulS`, proved sound).

- `src/Q6/Defs.lean`: Lall = 2903040·(1+Φ₂+Φ₄+Φ₆), the five pentagon substitutions, `decN`/`encN`:
  a whole polynomial packed in ONE natural number (Lean reads a Nat literal instantly, while a
  2697-term list literal takes the elaborator more than 8 minutes).
- `src/Q6/Asm.lean`: splitting lemmas (`stepL`, `stepP`), `Φv`.
- `gen.lean` (`ulimit -s unlimited; lean -s 1000000 --run gen.lean`, ~80 s): splits every step by a
  budget of 4000 raw terms and writes `src/Q6/Lits.lean`, 162 check modules `src/Q6/C*.lean`
  (one `decide +kernel` each), and `src/Q6/Assemble.lean` (`pentagon_ev`).
- `src/Q6/Bridge.lean`: `pentagon_seven`, the pentagon for `1 + Φ₂ + Φ₄ + Φ₆` in `U4 7` (DK family evaluation of `pentagon_ev`).
- `run.py`: compiles Lits, then the checks one at a time, then Assemble (then compile Bridge). Peak ≤ 10 GB, 10–75 s each.

Build: `source scripts/lean-direct-env.sh; export LEAN_PATH=$LEAN_PATH:<here>/out`; run from this dir.
