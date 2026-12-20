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
namespace CentralExtension.Cech.Genus4
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

/-- **Equal degrees force cohomologous cocycles.** -/
theorem rel_of_degS_eq (c₁ c₂ : TwoCocycle U4 (contPresheaf Surf G))
    (hd : degS c₁.toTwoCochain = degS c₂.toTwoCochain) : TwoCocycle.Rel c₁ c₂ := by
  rw [rel_iff_nval connFamily_star]
  set V : Fin 19 → Fin 19 → Fin 19 → Additive G := fun i j k =>
    vals c₂.toTwoCochain i j k - vals c₁.toTwoCochain i j k
  have hV : IsCocycle Q4 V := fun i j k l hq => by
    have e₁ := vals_cocycle c₁ i j k l hq
    have e₂ := vals_cocycle c₂ i j k l hq
    simp only [V]; linear_combination (norm := abel) e₂ - e₁
  have hd' : deg V = 0 := by
    simp only [V]; rw [deg_sub]
    have := congrArg Additive.ofMul hd
    simp only [degS, ofMul_toMul] at this
    rw [this, sub_self]
  obtain ⟨w, hw⟩ := exists_cob_of_deg_eq_zero hV hd'
  refine ⟨fun i j => Additive.toMul (w i j), fun i j k hne => ?_⟩
  have e := hw i j k ((star3_nonempty_iff i j k).mp hne)
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_inv, ofMul_toMul]
  simp only [V, vals, NerveNormalize.cob] at e
  linear_combination (norm := abel) e
end CentralExtension.Cech.Genus4
