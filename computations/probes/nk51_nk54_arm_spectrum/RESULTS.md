# Results: N51 level gaps and N54 preformation factor from arm_4's own spectrum

Preregistration: `PREREGISTRATION.md` (pushed 4c1937a06b before the run). Script `probe.py`,
output `probe.json`. Issue #14591. Nothing is wired into production.

## G0, exact closed form (sympy over Q(C, D, ω))

ε(1h9/2) − ε(2f7/2) = 9(C − 2D) and ε(1i11/2) − ε(2g9/2) = 11(C − 2D); ω cancels. At C₁
(C = E_TD/2, D = (10/26)C) these are exactly 27/26 and 33/26 E_TD. So production's two gaps are the
same doublets as the arm's spectrum, evaluated at a different Nilsson point.

## N51: gaps at the arm's own point (arm G)

At (C_K(q₀), 11/500) and ħω₀(A) = hw_bm_pref·A^(−1/3), C_K − 2D_N = 0.0231 and the gaps are
1.51 MeV (protons) and 1.85 MeV (neutrons) at ²¹⁰Po, against 0.47 and 0.58 MeV from C₁: about 3.2×
larger. The in-producer identity residual is 8e-95. **N51 is derived from N50**: once D_N is
fixed, the gaps follow, with no separate choice.

## N54: no special case (arm S)

With the arm's own levels straddling the closures (neutron 3p1/2 hole 2.58 MeV below 2g9/2; proton
1h11/2 hole 3.86 MeV below 2f7/2) and the same Δ and solver for every emitter, ²¹⁰Po gets a finite
pair amplitude: **s_bcs = 0.156** (0.152 with the arm's gaps too), against the hand-set 1/20. The
other five emitters move by less than 0.01 dex, so the straddle only matters at the closure. **N54 is
derived**: the special case is replaced by the same BCS rule used everywhere else. BCS residuals
are below 1e-97.

## WKB comparison (6 emitters; reported, not used to choose)

| arm | median abs dex | mean abs dex | ²¹⁰Po dex |
|---|---|---|---|
| P0 production | 1.003 | 1.246 | +0.507 |
| G (N51) | 0.726 | 1.130 | +0.507 |
| S (N54) | 1.005 | 1.166 | +0.014 |
| GS (both) | 0.727 | 1.051 | +0.025 |
| G3 (secondary) | 0.900 | 1.203 | +0.507 |

Both changes reduce the scatter, but the check is still dominated by ²²²Rn, ²²⁶Ra and ²³⁸U at
−0.85 to −2.5 dex, which neither N51 nor N54 touches.

Secondary (G3): the arm's own order puts 1j15/2 (Ω = 8) 1.33 MeV above 2g9/2, inside the 1.85 MeV
neutron doublet gap. The two-level set skips it. That is recorded, not adopted.

## Reading

Both named choices reduce to the arm's own spectrum: N51 to N50 (D_N), and N54 to the BCS rule with
the closure's hole level included. Adopting GS in production needs an owner card. It would move the
WKB check only (median 1.003 → 0.727 dex). The headline binding, Q_α and Q_β numbers do not use
these levels.
