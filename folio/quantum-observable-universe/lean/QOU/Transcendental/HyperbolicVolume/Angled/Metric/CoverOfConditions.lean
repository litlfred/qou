import QOU.Transcendental.HyperbolicVolume.Angled.Metric.PlacedIsIdealTet
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsHyperbolicCoverOfQuotient
import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedWandering

/-!
# The complete metric of a placed gluing

If placed ideal tetrahedra satisfy the hypotheses of Poincaré's theorem, then the glued simplices without
their vertices are a quotient of `ℍ³` in which each simplex is its ideal tetrahedron.

Archimedean step: T3 exists_cover_of_conditions
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.SimplexGluing QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The complete metric of a placed gluing**, with its tetrahedra. -/
theorem exists_cover_of_conditions {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (hp : IsAngled D.toGluing Real.pi D.angleOf) :
    ∃ q : H3 → Glue.Space (Glue.ofGluing D.toGluing) ℝ 2, IsHyperbolicCover q ∧
      ∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun j => D.angleOf (i, j)) (φ i)) ∧
        ∀ i x, q (φ i x) = Glue.pt _ i x := by
  obtain ⟨q, hq, orb, hqa⟩ := exists_quotientMap_gluedTets D hC
  obtain ⟨e, φ, he, hφ⟩ := gluedTets_homeomorph D hC
  refine ⟨(e.symm ∘ q) ∘ vecHomeo, isHyperbolicCover_of_quotient D.pairGroup (placed_wandering D hC)
    (e.symm.isQuotientMap.comp hq) fun x y => e.symm.injective.eq_iff.trans (orb x y),
    fun i x => vecHomeo.symm (φ i x).1,
    fun i => isIdealTet_of_placed D hC.toEdgeConditions.faces hp i (φ i) (hφ i), fun i x => ?_⟩
  change e.symm (q (vecHomeo (vecHomeo.symm _))) = _
  rw [Homeomorph.apply_symm_apply, hqa ⟨i, φ i x⟩, ← he, Homeomorph.symm_apply_apply]

end QOU.HyperbolicVolume.Angled
