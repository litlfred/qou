import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `continuous_devSec`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `continuous_devSec`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- The closed tetrahedra map continuously to the developed space. -/
theorem continuous_devSec {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} {i : Fin n} {h : SL2C}
    (hr : Reach D.toGluing D.pair 0 i h) : Continuous (devSec hr) := by
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  have h2 : Continuous fun p : ClosedTet D i => slAct h p.1 :=
    Continuous.subtype_mk ((continuousOn_poincareExt h).comp_continuous
      (continuous_subtype_val.comp continuous_subtype_val) fun p => p.1.2) _
  have h3 : Continuous fun p : ClosedTet D i => (⟨((⟨(i, h), hr⟩ : TetIdx D.toGluing D.pair 0),
      slAct h p.1), mem_devTile_of_closedTet D hr p⟩ : TilePt D.devTile) :=
    Continuous.subtype_mk (continuous_const.prodMk h2) _
  exact continuous_quotient_mk'.comp h3

end QOU.Archimedean.IdealPoincareGlobalStep
