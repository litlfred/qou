---
name: charge-symmetric-placement
description: 2026-12-05 PR 12049 merged: symmetric strong term cuts mirror displacement error 17.1 to 5.0 MeV on corpus Coulomb
---
- Issue 12048, PR 12049 (merged 18:19Z), follows PR 12045 (qou-1pig). Probe computations/probes/charge_symmetry_rules, audit docs/audits/2026-12-05-charge-symmetric-placement-and-coulomb-masking.md.
- Rules: R1 minority-first S(min,max), R2 mirror average. Both exact charge symmetric; choice NOT derived, owner call (do not pick by weighted error: corpus column R0 20.9 / R1 18.8 / R2 23.9 %).
- TRAP: first version used the evaluator lattice column coul_cas (about 10x too weak) and wrongly concluded "asymmetry masks weak Coulomb". Production uses corpus coulomb_energy_mev since 2026-12-04; with it symmetric S fits displacement better (92 pairs, 5.0 vs 17.1 MeV). Always say which Coulomb column.
- Env: probe needs pip install mpmath numpy scipy python-flint; precision-gates.sh --changed timed out here (not run to completion).
- Not wired; adoption needs owner go + Conditional row + Lean class. Remaining drift ratio ~0.75 at A~50 is radius A-dependence (usft/922d).
