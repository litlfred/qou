import QOU.Transcendental.MassTheory.IdealGluingQuotient.EqOneOfDevRel
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevPtEqIff

/-!
# Closed walks act freely on the developed space: `eq_one_of_devAct_eq`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `eq_one_of_devAct_eq`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Closed walks act freely on the developed space.** -/
theorem eq_one_of_devAct_eq {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    {γ : SL2C} (hγ : Reach D.toGluing D.pair 0 0 γ) {x : DevSpace D} (e : devAct hC hγ x = x) :
    γ = 1 := by
  obtain ⟨⟨⟨k, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep x
  obtain ⟨e1, e2⟩ := (devPt_eq_iff _ hz).1 e
  refine eq_one_of_devRel D hC hγ z.2 (congrArg Subtype.val e1) hz ?_
  rw [e1] at e2
  exact Relation.EqvGen.symm _ _ e2

end QOU.Archimedean.IdealPoincareGlobalStep
