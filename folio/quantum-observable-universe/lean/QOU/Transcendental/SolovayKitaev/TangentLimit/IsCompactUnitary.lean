import QOU.Transcendental.SolovayKitaev.TangentLimit.NormPowSubLinearLe

/-!
# isCompact unitary

The unitary group of a finite-dimensional C*-algebra is compact.

One step of `TangentLimit.lean`.

Archimedean step: T3 `isCompact_unitary`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

omit [StarModule ℝ 𝓡] in
/-- The unitary group of a finite-dimensional C*-algebra is compact. -/
theorem isCompact_unitary [FiniteDimensional ℝ 𝓡] :
    IsCompact ((unitary 𝓡 : Submonoid 𝓡) : Set 𝓡) := by
  have : ProperSpace 𝓡 := FiniteDimensional.proper ℝ 𝓡
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · have : ((unitary 𝓡 : Submonoid 𝓡) : Set 𝓡) =
        {y | star y * y = 1} ∩ {y | y * star y = 1} := by ext y; exact Unitary.mem_iff
    rw [this]
    exact (isClosed_eq (by fun_prop) continuous_const).inter
      (isClosed_eq (by fun_prop) continuous_const)
  · refine (Metric.isBounded_closedBall (x := (0 : 𝓡)) (r := 1)).subset fun y hy => ?_
    rw [mem_closedBall_zero_iff]; exact (CStarRing.norm_of_mem_unitary hy).le

end QOU.InformationTheory
