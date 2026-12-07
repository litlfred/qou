# Preregistration: what fixes epsilon, the hinge cut-off delta and the force unit (bean qou-fcep; written before the run)

Scope (a): probe only. Sympy exact for geometry; mpmath (set_compute_dps) for numbers; no float64. Empirical numbers (alpha, string tension) enter ONLY the labelled comparison boundary, never a derivation. Nothing wired.

Literature first (from memory, not re-verified): DEC (Hirani 2003, Desbrun-Kanso-Tong 2005): a circumcentric (well-centred) Hodge star is consistent, i.e. it converges to the continuum star with no hidden factor; Bossavit; homogenisation of periodic resistor networks (affine corrector when node forces vanish). Held: PRs 12252 (g = circumcentre separation, Reading), 12255 (q-plate negative), audit docs/audits/2026-12-05-facet-capacitor-model.md Addenda 3-5.

## Predictions (fixed before running)
- E1 (epsilon is a unit, not a datum). The cell network of the tet-oct honeycomb, nodes at circumcentres, bond C=eps*A/g over tet-oct facets, has the affine potential as exact Kirchhoff solution (node forces vanish by symmetry) and effective permittivity eps_eff = eps exactly (ratio 1, sympy). Fails if ratio != 1 or the forces do not cancel. If it holds, the DEC star carries no hidden geometric factor and eps is only the charge-to-potential unit.
- D1 (delta under premise W). Premise W: the wedge is cut where its opening theta*r equals the DEC plate gap g, i.e. delta = g/theta (a Reading). Prediction: delta/(a) is O(1), the wedge log L = ln(theta h/delta) - 1 is O(1) (not 45), for both g_tt and g_to. Hit rule: delta/h against the 12 corpus candidates of Addendum 3 within 1 %; trials counted (2 gaps x 12 = 24); chance about 0.5 hits.
- F1 (force unit). Force needs a unit of charge Q. Premise Q-alpha: Heaviside-Lorentz, Q^2 = 4 pi alpha hbar c, bond a = d = 3/2 lambda_pi (bond-length thread). Prediction: fixed-charge facet force F = Q^2/(2 eps A) is about 4.6 MeV/fm, i.e. about 200 times below a 0.9 GeV/fm string tension (empirical comparison, outside any proof). Fails (prediction refuted) if within a factor 3. A miss is a result: the unit charge cannot be the electron charge.
- F2. Required Q^2/(eps) for F equal to the string tension, as a multiple of 4 pi alpha hbar c. Reported, not interpreted.
Pass = E1 symbolic; D1/F1/F2 numbers with trial counts.
