import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.ValsChernClassTangent4Deg2
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `vals_chernClass_tangent4_face`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

theorem vals_chernClass_tangent4_face (f : Fin 50) :
    vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4)
        (fA f) (fB f) (fC f) =
      faceChernInt f := by
  have hne : ((U4 (fA f) ⊓ U4 (fB f) ⊓ U4 (fC f) : Opens Surf) : Set Surf).Nonempty :=
    (star3_nonempty_iff (fA f) (fB f) (fC f)).mpr ⟨f, subset_rfl⟩
  simp only [vals, nval, dif_pos hne]
  obtain ⟨ma, mb, mc⟩ := mem_face f
  rw [chernClass_tangent4_ev_of_face f ma mb mc]
  obtain ⟨dab, dbc, dac⟩ := face_distinct f
  change Multiplicative.toAdd
      (Multiplicative.ofAdd (tripleChernOnFace f (fA f) (fB f) (fC f))) = faceChernInt f
  simp [tripleChernOnFace, dab, dbc, dac]

end CentralExtension.Cech.Genus4
