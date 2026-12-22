/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# `lintegral_Ioi_cube`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_Ioi_cube`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The substitution `r ↦ r³` on the half-line. -/
theorem lintegral_Ioi_cube (f : ℝ → ℝ≥0∞) :
    ∫⁻ r in Ioi (0 : ℝ), f r = ∫⁻ r in Ioi (0 : ℝ), ENNReal.ofReal (3 * r ^ 2) * f (r ^ 3) := by
  have him : (fun t : ℝ => t ^ 3) '' Ioi 0 = Ioi 0 := by
    ext x
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact pow_pos (mem_Ioi.1 ht) 3
    · intro hx
      refine ⟨x ^ ((1 : ℝ) / 3), rpow_pos_of_pos hx _, ?_⟩
      dsimp only
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hx)]
      norm_num
  conv_lhs => rw [← him]
  rw [lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi
    (f' := fun t => 3 * t ^ 2)
    (fun x _ => by simpa using (hasDerivAt_pow 3 x).hasDerivWithinAt)
    (fun x hx y hy h => (pow_left_inj₀ (le_of_lt hx) (le_of_lt hy) (by norm_num)).1 h)]
  refine setLIntegral_congr_fun measurableSet_Ioi fun t _ => ?_
  rw [abs_of_nonneg (by positivity)]

end MathlibExt.WatsonFCC
