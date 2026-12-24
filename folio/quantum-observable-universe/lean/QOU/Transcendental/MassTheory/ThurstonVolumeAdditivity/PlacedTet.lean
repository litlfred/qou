import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.MeasurableSetPlacedTet

/-!
# Volume of an ideal tetrahedron of any shape

Content sibling of `prop:thurston-volume-additivity`, step 2 of its proof. The ideal
tetrahedron of shape `z`, `Im z > 0`, is the intersection of the four geodesic
half-spaces cut out by its four ideal vertices, moved by an element of `SL(2, ℂ)`. Its
hyperbolic volume is the Bloch–Wigner value `D(z)`. No angle has to be acute.

Archimedean step: T3 `hypVolume_placedTet`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **An ideal tetrahedron of shape `z` has hyperbolic volume `D(z)`**, for every `z` in the
upper half plane. -/
theorem hypVolume_placedTet (g : SL2C) (t : ℝ) {z : ℂ} (hz : 0 < z.im) :
    hypVolume (placedTet g t z) = ENNReal.ofReal (BlochWigner_lob z) := by
  rw [placedTet, hypVolume_poincareExt_image g.2 (measurableSet_normalTet t z)
    (normalTet_subset t z)]
  have h1 : 0 < tetAngle₁ z := (arg_mem_Ioo_of_im_pos z hz).1
  have h2 : 0 < tetAngle₂ z := (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).1).1
  have h3 : 0 < tetAngle₃ z := (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).2).1
  exact idealTetVolume_of_vertices_unconditional h1 h2 h3 (tetAngles_sum_eq_pi z hz)

end QOU.Archimedean.ThurstonVolumeAdditivity
