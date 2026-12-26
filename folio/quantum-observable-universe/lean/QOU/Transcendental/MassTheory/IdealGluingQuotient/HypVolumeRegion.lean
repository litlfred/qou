import QOU.Transcendental.MassTheory.IdealGluingQuotient.HypVolumeRegionLtTop

/-!
# The space of an ideal gluing: `hypVolume_region`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `hypVolume_region`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Archimedean.IdealPoincare QOU.Archimedean.HyperbolicVolume
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky

/-- **The volume of a tetrahedron of an ideal gluing** is the sum of the Lobachevsky functions of
its dihedral angles, acute or not. -/
theorem hypVolume_region {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (i : Fin n) :
    hypVolume (D.region i) = ENNReal.ofReal (Lob (D.α i) + Lob (D.β i) + Lob (D.γ i)) := by
  rw [PlacedIdealGluing.region, placedIdealTet, hypVolume_poincareExt_image (D.g i).2
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 _ _ _ _) 1)
    (chimney_subset_upperHalfSpace _ _),
    ← idealTet_eq_chimney (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i) (hC.angle_sum i),
    idealTetVolume_of_vertices_unconditional (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i)
      (hC.angle_sum i)]

end QOU.Archimedean.IdealPoincareGlobalStep
