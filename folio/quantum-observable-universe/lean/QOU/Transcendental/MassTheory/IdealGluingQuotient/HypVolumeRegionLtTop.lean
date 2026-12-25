import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.IdealTetEqChimney
import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesUnconditional
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.HypVolumePlacedIdealTet

/-!
# The space of an ideal gluing: `hypVolume_region_lt_top`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `hypVolume_region_lt_top`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.IdealPoincare QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius

/-- **The tetrahedra of an ideal gluing have finite volume**, whatever their dihedral angles are. -/
theorem hypVolume_region_lt_top {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) (i : Fin n) :
    hypVolume (D.region i) < ⊤ := by
  rw [PlacedIdealGluing.region, placedIdealTet, hypVolume_poincareExt_image (D.g i).2
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 _ _ _ _) 1) (chimney_subset_upperHalfSpace _ _),
    ← idealTet_eq_chimney (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i) (hC.angle_sum i),
    idealTetVolume_of_vertices_unconditional (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i) (hC.angle_sum i)]
  exact ENNReal.ofReal_lt_top

end QOU.Archimedean.IdealPoincareGlobalStep
