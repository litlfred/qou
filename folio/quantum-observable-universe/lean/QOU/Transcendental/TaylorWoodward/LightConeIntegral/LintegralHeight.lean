/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.LintegralSmulPlane

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `lintegral_height`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem lintegral_height {u c : ℝ} (hu : 0 < u) {g : ℝ → ℝ≥0∞} (h0 : ∀ w, w ≤ u * c → g w = 0) :
    ∫⁻ w, g w = ∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (2 * u * t) * g (u * (c + t ^ 2)) := by
  have im : (fun t : ℝ => u * (c + t ^ 2)) '' Ioi 0 = Ioi (u * c) := by
    ext w
    constructor
    · rintro ⟨t, ht, rfl⟩
      have ht : 0 < t := ht
      show u * c < u * (c + t ^ 2)
      gcongr; linarith [pow_pos ht 2]
    · intro hw
      have hw : u * c < w := hw
      have p : 0 < w / u - c := by rw [sub_pos, lt_div_iff₀ hu]; linarith
      refine ⟨√(w / u - c), Real.sqrt_pos.2 p, ?_⟩
      dsimp only
      rw [Real.sq_sqrt p.le]; field_simp; ring
  have s : ∫⁻ w, g w = ∫⁻ w in Ioi (u * c), g w := by
    rw [← lintegral_indicator measurableSet_Ioi]
    refine lintegral_congr fun w => ?_
    by_cases h : w ∈ Ioi (u * c)
    · rw [indicator_of_mem h]
    · rw [indicator_of_notMem h, h0 w (not_lt.1 h)]
  rw [s, ← im, lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi (f' := fun t => 2 * u * t)]
  · refine setLIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    have ht : 0 < t := ht
    rw [abs_of_pos (by positivity)]
  · intro t _
    refine HasDerivAt.hasDerivWithinAt ?_
    refine (((hasDerivAt_pow 2 t).const_add c).const_mul u).congr_deriv ?_
    simp; ring
  · intro a ha b hb e
    have ha : 0 < a := ha
    have hb : 0 < b := hb
    have : a ^ 2 = b ^ 2 := by have := mul_left_cancel₀ hu.ne' e; linarith
    exact (sq_eq_sq₀ ha.le hb.le).1 this

end MathlibExt.LightCone
