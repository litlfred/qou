import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `dev_isLocalHomeomorph`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `dev_isLocalHomeomorph`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developing map is a local homeomorphism** and a separated map, with or without the condition
at the cusps. -/
theorem dev_isLocalHomeomorph {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions) :
    IsLocalHomeomorph (dev D) ∧ IsSeparatedMap (dev D) := by
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  exact devMap_isLocalHomeomorph_isSeparatedMap D.devTile D.devRel
    (fun _ _ _ h => Relation.EqvGen.symm _ _ h) (placed_dev_star D hC)

end QOU.Archimedean.IdealPoincareGlobalStep
