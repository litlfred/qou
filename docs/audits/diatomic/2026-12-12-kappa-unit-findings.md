# Findings: Coulomb and Kron readings of the force-constant unit (issue #13793)

Preregistration committed first (`2026-12-12-kappa-unit-mechanisms-preregistration.md`). Probe `computations/probes/diatomic_kappa_unit_probe.py`, output `2026-12-12-kappa-unit-output.json`. Scope (a); nothing wired; no ACCURACY row.

Error of prediction against measured kappa (E_h/a0^2), pass line 30 percent:
| molecule | measured | C1 Coulomb 2n/rho^3 | K1 Kron n(1-1/q0) | K2 n(1-1/q0)^2 |
|---|---|---|---|---|
| H2 | 0.369 | +96.8 % | -73.2 % | -97.3 % |
| HD | 0.370 | +96.7 % | -73.2 % | -97.3 % |
| D2 | 0.370 | +96.5 % | -73.2 % | -97.3 % |
| N2 | 1.474 | -54.4 % | -79.8 % | -98.0 % |
| CO | 1.222 | -49.3 % | -75.7 % | -97.6 % |
| HCl | 0.332 | -56.8 % | -70.1 % | -97.0 % |

- P1 held: Coulomb curvature fails in all six (needed at least four). It is 2 times too stiff for H2 and 2 times too soft for N2, CO, HCl.
- P2 held: Kron fails in all six, K1 by 70 to 80 percent, K2 by 97 percent.
- P3: spread across the six is 4.44 measured, 5.08 for C1, 3.0 for K1 (n alone). C1 has about the right spread but in the wrong places (it falls with rho, measured kappa does not).
- P4 FAILED: I predicted the n factor would make N2 worse. It makes it better (-54 percent with n, -85 percent without), because the n = 3 factor is what C1 lacks. Prediction wrong; recorded.

Meaning: neither corpus-derived reading gives the unit. Coulomb with measured r_e is the closer one by a factor 2 either side, and its failure pattern (H2 high, heavier low) says the pair-charge reading ignores screening and the electron count; Kron has no length or charge in it, so no dimensional route to E_h/a0^2 exists, which is the unit free choice made visible. Open: the n = 2 held-out molecules (O2, F2, NO, Cl2) are not available from the owner now.

## Addendum: post-hoc diagnostic (NOT preregistered, not a test)
Written after seeing the scores. Define the effective charge product zeta = kappa rho^3 / (2 n), which is 1 for the bare Coulomb reading C1. Measured: H2, HD, D2 0.508; N2 2.19; CO 1.97; HCl 2.32. So the heavier molecules sit near 2 to 2.3 and the hydrogen molecules near 0.5, a factor of about 4.3 apart. No corpus quantity is claimed to give 0.5 or 2.2; any rule built from these numbers would be a fit. A real test would need a screening or valence-count rule fixed in advance and scored on held-out molecules (O2, F2, NO, Cl2, still not supplied).
