import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.ShapeAnglesRegularShape

/-!
# Dihedral angles are positive with sum `π`

Content sibling of `prop:thurston-volume-additivity`, step 4 of its proof.

Archimedean step: T3 `shapeAngles_mem`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

/-- The dihedral angles of a shape in the upper half plane are positive with sum `π`. -/
lemma shapeAngles_mem {z : ℂ} (hz : 0 < z.im) :
    shapeAngles z ∈ posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)) := by
  refine ⟨fun j => ?_, ?_⟩
  · fin_cases j
    · exact (arg_mem_Ioo_of_im_pos z hz).1
    · exact (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).1).1
    · exact (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).2).1
  · exact (mem_tetAngleAffineSlice_iff _).2 (tetAngles_sum_eq_pi z hz)

end QOU.Archimedean.ThurstonVolumeAdditivity
