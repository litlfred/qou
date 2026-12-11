---
name: q-deformation-audit
description: 2026-12-05 audit of q vs classical binding coefficients; PR 12147, issue 12142
---
- PR 12147 (stacked on 12115), probe computations/probes/q_deformation_audit/. Scope (a), nothing wired.
- [Z]_q[Z-1]_q Coulomb count fails (x2.3, x24); q-numbers are rep dimensions, not counts.
- Absent pairing = like-pair odd-even; Conditional P=1.2785 MeV gives 42/56/75% of AME staggering, A-independent.
- q-Casimir [T][T+1] fits fixed-Z curvature at A17-56, overshoots heavy x2.6/x22.
- Edge share z_D(q0)=0.6127 vs 1/2: median error 10.8 -> 3.2% (A<=60), my prediction was wrong; owner call, not evidence.
- Flag: a_kin 8.025 in PR 11877 text vs 11.677 in committed ladder witness.
