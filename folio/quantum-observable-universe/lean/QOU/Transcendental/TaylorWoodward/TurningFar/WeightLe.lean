/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave

set_option autoImplicit false

/-!
# Comparison far from the turning point

The Wronskian with the oscillating solution is nearly constant up to a large multiple of the Airy scale.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e K : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem weight_le {y e : ℝ} (hy : 0 < y) (he : 0 < e) : e * (y + e) ^ (-(5 / 2) : ℝ) ≤ 2 / 3 * (y ^ (-(3 / 2) : ℝ) - (y + e) ^ (-(3 / 2) : ℝ)) := by
  have d : ∀ x ∈ Icc y (y + e), HasDerivAt (fun x : ℝ => x ^ (-(3 / 2) : ℝ)) (-(3 / 2) * x ^ (-(5 / 2) : ℝ)) x := fun x hx => by
    have := Real.hasDerivAt_rpow_const (x := x) (p := -(3 / 2)) (Or.inl (by linarith [hx.1] : 0 < x).ne')
    rwa [show (-(3 / 2) - 1 : ℝ) = -(5 / 2) by norm_num] at this
  obtain ⟨x, hx, h⟩ := exists_hasDerivAt_eq_slope _ _ (by linarith : y < y + e) (fun x hx => (d x hx).continuousAt.continuousWithinAt)
    (fun x hx => d x ⟨hx.1.le, hx.2.le⟩)
  have m : (y + e) ^ (-(5 / 2) : ℝ) ≤ x ^ (-(5 / 2) : ℝ) := Real.rpow_le_rpow_of_nonpos (by linarith [hx.1]) hx.2.le (by norm_num)
  rw [add_sub_cancel_left, eq_div_iff he.ne'] at h
  have := mul_le_mul_of_nonneg_left m he.le
  linarith

end

end QOU.TaylorWoodward.TurningPoint
