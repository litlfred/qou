---
# qou-l8te
$schema: bean/1.0.0
title: 'Yang–Mills variational equation: Lean is a placeholder; abelian limit d⋆F = J (Ampère–Maxwell) not derived'
status: in-progress
type: task
priority: normal
created_at: 2026-11-29T17:29:32Z
updated_at: 2026-11-29T18:14:13Z
parent: qou-ddmn
---

prop:variational-equations item (2) states ∇⋆_qF + q[F,⋆_qF] = J_ψ. Its proof is 'a standard computation', and variational-equations.lean only records the equation as a field of a structure (GaugeEquation.equation), so nothing is proved. Two points to raise with the owner before any content change: (a) the text says q·[F,⋆F] vanishes at q = 1; it vanishes when the gauge algebra is abelian (U(1)), not because q = 1. (b) The abelian case on a finite complex is exactly provable: the action ½‖d₁A‖² − ⟨A, J⟩ has Euler–Lagrange equation d₁ᵀd₁A = J, i.e. Ampère, and is solvable iff d₀ᵀJ = 0 (Kirchhoff). See QOU.Electromagnetism.DiscreteAmpere.
## Done when
Owner decides on (a), and a Lean theorem derives the abelian Euler–Lagrange equation on a finite cochain complex.

## 2026-11-29 progress
Part (b) proved for the abelian case on a finite cochain complex in PR #10398: QOU.Electromagnetism.DiscreteAmpere.ampere_euler_lagrange (d₁ᵀd₁A = J is the Euler–Lagrange equation of ‖d₁A‖² − 2⟨A,J⟩), ampere_kirchhoff, gaugeAction_gauge_invariant. Part (a) still needs the owner.

## 2026-11-29 correction and new finding
(a) is withdrawn: at q = 1 the graded commutator [F, ⋆F] = F∧⋆F − ⋆F∧F vanishes for any matrix-valued 2-form, because α∧⋆β = β∧⋆α, so the sentence 'it vanishes when q = 1' is correct.
New point for the owner: with ⋆_q : Ω^k → Ω^{n−k} (def:q-hodge-star), ∇⋆_qF has degree n−1 while q[F,⋆_qF] has degree n, and J_ψ is defined as an endomorphism of A, not a form. Item (2) of prop:variational-equations is therefore not type-consistent as written. Not edited; needs an owner ruling on the intended grading.

## 2026-12-22 claimed by the Bohr thread (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), self-serve
