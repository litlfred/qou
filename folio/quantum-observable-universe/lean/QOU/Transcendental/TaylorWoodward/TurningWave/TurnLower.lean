/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWronskian

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point

The residual and the Wronskian of the oscillating solution in terms of the distance from the turning point.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

/-- the coefficient near a turning point `t`, to the right of which it is less than one -/
structure Turn (C c ρ t : ℝ) (a a₁ a₂ a₃ : ℝ → ℝ) : Prop where
  coef : Coef (Icc t ρ) C a a₁ a₂ a₃
  one : a t = 1
  pos : ∀ x ∈ Icc t ρ, 0 ≤ a x
  slope : ∀ x ∈ Icc t ρ, a₁ x ≤ -c
  hc : 0 < c
  hC : 1 ≤ C

theorem Turn.lower (H : Turn C c ρ t a a₁ a₂ a₃) {s : ℝ} (hs : s ∈ Icc t ρ) : c * (s - t) ≤ gap a s := by
  have sub : uIcc t s ⊆ Icc t ρ := by rw [uIcc_of_le hs.1]; exact Icc_subset_Icc_right hs.2
  have hm : MonotoneOn (fun x => -a x - c * x) (Icc t s) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) (fun x hx => ?_) (fun x hx => ?_) (fun x hx => ?_)
    · have := H.coef.d0 x ⟨hx.1, hx.2.trans hs.2⟩
      exact (this.neg.sub ((hasDerivAt_id x).const_mul c)).continuousAt.continuousWithinAt
    · rw [interior_Icc] at hx
      have := H.coef.d0 x ⟨hx.1.le, hx.2.le.trans hs.2⟩
      exact (this.neg.sub ((hasDerivAt_id x).const_mul c)).differentiableAt.differentiableWithinAt
    · rw [interior_Icc] at hx
      have := H.coef.d0 x ⟨hx.1.le, hx.2.le.trans hs.2⟩
      have d := (this.neg.sub ((hasDerivAt_id x).const_mul c)).deriv
      have e : (fun x => -a x - c * x) = (-a - fun y => c * id y) := rfl
      rw [e, d]
      have := H.slope x ⟨hx.1.le, hx.2.le.trans hs.2⟩
      linarith
  have := hm (left_mem_Icc.2 hs.1) (right_mem_Icc.2 hs.1) hs.1
  simp only [H.one] at this
  have p := H.pos s hs
  have b := (abs_le.1 (H.coef.b0 s hs)).2
  unfold gap
  nlinarith

end

end QOU.TaylorWoodward.TurningPoint
