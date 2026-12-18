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

## Result (Dec 18 2026): `Q6.pentagon_seven` compiles

`Pentagon (1 + phiDeg2 + phiDeg4 + phiDeg6) (t 7 0) (t 7 1) (t 7 3) (t 7 4) (t 7 5)`; `#print axioms`:
`propext, Classical.choice, Quot.sound` only (no sorry, no native_decide). Peak memory per check 13.5 GB.

Reproduce: `gen.lean` → `run.py` (C348, C366, C368 fail as below) → `gen2.lean` → `python3 patch_assemble.py` → `run2.py`.
- C348 (679 high-degree rows × 713 terms) runs out of memory: each truncated pair still costs kernel
  work, so the budget must count pairs, not only raw terms. `gen2.lean` splits it into 8 pieces.
- The triple product's coefficients reach 2.4·10¹⁹ > 2⁶⁴, so its 64-bit packing was corrupt and the kernel
  correctly refused C366. `gen2.lean` re-packs it with `decN2` (128-bit coefficient digit).
