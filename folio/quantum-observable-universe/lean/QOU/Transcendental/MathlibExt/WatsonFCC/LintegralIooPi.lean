/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# `lintegral_Ioo_pi`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_Ioo_pi`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The half-angle substitution `k = 2 arctan t`. -/
theorem lintegral_Ioo_pi (f : ℝ → ℝ≥0∞) :
    ∫⁻ k in Ioo (-π) π, f k
      = ∫⁻ t : ℝ, ENNReal.ofReal (2 / (1 + t ^ 2)) * f (2 * arctan t) := by
  have him : (fun t : ℝ => 2 * arctan t) '' univ = Ioo (-π) π := by
    ext x
    constructor
    · rintro ⟨t, -, rfl⟩
      have := arctan_mem_Ioo t
      constructor <;> dsimp only <;> linarith [this.1, this.2]
    · rintro ⟨h1, h2⟩
      refine ⟨tan (x / 2), trivial, ?_⟩
      dsimp only
      rw [arctan_tan (by linarith) (by linarith)]
      ring
  rw [← him, lintegral_image_eq_lintegral_abs_deriv_mul MeasurableSet.univ
    (f' := fun t => 2 * (1 / (1 + t ^ 2)))
    (fun x _ => ((hasDerivAt_arctan x).const_mul 2).hasDerivWithinAt)
    (fun x _ y _ h => arctan_injective (by simpa using h)), setLIntegral_univ]
  refine lintegral_congr fun t => ?_
  rw [abs_of_pos (by positivity)]
  congr 2
  ring

end MathlibExt.WatsonFCC
