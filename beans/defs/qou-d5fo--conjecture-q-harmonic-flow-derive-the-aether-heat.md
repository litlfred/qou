---
# qou-d5fo
$schema: bean/1.0.0
title: 'Conjecture q-harmonic-flow: derive the aether heat flow ∂ₜq = −Δ_q q from an action, or reclassify it as a definition'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - tracking
created_at: 2026-12-07T23:56:49Z
updated_at: 2026-12-27T16:01:20Z
parent: qou-qx5g
---

Tracks conj:q-harmonic-flow (folio/quantum-observable-universe/quantum-observable-universes/q-harmonic-flow.ts). The 2026-11-28 conjecture audit classes it as a postulate with a vacuous Lean class. Done when: the flow is derived (Lean, ring-first) or the block is reclassified with the owner's consent.



## 2026-12-27 09:30Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 09:42Z settled in the negative
With q in the coefficients read at the field itself, ∂ₜq = −Δ_q q is not the gradient flow of any action, for any pointwise metric on field values: one base bond and one fibre bond at a common point force (q−1)² to be constant. This holds for the form as written and for the divergence form, on finitely many points, with the drift term absent on those two bonds. No continuum limit was taken.
What survives: with q held fixed in the coefficients it is a gradient flow exactly when the operator is symmetric, but then it is def:q-heat-equation. The base part q⁻²Δ alone is a gradient flow for the metric q² dq². Transport metrics are not excluded, but by hand they work for every convex energy, so they select nothing.
Lean: QOU/Core/QHarmonicFlowAction. Note: docs/audits/2026-12-27-q-harmonic-flow-action.md. Commit 7218843871 (batch 2); bundle /mnt/project-files/q-harmonic-flow-2026-12-27/batch2.bundle. Retirement goes on the text-fix owner card; keep this bean open.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
