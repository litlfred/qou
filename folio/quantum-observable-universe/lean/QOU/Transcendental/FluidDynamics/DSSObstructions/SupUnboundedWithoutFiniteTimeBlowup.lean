import QOU.Transcendental.FluidDynamics.DSSObstructions.DssL3NormNotTendstoAtTop
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# `DSSObstructions`, step 5 of 5: `sup_unbounded_without_finite_time_blowup`

Split from `QOU.Transcendental.FluidDynamics.DSSObstructions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sup_unbounded_without_finite_time_blowup
-/


namespace QOU.FluidDynamics.DSSObstructions


/-! ### L5 — `sup_{t ≥ 0}` unbounded is not finite-time blow-up -/

/-- **L5.** There is a continuous `Ω : ℝ → ℝ` that is unbounded on `[0, ∞)` yet
    bounded on every `[0, T]` (namely `Ω t = t`). So `sup_{t ≥ 0} Ω = +∞` does
    not imply blow-up at any finite time. -/
theorem sup_unbounded_without_finite_time_blowup :
    ∃ Ω : ℝ → ℝ, Continuous Ω ∧ ¬ BddAbove (Ω '' Set.Ici 0) ∧
      ∀ T : ℝ, BddAbove (Ω '' Set.Icc 0 T) := by
  refine ⟨id, continuous_id, ?_, fun T => ?_⟩
  · rw [Set.image_id]
    exact not_bddAbove_Ici 0
  · rw [Set.image_id]
    exact bddAbove_Icc


end QOU.FluidDynamics.DSSObstructions
