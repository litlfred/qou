# Findings: held-out test of the bond-order rule (issue #13793)

Preregistration committed first (`2026-12-12-n2-heldout-preregistration.md`; it discloses that I had a rough estimate of the ratios before writing it). Probe `computations/probes/diatomic_heldout_probe.py`, output `2026-12-12-heldout-output.json`. Scope (a); nothing wired.

| molecule | n | kappa/kappa(H2) measured | rule | error of rule vs measured | pass 15 % | zeta |
|---|---|---|---|---|---|---|
| O2 | 2 | 2.046 | 2 | -2.2 % | yes | 2.25 |
| F2 | 1 | 0.818 | 1 | +22.3 % | no | 2.87 |
| Cl2 | 1 | 0.561 | 1 | +78.2 % | no | 5.50 |
| NO | 2.5 (diagnostic) | 2.774 | 2.5 | -9.9 % | yes | 2.11 |

- H1 held: O2, the clean n = 2 held-out case, matches to 2.2 percent.
- H2 FAILED: I predicted F2 within 15 percent (my estimate was 0.8, borderline); it misses by 22 percent.
- H3 held: Cl2 fails badly (ratio 0.56); the single-bond unit is not constant along the halogens.
- H4 held (NO at n = 2.5, -9.9 percent, diagnostic; the non-integer n is itself a free choice).
- H5: tally over all measured molecules at 15 percent: passes HD, D2, HCl, CO, O2 (and NO diagnostic); fails N2, F2, Cl2. My written H5 listed the wrong set (it left out CO and HCl as passes and F2 as a fail).
- H6 partly held: zeta is 2.25 for O2 (inside the 2.0 to 2.3 band of N2, CO, HCl), but 2.87 for F2 and 5.50 for Cl2, so no single value exists across molecules.

Meaning: the integer rule works for the second-row triple and double bonds (O2, CO, NO, N2 within 25 percent) and breaks for single bonds between heavier atoms (F2, Cl2), where kappa falls instead of staying near the H2 unit. That is the known weak-bond anomaly of F2 and the long Cl-Cl bond; the unit kappa_1 depends on the atoms, as the earlier finding that the hydrogen unit is arbitrary. The rule orders bond strength by n within second-row molecules only. No corpus mechanism for kappa_1 results.
