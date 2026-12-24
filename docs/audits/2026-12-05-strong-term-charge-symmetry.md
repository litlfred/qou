# The production strong binding term is not charge symmetric

**Date:** 2026-12-05 · **Beans:** `qou-1pig` (pair layer), `qou-jn4w`/`qou-brng` context · **Issue:** see PR
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/charge_symmetry_strong/PREREGISTRATION.md) (written before the run).
**Probe/witness:** [`charge_symmetry_probe.py`](../../computations/probes/charge_symmetry_strong/charge_symmetry_probe.py), `charge-symmetry-strong.witness.json`. mpmath 50 dps, proton pin. Nothing wired.

## Literature
Charge symmetry of the nucleon-nucleon force holds to a few percent; mirror binding differences are dominated by Coulomb with Nolen–Schiffer-size corrections (Nolen & Schiffer 1969; Auerbach, Phys. Rep. 98 (1983) 273). So the strong part of a model binding should be equal for (Z,N) and (N,Z) to that level.

## Result (scope a, diagnostic of the evaluator)
S = E+F+T+H of `TetrahedralSimplicialEvaluator` for odd A = 3..25 (mirror pair (Z_low, Z_high)):

| A | S(Z_low) | S(Z_high) | rel. diff |
|---|---|---|---|
| 3 | 9.1324 | 9.1324 | 0 |
| 5 | 29.447 | 24.270 | 19 % |
| 7 | 45.440 | 36.481 | 21 % |
| 9 | 59.162 | 51.609 | 14 % |
| 11 | 70.866 | 75.268 | 6 % |
| 13 | 91.089 | 91.089 | 0 |
| 21 | 161.63 | 145.54 | 10.5 % |

(All 12 pairs in the witness.) **P1 fails: 9 of 12 pairs differ by more than 2 %**, up to 16 MeV. At A = 3 the strong part is exactly charge symmetric and the whole mirror split is Coulomb (0.067 MeV on the lattice column), so the A = 3 pair-layer ramp of `qou-1pig` is not what production does; the asymmetry that matters appears from A = 5.
**P2 holds:** replacing S by the mirror average S̄ lowers the mean |relative error| over these 24 nuclei from 6.87 % to 5.86 % (Coulomb column and AME unchanged).

## Reading
The asymmetry comes from the fixed proton/neutron site assignment (`p_pref`, `n_pref`, the proton sublattice), listed as an unflagged choice in `2026-12-04-binding-error-anatomy.md`. Charge symmetry is a structural requirement, not a fit, so a placement rule that is invariant under p↔n relabelling is derivable in principle; deriving it is open. Caveat: errors use the lattice Coulomb column of the binding-error-anatomy probe, not the corpus Coulomb now in production, so the 1 point improvement is indicative only.
