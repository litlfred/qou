import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesUnconditional
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEqSum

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

/-- Milnor's normalised ideal tetrahedron of shape `z`: one vertex at `∞`, the other three
on the unit circle, dihedral angles `arg z`, `arg 1/(1−z)`, `arg (1 − 1/z)`. The base
angle `t` turns it about the vertical axis. -/
noncomputable def normalTet (t : ℝ) (z : ℂ) : Set (Fin 3 → ℝ) :=
  idealTetrahedron (circlePoint 1 t) (circlePoint 1 (t + 2 * tetAngle₃ z))
    (circlePoint 1 (t + 2 * tetAngle₃ z + 2 * tetAngle₁ z))

/-- The ideal tetrahedron of shape `z` placed in `ℍ³` by `g ∈ SL(2, ℂ)`. -/
noncomputable def placedTet (g : SL2C) (t : ℝ) (z : ℂ) : Set (Fin 3 → ℝ) :=
  poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) '' normalTet t z

/-- The normalised tetrahedron lies above the plane at infinity. -/
lemma normalTet_subset (t : ℝ) (z : ℂ) : normalTet t z ⊆ upperHalfSpace := fun p hp =>
  lt_of_le_of_lt (Real.sqrt_nonneg _) (mem_idealTetrahedron.1 hp).1

/-- The normalised tetrahedron is measurable. -/
lemma measurableSet_normalTet (t : ℝ) (z : ℂ) : MeasurableSet (normalTet t z) := by
  have hv : ∀ b c i : ℝ × ℝ, MeasurableSet (verticalHalfSpaceThrough b c i) := by
    intro b c i
    simp only [QOU.Core.SignedAreaVerticalPlane.verticalHalfSpaceThrough,
      QOU.Core.SignedAreaVerticalPlane.sarea]
    exact measurableSet_lt (by fun_prop) (by fun_prop)
  have hh : MeasurableSet (hemisphereExterior 1) := by
    unfold hemisphereExterior
    exact measurableSet_lt (by fun_prop) (by fun_prop)
  exact ((hh.inter (hv _ _ _)).inter (hv _ _ _)).inter (hv _ _ _)

/-- A placed tetrahedron is measurable. -/
lemma measurableSet_placedTet (g : SL2C) (t : ℝ) (z : ℂ) : MeasurableSet (placedTet g t z) :=
  (isVolumeIsometry_poincareExt g.2).measurableSet_image
    (measurableSet_normalTet t z) (normalTet_subset t z)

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
