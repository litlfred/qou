/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `lintegral_gaussian_complex`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_gaussian_complex`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The Gaussian integral over the plane, with any centre `m`. -/
theorem lintegral_gaussian_complex {b : ℝ} (hb : 0 < b) (m : ℂ) :
    ∫⁻ z : ℂ, ENNReal.ofReal (exp (-b * ‖z - m‖ ^ 2)) = ENNReal.ofReal (π / b) := by
  rw [lintegral_sub_right_eq_self (fun z : ℂ => ENNReal.ofReal (exp (-b * ‖z‖ ^ 2))) m]
  have h := GaussianFourier.integral_rexp_neg_mul_sq_norm (V := ℂ) hb
  have hne : π / b ≠ 0 := by positivity
  rw [Complex.finrank_real_complex] at h
  norm_num at h
  have hi : Integrable (fun v : ℂ => exp (-b * ‖v‖ ^ 2)) := by
    by_contra hc
    have := integral_undef hc
    simp only [neg_mul] at this
    rw [this] at h
    exact hne h.symm
  rw [← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun _ => (exp_pos _).le)]
  simp only [neg_mul]
  rw [h]

end MathlibExt.WatsonFCC
