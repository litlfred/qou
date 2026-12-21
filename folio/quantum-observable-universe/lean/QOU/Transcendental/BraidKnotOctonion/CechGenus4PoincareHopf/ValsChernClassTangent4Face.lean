import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.ValsChernClassTangent4Deg2
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `vals_chernClass_tangent_face`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

theorem vals_chernClass_tangent_face (f : Fin nF) :
    S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)
        (S.fA f) (S.fB f) (S.fC f) =
      S.faceChernInt f := by
  have hne : ((S.openStar (S.fA f) ⊓ S.openStar (S.fB f) ⊓ S.openStar (S.fC f) : Opens S.Surf) : Set S.Surf).Nonempty :=
    (S.star3_nonempty_iff (S.fA f) (S.fB f) (S.fC f)).mpr ⟨f, subset_rfl⟩
  simp only [vals, nval, dif_pos hne]
  obtain ⟨ma, mb, mc⟩ := mem_face (S := S) f
  rw [S.chernClass_tangent_ev_of_face f ma mb mc]
  obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
  change Multiplicative.toAdd
      (Multiplicative.ofAdd (S.tripleChernOnFace f (S.fA f) (S.fB f) (S.fC f))) = S.faceChernInt f
  simp [TriSurface.tripleChernOnFace, dab, dbc, dac]

end CentralExtension.Cech.TriSurface
