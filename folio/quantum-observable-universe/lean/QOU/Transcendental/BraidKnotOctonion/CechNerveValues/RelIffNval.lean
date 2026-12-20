import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.NvalCocycle
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Injective
import QOU.Core.Cech.SplitCore
import QOU.Core.CutLimit

/-!
# `CechNerveValues`, step 3 of 6: `rel_iff_nval`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveValues` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rel_iff_nval
-/


open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {ι : Type} {U : ι → Opens X}


/-- **Cohomology on values.** Two cocycles on a `ConnFamily` are cohomologous
exactly when their values differ by the coboundary of a function on pairs, on
every nonempty triple. -/
theorem rel_iff_nval (hU : ConnFamily U) (c₁ c₂ : TwoCocycle U (contPresheaf X G)) :
    TwoCocycle.Rel c₁ c₂ ↔ ∃ w : ι → ι → G, ∀ i j k,
      ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty →
      nval c₂.toTwoCochain i j k = nval c₁.toTwoCochain i j k * (w i j * w j k * (w i k)⁻¹) := by
  constructor
  · rintro ⟨α, hα⟩
    refine ⟨nval1 α, fun i j k hne => ?_⟩
    set T : Opens X := U i ⊓ U j ⊓ U k
    have x : T := ⟨hne.some, hne.some_mem⟩
    have e := congrArg (fun f => sec f x) (hα i j k
      (homOfLE (inf_le_left.trans inf_le_left) : T ⟶ U i)
      (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right))
    simp only at e
    have m : ∀ f g : (contPresheaf X G).obj (op T), sec (f * g) x = sec f x * sec g x :=
      fun _ _ => rfl
    have n : ∀ f : (contPresheaf X G).obj (op T), sec f⁻¹ x = (sec f x)⁻¹ := fun _ => rfl
    rwa [m, m, m, n, nev_apply hU, nev_apply hU, nev1_apply hU, nev1_apply hU,
      nev1_apply hU] at e
  · rintro ⟨w, hw⟩
    refine ⟨nconstOneCochain w, fun i j k T a b d => ContinuousMap.ext fun x => ?_⟩
    have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d)
    change sec (c₂.ev i j k a b d) x = sec (c₁.ev i j k a b d) x * (w i j * w j k * (w i k)⁻¹)
    rw [nev_apply hU, nev_apply hU]
    exact hw i j k ⟨x.1, hT x.2⟩


end CentralExtension.Cech
