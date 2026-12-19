import QOU.Transcendental.MassTheory.MobiusMutualChannel.MutualIntegrandIntervalIntegrable
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 3 of 25: `innerPairEnergy_nonneg`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 innerPairEnergy_nonneg
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **The inner pair energy is non-negative**, inherited from the integrand. -/
theorem innerPairEnergy_nonneg (L : LinkEmbedding M n) {i j : Fin n}
    (hij : i ≠ j) (s : ℝ) : 0 ≤ L.innerPairEnergy i j s := by
  unfold innerPairEnergy
  apply intervalIntegral.integral_nonneg (by norm_num)
  intro t _
  exact L.mutualIntegrand_nonneg_of_ne hij s t

end LinkEmbedding

end QOU
