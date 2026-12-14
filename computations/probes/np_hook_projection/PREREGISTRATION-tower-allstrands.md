# Preregistration: tower level weights from all strands, at finite orders (2026-12-13)

Owner, this thread, 15:40Z: *"use all strands and try tower level weights... do at finite orders? something natural?"*
Pushed before any number. Scope (a); nothing wired. Comparison target only: `F_need = 1.013512` on the tower
(`T_need = T_wired·F_need`, audit 2026-12-08). Tower `T = Σ_{n≥0} w_n xⁿ`, `x = ħ_q² = (1 − q⁻¹)²`, wired `w_n = 1`.

Reading: level `n` of the jet tower is the nucleon core on `3 + n` strands (`H₃ ⊂ H_{3+n}`). The level weight is
the size of the object at `3 + n` strands relative to `3` strands. Fixed list (no additions after the numbers):

| id | `w_n` | note |
|---|---|---|
| A0 | Markov conditional expectation `tr_M(ι^n V³)/tr_M(V³)` | `= 1` by the Markov property: derives the wired weight |
| A1 | `(n+3)!/3!` | dim `H_{3+n}` (classical) |
| A1q | `[n+3]!/[3]!` | dim, q-analogue |
| A2 | `C_{n+3}/C_3` | dim `TL_{3+n}` (convention D is the TL quotient) |
| A2q | q-Catalan `[2m]!/([m+1]![m]!)`, `m = n+3`, over its `m = 3` value | |
| A3 | `(n+3)/3` | dim of the one-flip weight space |
| A3q | `[n+3]/[3]` | its q-analogue |

Finite orders: truncation `N = 1, 2, 3, 5` (sum `n ≤ N`) and `N = ∞` where the series converges.
Pass rule: within 0.1 % of `T_need`. With 7 readings × 5 truncations (~35 cells) and the 2026-12-12 decoy rate
0.008 per cell, about 0.3 accidental hits are expected; a single hit is not evidence. Decoy check: rerun with
`x → c·x`, `c ∈ {0.5, 0.7, 1.3, 1.5, 2}`.
Prediction: A0 = wired (−1.33 % on the cell). The size weights all have `w₁ ≥ 4/3`; those with `w₁` near 2.4 would
land near the target only by coincidence of `w₁` (2026-12-12: only `w₁` matters). No reading is derived beyond A0.
