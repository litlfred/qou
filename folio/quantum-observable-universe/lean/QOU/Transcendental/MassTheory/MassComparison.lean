import QOU.Transcendental.MassTheory.MassComparison.ComparedBindingOne

/-!
# MassComparison: the archimedean step

The algebraic part of this module lives in `QOU.Core.MassComparison` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `comparedBinding_mul` (kept with it, because their statements or proofs are analytic or use it: `comparedBinding`, `comparedBinding_one`, `comparedBinding_pow`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `MassComparison/`, one
archimedean step each (issue #12834).

Archimedean step: T1 comparedBinding_pow
-/

namespace QOU.Transcendental.MassTheory.MassComparison

variable {R : Type*} [CommRing R] (φ : R →+* ℝ)
/-- The compared binding of a power is the power times the compared binding. -/
theorem comparedBinding_pow (α : ℝ) (b : R) (n : ℕ) :
    comparedBinding φ α (b ^ n) = n * comparedBinding φ α b := by
  unfold comparedBinding
  rw [map_pow, abs_pow, Real.log_pow]
  ring

end QOU.Transcendental.MassTheory.MassComparison
