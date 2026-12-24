# Does cell consistency fix the spacing d at every A? No (2026-12-05)

Bean `qou-mbfv`; issue 12125 / PR 12131 branch. Preregistration (pushed first, 6 primary tests): `computations/probes/bond_length_cell_consistency_all_a/PREREGISTRATION.md`. Probe `cell_consistency_probe.py`, witness `cell-consistency.witness.json` (mpmath, proton pin; **no nuclear datum read**). Nothing wired.

## Literature first
Davies-Nix and Bethe-Weizsacker (finite-range charge, `(a/R)^2`); surface corrections to mean pair distance in finite packed clusters (Bohr-Mottelson vol. 1). Prediction: discrete sum and uniform ball differ by a surface term, so equality defines a d that varies with A.

## Question
Define `d*(A)` as the spacing at which the site-pair mean energy equals the corpus ball pair energy at the production cell `c = q0^2` (derived shape f). If `d*` were constant, cell consistency (R2 of the d audit) would fix d for every A.

## Result (units of lambda_pi; arm P point charges, arm Y Yukawa a = lambda/2)
| A | 3 | 4 | 7 | 12 | 16 | 24 | 32 | 40 | 50 | 60 |
|---|---|---|---|---|---|---|---|---|---|---|
| d* (P) | 1.323 | 1.386 | 1.558 | 1.692 | 1.758 | 1.944 | 1.993 | 2.012 | 2.053 | 2.072 |
| d* (Y) | 0.920 | 1.068 | 1.356 | 1.564 | 1.653 | 1.882 | 1.943 | 1.970 | 2.017 | 2.041 |

* T1 (constant within 5 % for A = 11..59): **fails**, spread 24.9 % (P), 34.2 % (Y).
* T2 (linear in `A^(-1/3)`, R² > 0.99): **fails**, R² 0.895 / 0.905 (intercepts 2.57 / 2.68, not claimed).
* T3 (`d*(3)` = 1.4746): **fails, and the check was mis-specified.** R2's 1.4746 equates a strand-pair fold with the ruled cell c(3), a different quantity from mean Coulomb pair energy. d*(3) here is 1.32 (P) / 0.92 (Y). Preregistered E3 therefore fails as stated; no claim about R2 is made.
* E1 holds: d* rises monotonically with A.

Implementation note: the first run omitted the factor 2 between `E = e·Z(Z-1)/2` pairs and the ball's `Z(Z-1)` convention and gave d* about twice as large; caught by the A = 3 hand check against the site-sum audit (−11 % on point sites at d = 1.5). The tabulated run is the corrected one.

## Reading (scope a)
1. **Cell consistency does not fix d for all A.** The production ball at fixed c = q0² corresponds to a spacing that grows from 1.3 to 2.1 lambda over A = 3..60. That is the heavy drift read from the other side: a fixed-d discrete cluster does not have an A^{1/3} ball's pair energy; the ball over-spreads at large A.
2. **d stays asserted.** Nothing here derives d. The route "d from the ruled cell" needs a cell that depends on A (c(A)), and the corpus has none that is derived; this is the D3/c(A) problem already in `2026-12-04-coulomb-same-lattice-radius`.
3. Not tested: the Stokes edge share and the input-alignment average. The audit file for the edge share named in the request is not on main or in an open PR I can see (only PR 12113, tetra Stokes pairing).
