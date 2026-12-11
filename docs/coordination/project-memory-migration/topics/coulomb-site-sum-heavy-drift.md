---
name: coulomb-site-sum-heavy-drift
description: 2026-12-05 heavy mirror Coulomb drift fixed by FCC site-pair sum (PR 11819); d still underived
---
- Thread "Derive bond length d and heavy Coulomb drift", branch claude/project-thread-lu7cse, issue 11818, PR 11819. Probe computations/probes/coulomb_lattice_strand_sum/ (prereg pushed before code), audit docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md, Lean QOU/Nuclear/CoulombSiteSum.lean (CommRing, sorry-free, class SitePackedCharge no instance).
- Result: site-pair sum on FCC ball (no self-term, Z(Z-1)), d=(3/2)lambda_pi, Yukawa smear a=lambda_pi/2: heavy pairs -21..-24% -> -2..-10%, median 12.4% -> 4.6%. 3H outlier -22%. Prereg S2/S3/S5 hold, S1 (11B) and S4 fail. Same d = alpha touching radius.
- d=(3/2)lambda_pi still only asserted (qou-mbfv). Next: zero-point site spread for A=3.
- Gate fix: scorecard row mirror_coulomb -> Conditional on CellFibreSteps (overlaps PR 11746).
- ACCURACY --write on main 2026-12-05 jumps binding columns (8.59->22.40, 3.94->29.57), not committed; flagged to coordinator.
- Card posted: wire as Conditional (rec) / probe only (default) / derive d first.
- Related: [[coulomb-error-cartan-graph-circuit]], [[coulomb-cell-unsigned-holonomy]]
