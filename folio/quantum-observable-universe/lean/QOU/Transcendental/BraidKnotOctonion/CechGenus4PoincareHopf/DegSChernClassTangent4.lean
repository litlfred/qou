import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.ValsChernClassTangent4Face
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `degS_chernClass_tangent`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- **`degS` of the Čech first Chern cochain of `S.tangentCocycle` is the face sum.** -/
theorem degS_chernClass_tangent :
    S.degS (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) =
      Multiplicative.ofAdd (∑ f, S.faceChernInt f) := by
  set V := S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)
  have hw1 : NerveNormalize.w1 V = fun _ _ => 0 := by
    funext x y; exact S.vals_chernClass_tangent_deg1 x y
  have hV1 : NerveNormalize.V1 V = V := by
    funext a b c; simp [NerveNormalize.V1, NerveNormalize.cob, hw1]
  have hw2 : NerveNormalize.w2 V = fun _ _ => 0 := by
    funext x y
    unfold NerveNormalize.w2
    rw [hV1]
    split_ifs
    · rfl
    · exact S.vals_chernClass_tangent_deg2 x y
  have hV2 : ∀ a b c : Fin nV, NerveNormalize.V2 V a b c = V a b c := by
    intro a b c
    simp [NerveNormalize.V2, hV1, NerveNormalize.cob, hw2]
  unfold TriSurface.degS deg
  have hsum : (∑ f : Fin nF, NerveNormalize.V2 V (S.fA f) (S.fB f) (S.fC f)) =
      ∑ f, S.faceChernInt f := by
    simp only [hV2, V, S.vals_chernClass_tangent_face]
  exact congrArg Multiplicative.ofAdd hsum

end CentralExtension.Cech.TriSurface
