---
# qou-veym
$schema: bean/1.0.0
title: Derive the Einstein and general Yang-Mills equations of the categorical action (conj:variational-einstein-yang-mills)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - quantum-observable-universes
created_at: 2026-12-11T01:30:57Z
updated_at: 2026-12-27T16:01:25Z
parent: qou-0uga
---

Owner standing rule 2026-12-11 (verbatim: "Yes, standing rule (Recommended)"): partly broken → narrow + conjecture the rest.

conj:variational-einstein-yang-mills (folio/quantum-observable-universe/quantum-observable-universes/variational-einstein-yang-mills.ts): item 1, varying ∫_A gives R_∫ − ½ tr(R_∫) id = T_q (was a hypothesis inside prop:variational-equations; the −½ is derived only via the Palatini route, prop:palatini-trace-reversal, docs/audits/2026-12-01-einstein-half-two-routes.md); item 2, varying ∇ in the action extended by the F∧_q⋆_qF term gives d_∇⋆_qF = ⋆_qJ_ψ given the Stokes property (∧_q undefined; q≠1 correction open). The abelian finite case and the transport equation stay proved in prop:variational-equations.

## Done when

T_q is defined as a variation of the gauge and matter terms and item 1 derived; ∧_q defined and item 2 derived (Lean, non-vacuous); or either refuted. Owner: derive, not fit.



## 2026-12-27 08:43Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 09:04Z both items refuted as stated; corrected forms proved in Lean over commutative rings
1. Einstein: besides gravity, only the matter term depends on ∫_A, and linearly, so T_q is the element S(ψ)·Dψ, which the transport equation makes zero. For an invariant form R_∫ = κ(id − P), so for rank ≥ 2 the equation holds on shell only if κ = 0, and then for every trace coefficient. Varying the frame of the Palatini form does give −½, with T a variation too; it still needs N28, and T has no formula yet.
2. Yang–Mills: ∧_q is Woronowicz's quotient for a Hecke braiding. The equation gets the correction s·⋆F·(θA − A), where θ is the twist from moving A round the integral. In the q-plane, the assumed Stokes property for all connections forces q = 1, and a constant potential solves the usual equation without being stationary. By hand: the added term needs a factor −½, and tr(D²) adds to the current.
Assumed, not shown: that Ω¹(A) carries a Hecke braiding, and that the pairing is symmetric. Wording (section 3 of docs/audits/2026-12-27-einstein-yang-mills-variation.md) goes on the text-fix owner card. Files: QOU/Gravity/FrobeniusFormVariation, QOU/Core/TwistedYangMills, QOU/Core/QuantumPlaneYangMills. Local commit cb748bd6d3; bundle /mnt/project-files/einstein-yang-mills-2026-12-27/batch2.bundle. Checked against main 636d864766, not rebased onto ca1b1d8a31.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
