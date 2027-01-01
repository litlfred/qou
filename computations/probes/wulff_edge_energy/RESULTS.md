# Results: edge and corner energy of the Wulff shape of arm_4's cell count

Script `edge_energy.py 1.8 4.2 9`, witness `edge-energy.json`. 17 clusters with N from 140 to 2,406, about two
centres: a lattice site and the octahedral hole (1, 0, 0). Exact mpmath with production weights; no Coulomb, no shell
term, no AME.

R(N) = E(N) − a_vol∞·N + a_surf^W·N^(2/3), with a_vol∞ = 15.3788 and a_surf^W = 18.3601 (both derived).

| Fit | a_s | a_c (MeV) | c₀ | rms (MeV) |
|---|---|---|---|---|
| F1: R = a_c N^(1/3) + c₀ | 18.360 (fixed) | **+3.34 ± 0.88** | −8.2 | 8.8 |
| F2: a_s free | **17.89 ± 0.38** | −5.4 ± 7.0 | — | 8.6 |

R is positive for every cluster. It runs from +6 to +46 MeV, with a sawtooth: clusters with complete facets sit high
(R/N^(1/3) about 3.0 to 3.5) and clusters with partial facets sit low (0.7 to 1.3).

## Against the predictions
- **P1 fails.** The edge and corner term is a gain, not a cost: a_c = +3.3 MeV, so finite Wulff clusters bind *more*
  than the facet formula says. F2 agrees in direction: its free surface coefficient comes out *below* a_surf^W.
- **P2:** |a_c| = 3.3 is inside [3, 12], but with the wrong sign.
- **P3 holds.** F2's a_s = 17.89 is within 1.0 of 18.36, which checks the facet derivation to about 3 %.
- **P4 fails.** a_c·208^(1/3) = +19.8 MeV of extra binding, against a demand for about 31 MeV of extra surface cost.

## Reading (scope a)
The edges and corners of the Wulff shape do not supply the missing surface cost. On the cell count they lower the
energy, which makes the derived stack's surface softer still. The 4.8 % surface shortfall of
`bulk_coefficients_derived` RESULTS §18 is therefore not a missing edge term of the crystal shape. It stays with the
facet energies themselves, which means with the cell weights and caps.

The sawtooth (rms 8.8 MeV) is the facet-completion effect of a lattice cluster. It is larger than the N^(1/3) term's
uncertainty, but every cluster has R > 0, so the sign does not depend on the fit.

Nothing is wired and no weight is changed. Per the reading rule, no score arm is run.
