import QOU.Transcendental.MassTheory.IdealGluingDeveloped.CuspSqEqOne
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetTiling

/-!
# Complete means a bijective developing map: `conditions_iff_bijective_dev`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `conditions_iff_bijective_dev`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.PlacedTetSides QOU.Core.CuspScaling QOU.Core.CuspWalk QOU.Core.EdgeCycleDevelop

/-- **The hyperbolic structure is complete exactly when the developing map is a bijection.** Given the
conditions at the edges, the condition at the cusps in Poincaré's theorem holds exactly when the
developing map of the developed space is a bijection to `ℍ³`. -/
theorem conditions_iff_bijective_dev {n : ℕ} [NeZero n] {D : PlacedIdealGluing n}
    (hC : D.EdgeConditions) : D.Conditions ↔ Function.Bijective (dev D) := by
  constructor
  · intro h
    letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
    haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
    exact (placed_tet_tiling D h).1
  · intro hb
    obtain ⟨ψ, h0, h1⟩ := exists_cuspWeights hC.wellFormed hC.pair_partner D.vtx (vtx_ne_zero D hC)
      (fun i k m hm => let ⟨d, hd, h, _⟩ := (D.placed_vertex_data hC).1 i k m hm; ⟨d, hd, h⟩)
      (fun c₀ t κ ht hκ => sq_eq_one_of_bijective hC hb ht hκ)
    refine ⟨hC, fun i m => ψ (i, m), fun i m => h0 _, fun i k m c hm hc => h1 i k m c hm ?_⟩
    have e0 := congrFun hc 0
    have e1 := congrFun hc 1
    rw [QOU.Core.MobiusDivisionRing.sl_mulVec_zero] at e0
    rw [QOU.Core.MobiusDivisionRing.sl_mulVec_one] at e1
    simp only [Pi.smul_apply, smul_eq_mul] at e0 e1
    simp only [vtx, linSL, QOU.Core.IdealFaceForm.lin, Prod.smul_mk, smul_eq_mul, e0, e1]

end QOU.Archimedean.IdealPoincareGlobalStep
