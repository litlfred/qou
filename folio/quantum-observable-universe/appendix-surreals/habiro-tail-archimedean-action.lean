/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.QCalculus.HabiroTailAction.HabiroActionEqPiSqDivFive

/-!
# Content-Block Formalisation: `prop:habiro-tail-archimedean-action`

Bundles the block's two items: bar-evenness of every summand
`∏_{j=1}^n (1 - q^j)(1 - q^{-j})` of the `4₁` Habiro tail over any commutative ring with
`q` a unit (no hypotheses), and, conditional on the cited dilogarithm functional equations
and the `log(2 sinh)` integral representation (the class `LogSinhIntegral`, which extends
`ClassicalDilog`), the golden-ratio value `Li₂(φ⁻²) = π²/15 − ln²φ` and `A₀ = π²/5`.
`0 sorry`, no `axiom`.
-/

set_option autoImplicit false

universe u

namespace QOU.QBeta.HabiroTailAction

open Real

/-- **`prop:habiro-tail-archimedean-action`, items 1–2.** -/
theorem habiro_tail_archimedean_action [d : LogSinhIntegral] :
    (∀ {R : Type u} [CommRing R] (q : Rˣ) (n : ℕ),
      ∏ j ∈ Finset.range n, habiroFactor q (j + 1) =
        ∏ j ∈ Finset.range n, habiroFactor q⁻¹ (j + 1)) ∧
    d.Li2 ((phi⁻¹) ^ 2) = π ^ 2 / 15 - (Real.log phi) ^ 2 ∧
    habiroAction = π ^ 2 / 5 :=
  ⟨fun q _ => Finset.prod_congr rfl fun j _ => habiroFactor_bar_even q (j + 1),
    li2_inv_phi_sq, habiroAction_eq_pi_sq_div_five⟩

end QOU.QBeta.HabiroTailAction
