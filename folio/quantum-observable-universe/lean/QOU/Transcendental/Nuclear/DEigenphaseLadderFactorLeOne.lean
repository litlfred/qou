import QOU.Core.DEigenphaseRealOrImaginary
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

set_option autoImplicit false

/-!
# Convention-`D` Ladder Factor Ceiling (`cos(α_D - δ) ≤ 1` and `cos(β_D - δ) ≤ 1`)

Split from `QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T2 d_ladder_factor_le_one
-/

namespace QOU.QBeta.DEigenphase

/-- At real `q`, the `D`-ladder factor is at most `1` for both `α_D` and `β_D` and every real shift `δ`. -/
theorem d_ladder_factor_le_one (q δ : ℝ) :
    Real.cos (alphaD q - δ) ≤ 1 ∧ Real.cos (betaD q - δ) ≤ 1 :=
  ⟨Real.cos_le_one _, Real.cos_le_one _⟩

end QOU.QBeta.DEigenphase
