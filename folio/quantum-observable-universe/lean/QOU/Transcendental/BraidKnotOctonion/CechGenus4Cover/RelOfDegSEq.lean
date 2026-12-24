import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSRel
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.ValsCocycle
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 5 of 9: `rel_of_degS_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 rel_of_degS_eq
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

/-- **Equal degrees force cohomologous cocycles.** -/
theorem rel_of_degS_eq (c₁ c₂ : TwoCocycle S.openStar (contPresheaf S.Surf G))
    (hd : S.degS c₁.toTwoCochain = S.degS c₂.toTwoCochain) : TwoCocycle.Rel c₁ c₂ := by
  rw [rel_iff_nval S.connFamily_star]
  set V : Fin nV → Fin nV → Fin nV → Additive G := fun i j k =>
    S.vals c₂.toTwoCochain i j k - S.vals c₁.toTwoCochain i j k
  have hV : IsCocycle S.Q V := fun i j k l hq => by
    have e₁ := S.vals_cocycle c₁ i j k l hq
    have e₂ := S.vals_cocycle c₂ i j k l hq
    simp only [V]; linear_combination (norm := abel) e₂ - e₁
  have hd' : S.deg V = 0 := by
    simp only [V]; rw [deg_sub]
    have := congrArg Additive.ofMul hd
    simp only [degS, ofMul_toMul] at this
    rw [this, sub_self]
  obtain ⟨w, hw⟩ := exists_cob_of_deg_eq_zero hV hd'
  refine ⟨fun i j => Additive.toMul (w i j), fun i j k hne => ?_⟩
  have e := hw i j k ((S.star3_nonempty_iff i j k).mp hne)
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_inv, ofMul_toMul]
  simp only [V, vals, NerveNormalize.cob] at e
  linear_combination (norm := abel) e

end CentralExtension.Cech.TriSurface
