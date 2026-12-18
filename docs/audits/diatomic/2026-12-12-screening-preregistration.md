# Preregistration: electron-count and screening readings of the effective charge product (issue #13793)

Committed before `computations/probes/diatomic_screening_probe.py` runs. Scope (a), Conditional readings, nothing wired, no Lean class.

## Contamination disclosure (read first)
The target zeta = kappa rho^3 / (2 n) was computed and seen BEFORE these candidates were written: H2/HD/D2 0.508, N2 2.19, CO 1.97, HCl 2.32 (kappa-unit findings, addendum). Candidate S2 and S3 (reduced charge Z1 Z2 / (Z1 + Z2)) were chosen with that in view, because it gives exactly 0.5 for hydrogen. So a pass on H2 is NOT evidence. Only N2, CO, HCl could count, and even these are weakened because I knew the target. The only clean test is held-out molecules (O2, F2, NO, Cl2, not supplied). Any pass here is reported as descriptive, never as support. Slater screening is an empirical rule set (itself a fit to atomic data), so S1 and S2 import an empirical input; the corpus does not derive screening.

## Candidates (zeta per bond; no free parameters once Z is fixed)
- S1: zeta = Z*_A Z*_B with Slater valence Z*: H 1.00, C 3.25, N 3.90, O 4.55, Cl 6.10 (hand-computed from Slater's rules).
- S2: zeta = Z*_A Z*_B / (Z*_A + Z*_B).
- S3: zeta = V_A V_B / (V_A + V_B) with bare valence-electron counts V: H 1, C 4, N 5, O 6, Cl 7.
Pass line 15 percent against measured zeta.

## Predictions (stated before scoring)
- Q1: S1 fails for every molecule (H2 predicted 1.0 against 0.508; HCl 6.1 against 2.3).
- Q2: S2 within 15 percent for H2, N2, CO; fails for HCl (about 0.86 against 2.32).
- Q3: S3 within 25 percent for N2 and CO; fails HCl (0.875) and is exactly 0.5 for H2.
- Q4: no candidate gets all four of H2, N2, CO, HCl within 15 percent.
Open ask unchanged: O2, F2, NO, Cl2 pages for a clean held-out test.
