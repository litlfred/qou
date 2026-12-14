# Gap 2 findings: the production depth rule scores 7 of 7 at A = 208 (not blind)

Preregistration: `PREREGISTRATION.md`, pushed as 6078d72d7 before the probe existed. Probe
`shell_well_depth_probe.py`, output `result.json`, log `run.log`. Scope (a): nothing wired,
nothing Derived, no paper block changed, no measured value in any proof.

## What was tested

The well is the production shell term (folded Yukawa, range λ̄_π/2, radius λ̄_π A^(1/3),
C = −(q₀ − 1)), with the production depth rule V₀ = E_F + B_pre/A, B_pre the model's own
pre-shell binding (production witness at 9f35cba12; no AME). E_F = 24.086 MeV with m_p^pred.
B_pre/A is 7.63 (⁴⁰Ca), 7.64 (¹⁰⁰Sn), 7.58 (²⁰⁸Pb) MeV, so V₀ ≈ 1.315 E_F. An earlier note
gave 5.18 MeV and 1.215 E_F at A = 208; that is not the production B_pre/A.

Not blind: the 1.2 to 1.3 E_F window was published before this test.

## Results (closure criterion of PR 12343)

| arm | A = 40 | A = 100 | A = 208 |
|---|---|---|---|
| G2a, depth from doubly magic nucleus (V₀/E_F) | 2 of 7 (1.317) | 5 of 7 (1.317) | **7 of 7** (1.315) |
| bound states | 20 | 70 | 138 |
| G2b, every isobar's depth (V₀/E_F range) | 2 to 2 (1.210 to 1.321, 19 isobars) | 5 to 5 (1.167 to 1.333, 41) | **7 to 7** (1.207 to 1.326, 61) |
| G2c, range λ̄_π (D9 range) | 2 | 4 | 6 |
| G2d, C = 0 | 2 | 3 | 3 |

A = 208 closures, G2a: 2, 8, 20, 28, 50, 82, 126. A = 100: 2, 8, 14, 20, 28, 40, 50 (82 and 126
are above the 70 bound states). A = 40: 2, 6, 8, 14, 18 (only 20 bound states, so the 20
closure is the top of the well and the criterion cannot count it). h = 1/10 and h = 1/20 agree
at A = 40 and 100.

Heavy RMS (G2e, D13 method, D1 smooth basis refitted, 2,484 measured nuclei with A ≥ 16,
2,292 with A > 40): heavy-band detrended RMS 11.80 MeV without the shell term, 10.73 MeV with
it (−1.07 MeV); light band 4.26 → 4.53 MeV (+0.28 MeV).

## Predictions versus outcome

P1 (7 of 7 at A = 208): held. P2 (A = 40 ≤ 4, A = 100 ≤ 5): held. P3 (every isobar depth ≥ 6 at
A = 208): held, all 61 give 7. P4 (range λ̄_π worse): held, 6. P5 (C = 0 ≤ 4): held, 3.
P6 (heavy RMS lowered by less than 0.5 MeV): MISSED in the good direction, lowered by 1.07 MeV.

## What this does and does not show

1. With no new constant, the production depth rule lands in the 7/7 window at A = 208. This is
   Conditional on `CrossingStrandBondRangeHypothesis` (range λ̄_π/2) and the C premise of
   `RadialSpinOrbitReductionHypothesis`.
2. The test is weak as a test of the depth. Every isobar's depth from 1.21 to 1.33 E_F gives
   7 of 7, so any depth rule that adds a binding of 5 to 8 MeV per nucleon to E_F passes. The
   discriminating facts are elsewhere: depth E_F alone gives 6 (published), C = 0 gives 3, and
   range λ̄_π gives 6. The l² flattening comes from the well's shape at range λ̄_π/2 together
   with the corpus C, which is what route 1 of gap 2 claims.
3. At A = 40 and 100 the well binds too few states to show the higher closures, so those two
   rows test only the lower closures (2, 8 and, at A = 100, 20, 28, 50).
4. The well tested here is already production's shell term (owner card 2026-12-04). The RMS
   figure is a fresh measurement on today's contact-budget table, not a proposed change.
5. Gap 3 caveat stands: E_F uses ρ = 3/(4π λ̄_π³), that is c = 1. A depth at c = 1 scored here
   is not the same test as one at c_fcc.
6. The C/D = 2 negative result of the single-ribbon reading is untouched: this route gets l²
   from the well's shape, not from q.
