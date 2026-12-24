import QOU.Transcendental.BraidsAndKnots.Flat2D.FormApply

/-!
# `Flat2D`, step 2 of 15: `IsSol2.mul_const`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 IsSol2.mul_const
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-! ### Small helpers -/

omit [CompleteSpace R] in
theorem IsSol2.mul_const {Ωa Ωb S : ℝ × ℝ → R} {D : Set (ℝ × ℝ)} (hS : IsSol2 Ωa Ωb S D)
    (α : R) : IsSol2 Ωa Ωb (fun p => S p * α) D := fun p hp => by
  refine ⟨?_, ?_⟩
  · simpa [mul_assoc] using (hS p hp).1.mul_const α
  · simpa [mul_assoc] using (hS p hp).2.mul_const α

end QOU.KZ.Flat2D
