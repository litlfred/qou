import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf.ValsChernClassTangent4Face
import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `degS_chernClass_tangent4`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- **`degS` of the Čech first Chern cochain of `tangentCocycle4` equals `ofAdd (-6)`.** -/
theorem degS_chernClass_tangent4 :
    degS (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4) =
      Multiplicative.ofAdd (-6 : ℤ) := by
  set V := vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4)
  have hw1 : NerveNormalize.w1 V = fun _ _ => 0 := by
    funext x y; exact vals_chernClass_tangent4_deg1 x y
  have hV1 : NerveNormalize.V1 V = V := by
    funext a b c; simp [NerveNormalize.V1, NerveNormalize.cob, hw1]
  have hw2 : NerveNormalize.w2 V = fun _ _ => 0 := by
    funext x y
    unfold NerveNormalize.w2
    rw [hV1]
    split_ifs
    · rfl
    · exact vals_chernClass_tangent4_deg2 x y
  have hV2 : ∀ a b c : Fin 19, NerveNormalize.V2 V a b c = V a b c := by
    intro a b c
    simp [NerveNormalize.V2, hV1, NerveNormalize.cob, hw2]
  unfold degS deg
  have hsum : (∑ f : Fin 50, NerveNormalize.V2 V (fA f) (fB f) (fC f)) = (-6 : ℤ) := by
    simp only [hV2, V, vals_chernClass_tangent4_face]
    exact sum_faceChernInt
  exact congrArg Multiplicative.ofAdd hsum

end CentralExtension.Cech.Genus4
