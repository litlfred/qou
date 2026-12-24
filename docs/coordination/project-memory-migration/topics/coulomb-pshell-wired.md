---
name: coulomb-pshell-wired
description: 2026-12-03 PR #11007 (issue #11005): derived p-shell Coulomb f(Z) wired for 5<=A<=16, plus cell-radius c routes audit; owner wants c q-native (no metric)
metadata:
  type: project
  modified: 2026-12-03T15:22:01.819Z
---
- shape_factor(A,"derived",Z): s-shell 0.520011 for A<=4 or Z<=2; p-shell f(Z) Z=3..8 for 5<=A<=16; ball otherwise. "s_shell_then_ball" = old. em_energy_mev passes Z; 69 mass-table rows (A=5..16, EM cols) moved.
- 14C dE_C 3.043 -> 3.325, Q -0.698 -> -0.981 MeV at c=1.
- Cell radius c routes (docs/audits/2026-12-03-coulomb-cell-radius-routes.md): R1 lattice step=lambda_pi c=1.780; R3 Casimir-gap 1.228; R4 c^3=3 1.442 (only route making 3H and 14C both beta-unstable); none forced. c needed (comparison) 1.07-1.52; 3H wants q0^2.07.
- Owner 2026-12-03: "length varies with q", keep metric inputs out -> c = q0^k, and A-law q-native R_A = lambda_pi q0^{k(A)}; need a principle for k, not data.
- Pressure/graph-Laplacian radius owned by Coulomb-error thread (PR #10975 E7-E9).
- coulomb_mirror_killswitch_probe broken on main (mpf format), pre-existing.

- 2026-12-03 15:45Z: owner asked to wire c = q0^2 (two meridian steps in the exceptional divisor). Done on #11007 head a86efb63e: Lean class CellFibreSteps (QOU/Nuclear/CoulombCellFibreSteps.lean, sorry-free; step count 2 is the conjecture), Conditional ACCURACY row mirror_coulomb_cell_q0sq (ratio 1.150, 3H +0.76%, 39K -24%). Handed to merge thread for merge + site/PDF republish. Open: A^{1/3} law.
- 15:55Z growth law (owner: quantum pressure angle): Lean PressureRadiusGrowth.lean on #11007 (c2db89e72): lam0 antitone, R_Q^2 >= sites/boundary (exact A<=4, x1.23 at A=39, exponent 0.19). Absolute q0^2*lpi*R_Q misses x4.6 (Coulomb thread E10); anchored at 3H median 10.4% but p-shell pairs +10..22%. Open: lowest-mode->rms anchor; shape and radius from one amplitude.

**How to apply:** don't pick k from data; next step is a principle for the lattice index. See [[nuclear-qbeta-binding-pieces]].
