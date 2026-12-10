import QOU.Transcendental.BraidsAndKnots.Flat2D.MulConst

/-!
# `Flat2D`, step 3 of 15: `IsSol2.congr`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 IsSol2.congr
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem IsSol2.congr {Ωa Ωb Ga Gb S : ℝ × ℝ → R} {D : Set (ℝ × ℝ)} (hS : IsSol2 Ωa Ωb S D)
    (ha : ∀ p ∈ D, Ga p = Ωa p) (hb : ∀ p ∈ D, Gb p = Ωb p) : IsSol2 Ga Gb S D :=
  fun p hp => by rw [ha p hp, hb p hp]; exact hS p hp

end QOU.KZ.Flat2D
