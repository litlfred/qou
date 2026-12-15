# V(2)³ size probe: S5 results (full-table rescore with the spin-reading split)

Preregistration: `preregistration-S5.md` (commit 41e90ebb4, pushed before any run). Owner card 2026-12-15 04:55Z,
option "B: Rescore spin split, full table". Driver `s5_spin_split_rescore.py` runs the production producer
(`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) with only ρ = `w_like_over_pn` replaced,
records each nuclide's B, and restores the committed witness. Outputs: `s5-spin-split-rescore.result.json`,
`s5-summary.txt`. AME2020 values are comparison only.

ρ at q₀: baseline (j-parity) 0.7881; B1 (channel-projected) 2w₀/(w₀+w₁) = 0.6071; B2 (spin states counted)
2w₀/(3w₁+w₀) = 0.2537.

## Production arm (`arm_4`), 2548 nuclides

| | baseline (today) | B1 | B2 |
|---|---|---|---|
| binding median \|ΔB\|/B | 0.556 % | 3.368 % | 11.009 % |
| binding mean | 1.126 % | 3.621 % | 11.404 % |
| rest mass median | 5.72e-3 % | 2.88e-2 % | 9.53e-2 % |
| Q_β 1013 unified median | 9.616 % | 9.586 % | 9.608 % |
| Q_α 1051 median | 18.44 % | 14.15 % | 24.86 % |
| α half-life, 6 emitters, median \|dex\| | 1.00 | 3.42 | 7.98 |
| binding median, N = Z (42) | 0.359 % | 3.340 % | 9.785 % |
| binding median, 1 ≤ \|N−Z\| ≤ 4 (317) | 0.392 % | 3.366 % | 10.332 % |
| binding median, \|N−Z\| > 4 (2189) | 0.609 % | 3.371 % | 11.034 % |
| median signed error | +0.49 % | −3.37 % | −11.01 % |

## Predictions

1. Baseline reproduces the committed witness: **PASS** (every arm field identical).
2. Every A ≥ 3 nuclide loses binding under both arms: **PASS** (0 exceptions each).
3. B1 worse than baseline by 2×–20× (**6.1×**), B2 worse than B1 (**19.8×** baseline), neither beats baseline:
   **PASS**.

## Reading

- Both derived spin-reading splits underbind every nuclide. B1's error is almost the same in every N − Z band
  (3.34–3.37 %), so it acts as a uniform loss of strength, not a new isospin trend.
- Q_β barely moves (it is a difference of neighbours); Q_α moves both ways (better under B1, worse under B2).
  These are not reasons to prefer an arm: the binding row is the preregistered score.
- The j-parity split in production stays a reading; the spin-reading split, with either counting rule, does not
  replace it at today's bond normalisation. Nothing is wired; no producer, witness, paper block or scored row changed.
