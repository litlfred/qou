import QOU.Transcendental.HyperbolicVolume.Straightening.GeodPtSmulH

set_option autoImplicit false

/-!
# Straightening of singular simplices: `continuous_geodPt`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `continuous_geodPt`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem continuous_geodPt {α : Type*} [TopologicalSpace α] {a b : α → H3} {s : α → unitInterval}
    (ha : Continuous a) (hb : Continuous b) (hs : Continuous s) :
    Continuous fun x => geodPt (a x) (b x) (s x) := by
  refine continuous_coords_ptOf (Y := fun x => geodV (a x) (b x) (s x)) ?_
    (fun x => Q_geodV_pos _ _ _)
    (fun x => (pos_of_Q_pos (causal_geodV _ _ _) (Q_geodV_pos _ _ _)).2)
  have hs' : Continuous fun x => ((s x : unitInterval) : ℝ) := continuous_subtype_val.comp hs
  exact ((continuous_const.sub hs').smul (continuous_hyp.comp ha)).add
    (hs'.smul (continuous_hyp.comp hb))

end QOU.HyperbolicVolume
