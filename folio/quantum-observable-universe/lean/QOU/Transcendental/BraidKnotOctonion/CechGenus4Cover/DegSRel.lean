import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 1 of 9: `degS_rel`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degS_rel
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.TriSurface
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)
/-! ### The degree of a cochain on the star cover -/

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G] [NeZero nF] [S.Valid]

/-- Values of a 2-cochain, written additively. -/
noncomputable def vals (c : TwoCochain S.openStar (contPresheaf S.Surf G)) (i j k : Fin nV) :
    Additive G :=
  Additive.ofMul (nval c i j k)



/-- **The degree** of a 2-cochain of the star cover. -/
noncomputable def degS (c : TwoCochain S.openStar (contPresheaf S.Surf G)) : G :=
  Additive.toMul (S.deg (S.vals c))



theorem degS_rel {c₁ c₂ : TwoCocycle S.openStar (contPresheaf S.Surf G)} (h : TwoCocycle.Rel c₁ c₂) :
    S.degS c₂.toTwoCochain = S.degS c₁.toTwoCochain := by
  obtain ⟨w, hw⟩ := (rel_iff_nval S.connFamily_star c₁ c₂).mp h
  unfold degS
  congr 1
  refine deg_eq_of_rel (fun i j => Additive.ofMul (w i j)) fun a b c hq => ?_
  have e := congrArg Additive.ofMul (hw a b c ((S.star3_nonempty_iff a b c).mpr hq))
  simp only [ofMul_mul, ofMul_inv] at e
  simp only [vals, NerveNormalize.cob, e, sub_eq_add_neg]

end CentralExtension.Cech.TriSurface
