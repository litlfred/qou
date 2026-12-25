import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Injective
import QOU.Core.Cech.SplitCore
import QOU.Core.CutLimit

/-!
# `CechNerveValues`, step 2 of 6: `nval_cocycle`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveValues` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nval_cocycle
-/


open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {ι : Type} {U : ι → Opens X}


/-- The cocycle identity on values, on every quadruple with nonempty
intersection. -/
theorem nval_cocycle (hU : ConnFamily U) (c : TwoCocycle U (contPresheaf X G)) (i j k l : ι)
    (h : ((U i ⊓ U j ⊓ U k ⊓ U l : Opens X) : Set X).Nonempty) :
    nval c.toTwoCochain i j k * nval c.toTwoCochain i k l =
      nval c.toTwoCochain j k l * nval c.toTwoCochain i j l := by
  obtain ⟨x, hx⟩ := h
  set Q : Opens X := U i ⊓ U j ⊓ U k ⊓ U l
  have hi : Q ≤ U i := inf_le_left.trans (inf_le_left.trans inf_le_left)
  have hj : Q ≤ U j := inf_le_left.trans (inf_le_left.trans inf_le_right)
  have hk : Q ≤ U k := inf_le_left.trans inf_le_right
  have hl : Q ≤ U l := inf_le_right
  have e := congrArg (fun f : (contPresheaf X G).obj (op Q) => sec f ⟨x, hx⟩)
    (c.cocycle i j k l (homOfLE hi) (homOfLE hj) (homOfLE hk) (homOfLE hl))
  simp only at e
  have m : ∀ f g : (contPresheaf X G).obj (op Q), sec (f * g) ⟨x, hx⟩ =
      sec f ⟨x, hx⟩ * sec g ⟨x, hx⟩ := fun _ _ => rfl
  rwa [m, m, nev_apply hU, nev_apply hU, nev_apply hU, nev_apply hU] at e

/-- The constant 1-cochain with values `w i j`, on any index type. -/
def nconstOneCochain (w : ι → ι → G) : PresheafOfGroups.OneCochain (contPresheaf X G) U where
  ev i j T _ _ := (ContinuousMap.const T (w i j) : C(T, G))
  ev_precomp _ _ _ _ _ _ _ := rfl


end CentralExtension.Cech
