import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developing map is equivariant: `dev_devAct`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `dev_devAct`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developing map is equivariant** for the closed walks. -/
theorem dev_devAct {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    {γ : SL2C} (hγ : Reach D.toGluing D.pair 0 0 γ) (x : DevSpace D) :
    dev D (devAct hC hγ x) = slAct γ (dev D x) := by
  obtain ⟨⟨⟨k, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep x
  rfl

end QOU.Archimedean.IdealPoincareGlobalStep
