---
# qou-f20r
$schema: bean/1.0.0
title: 'Lean: square the cat_eigenspace_decomposition proposition and prove it under the orthogonality hypothesis'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:51Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

lem:topological-mass-cat-eigenspace now states m(ρ)^2 = ‖tr τ̂α‖^2 + ‖tr(α−τ̂α)‖^2 under Re(tr τ̂α · conj tr(α−τ̂α)) = 0, plus the unconditional Frobenius-norm identity. lean/QOU/MassTheory/cat_eigenspace_decomposition.lean defines the linear sum m = ‖·‖ + ‖·‖. Change the def to the squared form and add a theorem proving it from m = |tr α|, additivity of tr, and the orthogonality hypothesis (over ℝ scalars: a·b = 0); keep the free-data refutation. Not done here: no Lean toolchain in the container.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `TopologicalMass.cat_eigenspace_decomposition` (the lean.ref) proves ‖α‖² = ‖τ̂α‖² + ‖α-τ̂α‖²; `cat_eigenspace_mass_sq` proves m² = ‖tr τ̂α‖² + ‖tr(α-τ̂α)‖² from m = ‖tr α‖ and the Re = 0 hypothesis; `trace_orthogonality_needed` keeps the counterexample.

Read on main at 11ee557d6c; not recompiled here.
