import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.MassComparison

/-!
# `MassComparison`, step 1 of 3: `comparedBinding_mul`

Split from `QOU.Transcendental.MassTheory.MassComparison` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassComparison.lean`.

Archimedean step: T1 comparedBinding_mul
-/

namespace QOU.Transcendental.MassTheory.MassComparison

variable {R : Type*} [CommRing R] (φ : R →+* ℝ)

/-- **Compared binding.** Evaluate the ring-valued binding factor, then take `−α log |·|`. -/
noncomputable def comparedBinding (α : ℝ) (b : R) : ℝ := -α * Real.log |φ b|

/-- **The logarithm turns the ring product into a sum.** For binding factors whose images do not
vanish, `B(b₁ b₂) = B(b₁) + B(b₂)`. -/
theorem comparedBinding_mul (α : ℝ) (b₁ b₂ : R) (h₁ : φ b₁ ≠ 0) (h₂ : φ b₂ ≠ 0) :
    comparedBinding φ α (b₁ * b₂) = comparedBinding φ α b₁ + comparedBinding φ α b₂ := by
  unfold comparedBinding
  rw [map_mul, abs_mul, Real.log_mul (abs_ne_zero.mpr h₁) (abs_ne_zero.mpr h₂)]
  ring

end QOU.Transcendental.MassTheory.MassComparison
