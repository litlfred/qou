import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.MassComparison

/-!
# MassComparison: the archimedean step

The algebraic part of this module lives in `QOU.Core.MassComparison` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `comparedBinding_mul` (kept with it, because their statements or proofs are analytic or use it: `comparedBinding`, `comparedBinding_one`, `comparedBinding_pow`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 comparedBinding_mul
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

/-- The unbound factor compares to zero binding. -/
theorem comparedBinding_one (α : ℝ) : comparedBinding φ α (1 : R) = 0 := by
  simp [comparedBinding]

/-- The compared binding of a power is the power times the compared binding. -/
theorem comparedBinding_pow (α : ℝ) (b : R) (n : ℕ) :
    comparedBinding φ α (b ^ n) = n * comparedBinding φ α b := by
  unfold comparedBinding
  rw [map_pow, abs_pow, Real.log_pow]
  ring

end QOU.Transcendental.MassTheory.MassComparison
