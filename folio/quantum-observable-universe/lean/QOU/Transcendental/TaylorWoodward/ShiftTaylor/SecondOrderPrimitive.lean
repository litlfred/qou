/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShiftTaylor.FirstOrder

set_option autoImplicit false

/-!
# ShiftTaylor: `second_order_primitive`
-/

set_option linter.unusedSectionVars false

namespace MathlibExt

open Topology Filter Set

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- **Second-order Taylor expansion of a primitive.** -/
theorem second_order_primitive {f Φ : ℝ × P → ℝ} {K U : Set (ℝ × P)} (hK : IsCompact K) (hU : IsOpen U)
    (hKU : K ⊆ U) (hf : ∀ y ∈ U, ContDiffAt ℝ 3 f y)
    (hΦ : ∀ y ∈ U, HasDerivAt (fun s => Φ (shift y s)) (f y) 0) :
    ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ s : ℝ, |s| < δ →
      |Φ (shift y s) - Φ y - s * f y - s ^ 2 * dx f y / 2| ≤ C * |s| ^ 3 := by
  obtain ⟨C, hC, δ, hδ, h⟩ := first_order hK hU hKU hf
  obtain ⟨δ', hδ', h'⟩ := eventually_shift_mem hK hU hKU
  refine ⟨C, hC, min δ δ', lt_min hδ hδ', ?_⟩
  filter_upwards [h, h'] with y hy hy' s hs
  have der : ∀ t : ℝ, |t| < min δ δ' → HasDerivAt
      (fun t => Φ (shift y t) - Φ y - t * f y - t ^ 2 * dx f y / 2) (f (shift y t) - f y - t * dx f y) t := by
    intro t ht
    have e := hΦ _ (hy' t (ht.trans_le (min_le_right _ _)))
    have e1 : HasDerivAt (fun r => Φ (shift y r)) (f (shift y t)) t := by
      have := HasDerivAt.comp_sub_const (f := fun s => Φ (shift (shift y t) s)) t t (by simpa using e)
      refine this.congr_of_eventuallyEq (.of_forall fun r => ?_)
      simp [shift_shift]
    have e2 := ((e1.sub_const (Φ y)).sub ((hasDerivAt_id t).mul_const (f y))).sub
      (((hasDerivAt_pow 2 t).mul_const (dx f y)).div_const 2)
    refine e2.congr_deriv ?_
    simp; ring
  have bd : ∀ t ∈ uIcc 0 s, ‖f (shift y t) - f y - t * dx f y‖ ≤ C * s ^ 2 := by
    intro t ht
    have ht' : |t| ≤ |s| := by simpa using abs_sub_left_of_mem_uIcc ht
    refine (hy t ((ht'.trans_lt hs).trans_le (min_le_left _ _))).trans ?_
    exact mul_le_mul_of_nonneg_left (sq_le_sq.2 ht') hC
  have fin := (convex_uIcc (0 : ℝ) s).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun t ht => (der t (lt_of_le_of_lt (by simpa using abs_sub_left_of_mem_uIcc ht) hs)).hasDerivWithinAt) bd
    left_mem_uIcc right_mem_uIcc
  simp only [shift_zero, sub_self, zero_mul, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    zero_div, sub_zero, Real.norm_eq_abs] at fin
  calc _ ≤ C * s ^ 2 * |s| := fin
    _ = _ := by rw [← sq_abs]; ring

end MathlibExt
