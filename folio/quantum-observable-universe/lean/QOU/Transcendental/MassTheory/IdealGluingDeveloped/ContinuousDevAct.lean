import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `continuous_devAct`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `continuous_devAct`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- Closed walks act on the developed space by continuous maps. -/
theorem continuous_devAct {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    {γ : SL2C} (hγ : Reach D.toGluing D.pair 0 0 γ) : Continuous (devAct hC hγ) := by
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  have h1 : Continuous fun a : TilePt D.devTile => holSMul hγ a.1.1 :=
    (continuous_of_discreteTopology (f := holSMul hγ)).comp
      (continuous_fst.comp continuous_subtype_val)
  have h2 : Continuous fun a : TilePt D.devTile => (⟨poincareExt (γ : SL2C) a.1.2.1,
      poincareExt_mapsTo γ.2 a.1.2.2⟩ : ↥(upperHalf : Set (Fin 3 → ℝ))) :=
    Continuous.subtype_mk ((continuousOn_poincareExt γ).comp_continuous
      (continuous_subtype_val.comp (continuous_snd.comp continuous_subtype_val))
        fun a => a.1.2.2) _
  have h3 : Continuous fun a : TilePt D.devTile => (⟨(holSMul hγ a.1.1,
      ⟨poincareExt (γ : SL2C) a.1.2.1, poincareExt_mapsTo γ.2 a.1.2.2⟩),
      (devTile_devRel_smul D hC hγ a.1.2 a.1.1 a.1.1).1.2 a.2⟩ : TilePt D.devTile) :=
    Continuous.subtype_mk (h1.prodMk h2) _
  exact continuous_quot_lift _ (continuous_quotient_mk'.comp h3)

end QOU.Archimedean.IdealPoincareGlobalStep
