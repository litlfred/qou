---
name: he4-binding-deficit
description: 2026-12-06 4He deficit decomposition, singlet residual, joint alpha score; PRs 12335, 12357 merged
---
- PR 12335 (issue 12334) and PR 12357 (issue 12356) merged; probe computations/probes/he4_deficit/, audits docs/audits/2026-12-06-he4-*. Scope (a), nothing wired.
- 4He production 20.167 vs AME 28.296 (-28.7%). 1/2 edge share hides 6.352 MeV (78%); share 1 gives -6.28%. Caps all 1 at A=4 (inert); Coulomb recovers 8.6%; cell weight would need x1.560 (no corpus match).
- Singlet uniform pair weight (all six K4 edges at b_pair, a Reading, b_pair as class average not derived) adds 0.9655 MeV -> 27.485 (-2.87%); 0.811 MeV (0.356 b_pair) left, no corpus unit matches.
- 8Be..20Ne complexes hold only 1,1,2,3 disjoint tetrahedra (not 2,3,4,5): quartet repair not additive, D bar fails at 12C/16O/20Ne. Next lever: placement, not energy. Table-wide score of share 1 on tet edges not run.
- Trap: findroot trips nonexact audit; use closed-form chord solve. Audit must be run on branch merged with main.
