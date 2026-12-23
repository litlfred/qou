/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `lintegral_cauchy`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_cauchy`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- `∫ dc / (A + B c²) = π / √(AB)` over the line. -/
theorem lintegral_cauchy {A B : ℝ} (hA : 0 < A) (hB : 0 < B) :
    ∫⁻ c : ℝ, ENNReal.ofReal (1 / (A + B * c ^ 2)) = ENNReal.ofReal (π / √(A * B)) := by
  have hs : 0 < √(B / A) := by positivity
  have hsq : √(B / A) ^ 2 = B / A := sq_sqrt (by positivity)
  have e : ∀ c : ℝ, 1 / (A + B * c ^ 2) = A⁻¹ * (1 + (√(B / A) * c) ^ 2)⁻¹ := by
    intro c
    rw [mul_pow, hsq]
    field_simp
  simp_rw [e]
  have hi : Integrable (fun c : ℝ => A⁻¹ * (1 + (√(B / A) * c) ^ 2)⁻¹) :=
    (integrable_inv_one_add_sq.comp_mul_left' hs.ne').const_mul _
  rw [← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun _ => by positivity)]
  rw [integral_const_mul,
    Measure.integral_comp_mul_left (fun x : ℝ => (1 + x ^ 2)⁻¹) (√(B / A)),
    integral_univ_inv_one_add_sq, abs_of_pos (inv_pos.2 hs)]
  congr 1
  have h1 : √(A * B) = A * √(B / A) := by
    rw [show A * B = A ^ 2 * (B / A) by field_simp, sqrt_mul (by positivity),
      sqrt_sq hA.le]
  rw [h1, smul_eq_mul]
  field_simp

end MathlibExt.WatsonFCC
