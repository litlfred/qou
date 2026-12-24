# Findings: Tait network with Reeb-pressure edge weights, strand-weighted average (issue #13867)

Preregistration committed first (same directory). Probe `computations/probes/diatomic_tait_pressure_weight_probe.py`, output `2026-12-12-tait-pressure-weight-output.json`. Scope (a), nothing wired.

Bond-average conductance G(A) at A = 8, 12, 17, 24, 40, 56; the statistic is max/min of G*A over that range (flat would be near 1; the pairing demand is G ~ 1/A).

| arm | mode U | mode S |
|---|---|---|
| E0 (control, PR 13817) | 6.64 | 6.24 |
| E1 interface x P | 6.24 | 6.24 |
| E2 intra x P | 7.95 | 6.24 |
| E3 k=1 (weak-vertex 1/(1+tanh ln q)) | 6.61 | 6.24 |
| E3 k=2 | 6.58 | 6.24 |

- P1 held: E0 reproduces the recorded S bond averages of PR 13817 (7.428473, 7.090847, 6.562457, 6.782579, 6.666649, 6.618169).
- P2 held: no arm brings G*A near flat; every ratio is 6.2 to 8.0 against the 2.0 threshold. G saturates in A (about 1.3 to 1.9 in U, 6.6 to 7.4 in S) in every arm, so G*A grows like A.
- P3 held: E1 and E2 move G by order-one factors set by P and the interface/intra split (E1 U: 1.30 against 1.79; E2 U: 0.51 against 1.79), not by a common factor; S mode barely moves in E1 and E3 (6.6 to 6.8).

Meaning. Weighting Tait edges by the Reeb pressure, by the weak-vertex normalisation, or by an interface/intra strand split changes the saturation level of G and not its A-dependence. The terminals are local to one bond, so no per-letter multiplier creates the global 1/A. Negative for the pairing shape. Untested: the jet/GS filtration weights, the relabelling and cable averages of the audit.
