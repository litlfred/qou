import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.NvalOfNval
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Injective
import QOU.Core.Cech.SplitCore
import QOU.Core.CutLimit

/-!
# `CechNerveValues`, step 6 of 6: `nval_pull`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveValues` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nval_pull
-/


open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {ι : Type} {U : ι → Opens X}


/-- **Values pull back by reindexing.** For a refinement `f : W j ⟶ U (r j)` of
`ConnFamily` families, the value of the pulled-back cocycle on a nonempty
triple of `W` is the value of the original cocycle on the image triple. -/
theorem nval_pull {κ : Type} {W : κ → Opens X} (hU : ConnFamily U) (r : κ → ι)
    (f : ∀ j, W j ⟶ U (r j)) (c : TwoCocycle U (contPresheaf X G)) (i j k : κ)
    (hne : ((W i ⊓ W j ⊓ W k : Opens X) : Set X).Nonempty) :
    nval (c.pull r f).toTwoCochain i j k = nval c.toTwoCochain (r i) (r j) (r k) := by
  rw [nval, dif_pos hne]
  change sec (c.ev (r i) (r j) (r k) _ _ _) _ = _
  exact nev_apply hU _ _ _ _ _ _ _ _

/-- Located-cut certificate routing the discrete Čech nerve-value constructors `nval`, `nval1`,
`nconstOneCochain`, and `ofNval` for integer coefficients `Multiplicative ℤ`: on any nonempty
triple `(i, j, k)` (respectively pair `(i, j)`), the integer nerve evaluation of `ofNval V hV`
(respectively `nconstOneCochain w`) converges as a constant rational sequence cut
(`QOU.Core.CutLimit.ConvergesTo`) to `(Multiplicative.toAdd (V i j k) : ℚ)` (respectively
`(Multiplicative.toAdd (w i j) : ℚ)`). -/
def nerveValues_int_convergesTo
    (V : ι → ι → ι → Multiplicative ℤ)
    (hV : ∀ i j k l, ((U i ⊓ U j ⊓ U k ⊓ U l : Opens X) : Set X).Nonempty →
      V i j k * V i k l = V j k l * V i j l)
    (w : ι → ι → Multiplicative ℤ) (i j k : ι)
    (hne3 : ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty)
    (hne2 : ((U i ⊓ U j : Opens X) : Set X).Nonempty) :
    PLift (QOU.Core.CutLimit.ConvergesTo
        (fun _ : ℕ => ((Multiplicative.toAdd (nval (ofNval (U := U) V hV).toTwoCochain i j k) : ℤ) : ℚ))
        ((Multiplicative.toAdd (V i j k) : ℤ) : ℚ) ∧
      QOU.Core.CutLimit.ConvergesTo
        (fun _ : ℕ => ((Multiplicative.toAdd (nval1 (nconstOneCochain (U := U) w) i j) : ℤ) : ℚ))
        ((Multiplicative.toAdd (w i j) : ℤ) : ℚ)) :=
  ⟨⟨QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
      rw [nval_ofNval (U := U) V hV i j k hne3, sub_self, abs_zero, zero_div],
    QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
      have hw : nval1 (nconstOneCochain (U := U) w) i j = w i j := by
        rw [nval1, dif_pos hne2]; rfl
      rw [hw, sub_self, abs_zero, zero_div]⟩⟩


end CentralExtension.Cech
