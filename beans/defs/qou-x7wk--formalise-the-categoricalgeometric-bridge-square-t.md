---
# qou-x7wk
$schema: bean/1.0.0
title: 'Formalise the categorical–geometric bridge square tau(pi_V ∘ d) = Theta ∧ iota_xi d (prop:categorical-archimedean-bridge)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - apply-2026-12-11
created_at: 2026-12-11T20:22:53Z
updated_at: 2026-12-15T13:20:00Z
parent: qou-rtxm
---

prop:categorical-archimedean-bridge (folio/quantum-observable-universe/models-of-qous). Owner card 2026-12-11 "Apply all": Lean work item, the result is not encoded. The Lean QOU.categorical_archimedean_bridge returns the structure field bridge, which equates tau(proj_V ≫ d) with an unconstrained morphism contactOp: it assumes the square (and composes in the reverse order).

## Done when
A realisation tau that carries Theta_A to Theta and the Reeb derivation to the Reeb field and commutes with wedge, contraction and d (the statement's hypotheses) as explicit hypotheses, and a Lean proof that tau ∘ pi_V = (Theta ∧ iota_xi) ∘ tau and that the square commutes, with the horizontal-form corollary tau(d_q) = q^{-1} d + (1 - q^{-1}) Theta ∧ L_xi; no field that restates the square.

## 2026-12-15 — completed on evidence (thread "Build manifold forms and contact Lean layer")
Done on main 6d0a15878: the block's lean.ref is `QOU.categorical_archimedean_bridge_square` (folio/quantum-observable-universe/models-of-qous/categorical-archimedean-bridge.lean:92), which takes τ linear and intertwining d, ι_ξ and Θ ∧ · as explicit hypotheses plus Cartan's formula, and proves τ ∘ π_V = (Θ ∧ ι_ξ) ∘ τ, the commuting square, the Cartan rewriting, and on horizontal images the arrow Θ ∧ L_ξ and τ(a·d + b·π_V d) = a·d + b·Θ ∧ L_ξ with a = q⁻¹, b = 1 − q⁻¹ as ring elements. No field restates the square in the linked declaration. `scripts/lean-verify.sh` on the file: exit 0, sorry-free. The older structure `CategoricalArchimedeanBridge` (field `bridge`) stays in the file unlinked; retiring it to fsh-guts needs the owner's consent and is not part of this bean. The pointwise contact projection π_V = Θ ∧ ι (idempotent, Cartan) is now PR #14649 (QOU.ContactProjection), which a later instance of the square's hypotheses can use.
