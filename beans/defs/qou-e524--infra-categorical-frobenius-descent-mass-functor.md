---
# qou-e524
$schema: bean/1.0.0
title: 'Infra: categorical Frobenius descent (mass functor)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:39:43Z
updated_at: 2026-12-22T16:13:40Z
parent: qou-rtxm
---

Blocks: cat_descended_is_base_mass (2), cat_eigenspace_decomposition (1), mass_categorical_descent (1), confinement_categorical (1 — needs Hochschild vanishing). Need Frobenius trace intertwining formalized.

## 2026-11-16 — Categorical Frobenius Descent (`QOU.Foundations.ConventionDFrobeniusMarkovTower`, PR #8166)
- Formalized `frobeniusTotalTrace`, `frobeniusMassWeightedTrace`, `frobenius_trace_intertwining_descent`, and `cat_eigenspace_projector_orthogonality` in `folio/quantum-observable-universe/lean/QOU/Foundations/ConventionDFrobeniusMarkovTower.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `246ab0f17af473b433e680ddc0223712e5c0d13c` | PR: `https://github.com/litlfred/qou/pull/8166`
- Kept at `status: in-progress` per merge-manager protocol.

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: APPLIES.** Convention D premise matches current rulings; the "mass functor" wording should read categorical energy 𝔈 per the 2026-11-22 ruling.

Only evidence is open PR #8166 (module not on main).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## Closed 2026-12-22 with evidence (origin/main 8e2a805994a)
PR #8166 closed unmerged, but every declaration this bean said it blocks is now sorry-free on main without it. The trace intertwining is proved by cyclicity: cat_descended_is_base_mass.lean 'theorem cat_descended_trace_eq ... trace R An1 (descentProjection l r α) = trace R An (descend l r α)' (trace_comp_comm'). mass_categorical_descent.lean: 'The file is sorry-free' (descent_decomposition). confinement_categorical.lean: 'All three are proved here, sorry-free, from the Wedderburn isomorphism'. cat_eigenspace_decomposition.lean: no sorry (grep). What stays open is a hypothesis, not infrastructure: (D) and the mass reading, bean qou-y6b1.
