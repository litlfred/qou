import QOU.Transcendental.MathlibExt.StarDecomposition.CoeAct

/-!
# Equivariant forms for the units of an algebra with involution, step 2 of 5: `continuousStar`

The overview is in `QOU.Transcendental.MathlibExt.StarDecomposition`.

Archimedean step: T3 `StarDecomposition.continuousStar`
-/

namespace MathlibExt.StarDecomposition

open Set Function MeasureTheory Filter SmoothVectors EquivariantDecomposition CasimirDecomposition
  LieCohomology PositiveTrace
open scoped Topology InnerProductSpace ContDiff

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [FiniteDimensional ℝ A]

omit [CompleteSpace A] in
theorem continuousStar : ContinuousStar A :=
  ⟨LinearMap.continuous_of_finiteDimensional (starMap A)⟩

end MathlibExt.StarDecomposition
