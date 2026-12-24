import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `continuous_devProj`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `continuous_devProj`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- The projection of the developed space to the glued space is continuous. -/
theorem continuous_devProj {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions) :
    Continuous (devProj hC) := by
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  have hUH : ∀ g : SL2C, Continuous (slAct g) := fun g =>
    Continuous.subtype_mk ((continuousOn_poincareExt g).comp_continuous continuous_subtype_val
      fun y => y.2) _
  refine continuous_quot_lift _ (continuous_quot_mk.comp (continuous_iff_continuousAt.2 ?_))
  rintro ⟨⟨j₀, y₀⟩, hy₀⟩
  -- the index is locally constant
  have hO : IsOpen {b : TilePt D.devTile | b.1.1 = j₀} :=
    (isOpen_discrete {j₀}).preimage (continuous_fst.comp continuous_subtype_val)
  have hcl : Continuous fun y : {y // y ∈ D.devTile j₀} =>
      (⟨j₀.1.1, ⟨slAct j₀.1.2⁻¹ y.1, (mem_devTile_iff D j₀ y.1).1 y.2⟩⟩ : Σ i, ClosedTet D i) :=
    continuous_sigmaMk.comp (((hUH j₀.1.2⁻¹).comp continuous_subtype_val).subtype_mk _)
  rw [← continuousWithinAt_iff_continuousAt (hO.mem_nhds rfl)]
  refine (continuousWithinAt_iff_continuousAt_restrict _ (show (⟨(j₀, y₀), hy₀⟩ : TilePt D.devTile) ∈
    {b : TilePt D.devTile | b.1.1 = j₀} from rfl)).2 (Continuous.continuousAt ?_)
  have h2 : Continuous fun b : {b : TilePt D.devTile | b.1.1 = j₀} =>
      (⟨b.1.1.2, by have := b.1.2; rw [b.2] at this; exact this⟩ : {y // y ∈ D.devTile j₀}) :=
    Continuous.subtype_mk
      (continuous_snd.comp (continuous_subtype_val.comp continuous_subtype_val)) _
  refine (hcl.comp h2).congr ?_
  rintro ⟨⟨⟨j, y⟩, hy⟩, h⟩
  change j = j₀ at h
  subst h
  rfl

end QOU.Archimedean.IdealPoincareGlobalStep
