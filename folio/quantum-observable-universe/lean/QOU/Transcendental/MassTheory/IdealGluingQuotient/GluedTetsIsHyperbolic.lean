import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedWandering
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealGluingQuotient.HypVolumeRegionLtTop
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsHyperbolicOfQuotient

/-!
# The space of an ideal gluing: `gluedTets_isHyperbolic`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `gluedTets_isHyperbolic`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.IdealPoincare

/-- **A space glued from ideal tetrahedra that satisfy the hypotheses of Poincaré's theorem has a complete hyperbolic
structure of finite volume.** -/
theorem gluedTets_isHyperbolic {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) :
    QOU.HyperbolicVolume.IsHyperbolicOfFiniteVolume (GluedTets D) := by
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets D hC
  refine QOU.HyperbolicVolume.isHyperbolicOfFiniteVolume_of_quotient D.pairGroup (placed_wandering D hC)
    (placed_fundamental_domain D hC).2 ?_ hq orb
  exact (MeasureTheory.measure_iUnion_le _).trans_lt (by
    rw [tsum_fintype]; exact ENNReal.sum_lt_top.2 fun i _ => hypVolume_region_lt_top D hC i)

end QOU.Archimedean.IdealPoincareGlobalStep
