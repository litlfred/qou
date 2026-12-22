/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# `lintegral_Ioi_mul_left`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_Ioi_mul_left`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- A scale change on the half-line. -/
theorem lintegral_Ioi_mul_left {u : ℝ} (hu : 0 < u) (f : ℝ → ℝ≥0∞) :
    ∫⁻ t in Ioi (0 : ℝ), f t = ∫⁻ v in Ioi (0 : ℝ), ENNReal.ofReal u * f (u * v) := by
  have him : (fun t : ℝ => u * t) '' Ioi 0 = Ioi 0 := by
    rw [image_mul_left_Ioi hu, mul_zero]
  conv_lhs => rw [← him]
  rw [lintegral_image_eq_lintegral_abs_deriv_mul measurableSet_Ioi (f' := fun _ => u)
    (fun x _ => by simpa using ((hasDerivAt_id x).const_mul u).hasDerivWithinAt)
    (fun x _ y _ h => mul_left_cancel₀ hu.ne' h), abs_of_pos hu]

end MathlibExt.WatsonFCC
