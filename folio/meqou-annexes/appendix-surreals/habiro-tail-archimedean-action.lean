/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.QCalculus.HabiroTailAction.IntegralLogTwoSinh
import QOU.Transcendental.QCalculus.HabiroTailAction.LiTwoInvPhiSq

/-!
# Content-Block Formalisation: `prop:habiro-tail-archimedean-action`

Bundles the block's items: bar-evenness of every summand
`∏_{j=1}^n (1 - q^j)(1 - q^{-j})` of the `4₁` Habiro tail over any commutative ring with
`q` a unit (no hypotheses); the factor identity `(1 - e^{jt})(1 - e^{-jt}) = -4 sinh²(jt/2)`
at real `q = e^t`; the golden-ratio value `Li₂(φ⁻²) = π²/15 − ln²φ` of the power series
`LiTwo`; and `A₀ = π²/5`, where `A₀ = habiroAction` is `-4` times Mathlib's interval
integral. Nothing is assumed: the functional equations and the integral formula are the
instances `classicalDilog` and `logSinhIntegral`.
`0 sorry`, no `axiom`.
-/

set_option autoImplicit false

universe u

namespace QOU.QBeta.HabiroTailAction

open Real

/-- At real `q = e^t` the Habiro tail factor is `-4 sinh²(jt/2)`, so it is never positive
    and the summands of the tail alternate in sign. -/
theorem habiroFactor_exp (t : ℝ) (j : ℕ) :
    habiroFactor (Units.mk0 (Real.exp t) (Real.exp_pos t).ne') j =
      -4 * Real.sinh (j * t / 2) ^ 2 := by
  unfold habiroFactor
  have h1 : ((Units.mk0 (Real.exp t) (Real.exp_pos t).ne' : ℝˣ) : ℝ) ^ j =
      Real.exp (j * t / 2) ^ 2 := by
    rw [Units.val_mk0, ← Real.exp_nat_mul, ← Real.exp_nat_mul]; congr 1; push_cast; ring
  have h2 : (((Units.mk0 (Real.exp t) (Real.exp_pos t).ne')⁻¹ : ℝˣ) : ℝ) ^ j =
      Real.exp (-(j * t / 2)) ^ 2 := by
    rw [Units.val_inv_eq_inv_val, Units.val_mk0, ← Real.exp_neg, ← Real.exp_nat_mul,
      ← Real.exp_nat_mul]; congr 1; push_cast; ring
  rw [h1, h2, Real.sinh_eq]
  have hm : Real.exp (j * t / 2) * Real.exp (-(j * t / 2)) = 1 := by
    rw [← Real.exp_add]; simp
  linear_combination (Real.exp (j * t / 2) * Real.exp (-(j * t / 2)) - 1) * hm

/-- **`prop:habiro-tail-archimedean-action`, items 1–2.** -/
theorem habiro_tail_archimedean_action :
    (∀ {R : Type u} [CommRing R] (q : Rˣ) (n : ℕ),
      ∏ j ∈ Finset.range n, habiroFactor q (j + 1) =
        ∏ j ∈ Finset.range n, habiroFactor q⁻¹ (j + 1)) ∧
    (∀ (t : ℝ) (j : ℕ),
      habiroFactor (Units.mk0 (Real.exp t) (Real.exp_pos t).ne') j =
        -4 * Real.sinh (j * t / 2) ^ 2) ∧
    _root_.QPochhammer.LiTwo ((phi⁻¹) ^ 2) = π ^ 2 / 15 - (Real.log phi) ^ 2 ∧
    habiroAction = π ^ 2 / 5 :=
  ⟨fun q _ => Finset.prod_congr rfl fun j _ => habiroFactor_bar_even q (j + 1),
    habiroFactor_exp, LiTwo_inv_phi_sq, habiroAction_eq_pi_sq_div_five⟩

end QOU.QBeta.HabiroTailAction
