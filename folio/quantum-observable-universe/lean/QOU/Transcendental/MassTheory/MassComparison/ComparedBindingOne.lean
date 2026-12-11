import QOU.Transcendental.MassTheory.MassComparison.ComparedBindingMul

/-!
# `MassComparison`, step 2 of 3: `comparedBinding_one`

Split from `QOU.Transcendental.MassTheory.MassComparison` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassComparison.lean`.

Archimedean step: T1 comparedBinding_one
-/

namespace QOU.Transcendental.MassTheory.MassComparison

variable {R : Type*} [CommRing R] (φ : R →+* ℝ)
/-- The unbound factor compares to zero binding. -/
theorem comparedBinding_one (α : ℝ) : comparedBinding φ α (1 : R) = 0 := by
  simp [comparedBinding]

end QOU.Transcendental.MassTheory.MassComparison
