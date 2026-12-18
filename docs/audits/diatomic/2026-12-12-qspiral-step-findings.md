# q-spiral step offset: findings (issue 13793, PR 13794)

Preregistration: 2026-12-12-qspiral-step-offset-preregistration.md (commit f640f9713, before scoring). Probe: computations/probes/diatomic_qspiral_step_probe.py. Output: 2026-12-12-qspiral-step-output.json. Scope (a), Conditional only, nothing wired, no ACCURACY row.

## Result
r_e / a0 = (|Q|/alpha) * (1 + c (p̄ - 1)), |Q| = (q-1)^2/q, alpha only as the unit conversion, p̄ = mean period.
| map | pass (15%) of 10 |
|---|---|
| geometric s = q / r / q^2 / r^2 | 1 / 4 / 3 / 1 |
| arithmetic c = q-1 / 1/r / 1/q / 1 / q | 1 / **10** / 3 / 2 / 1 |
| cumulative (q^p̄-1)/(q-1) | 1 |

c = 1/r (r^2 = q+1+1/q, the facet's q-triangle number) lands all 10: H2 +6.6, HCl -2.3, N2 +13.5, CO +10.4, O2 +3.2, NO +8.2, F2 -11.8, Cl2 -14.4, Br2 -5.5, I2 -2.0 %.

## Honest reading
- Window check: the set of c passing 10/10 is only 0.570 to 0.597 (width 0.027); 1/r = 0.5763 sits inside, best max error 13.96% at c = 0.583. Cl2 (-14.4) and N2 (+13.5) are within 1.5 points of the 15% cut. The pass is real but narrow.
- Contamination: the molecules and the needed per-shell ratios were seen before the c list was fixed (prereg says so). All 10 molecules are in-sample; Br2 and I2 are no longer held-out. The c list came from QOU numbers, but a 5-candidate list against a 0.027 window is about a 10% chance event in the crude sense, so this is a lead, not evidence.
- My predictions P2 and P3 were wrong: I expected 1/q to bracket best and no map above 6 of 10; the facet number 1/r did best. P1 (no geometric s passes Br2 and I2) held (geo_r fails them by +81, +169%); P4 (H2 about +6.6%) held.
- Not derived: why one shell step is an offset 1/r times the unit (|Q|/alpha), why shell depth is the mean period, and the unit |Q|/alpha itself (needs alpha). Bond order n is not used; N2/CO (+13.5, +10.4) vs O2 (+3.2) show a residual n-dependence.
- Kappa: not tested here; the Coulomb curvature on any mapped rho failed earlier (66 to 89%).

## Next (needs the owner)
A real test needs molecules not yet seen. NIST pages for HBr, HI, ICl, Li2, Na2, K2 would give held-out r_e (prediction fixed now: Li2 p̄=2, Na2/K2 p̄=3,4, HBr p̄=2.5, HI p̄=3).
