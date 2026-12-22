import QOU.Transcendental.FluidDynamics.DSSObstructions.LerayEnstrophyBlowup
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# `DSSObstructions`, step 4 of 5: `dss_L3_norm_not_tendsto_atTop`

Split from `QOU.Transcendental.FluidDynamics.DSSObstructions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dss_L3_norm_not_tendsto_atTop
-/


namespace QOU.FluidDynamics.DSSObstructions


/-! ### L4 — the `L³` norm of a continuous DSS profile stays bounded -/

/-- **L4.** Let `N(s) = ‖V(·, s)‖_{L³}` be the `L³` norm of the rescaled
    profile; by scale invariance it equals `‖v(t)‖_{L³}` at `s = -log(T - t)`.
    If `N` is continuous and periodic with period `P ≠ 0`, then `‖v(t)‖_{L³}`
    does **not** tend to `+∞` as `t → T⁻`. Read with Seregin's `L³` blow-up
    theorem (cited, not formalised), no such DSS solution blows up at `T`. -/
theorem dss_L3_norm_not_tendsto_atTop {N : ℝ → ℝ} {P : ℝ} (hP : P ≠ 0)
    (hper : Function.Periodic N P) (hcont : Continuous N) (T : ℝ) :
    ¬ Filter.Tendsto (fun t => N (-Real.log (T - t)))
        (nhdsWithin T (Set.Iio T)) Filter.atTop := by
  intro htend
  obtain ⟨B, hB⟩ := (hper.compact_of_continuous hP hcont).bddAbove
  have hev := (Filter.tendsto_atTop.mp htend) (B + 1)
  obtain ⟨t, ht⟩ := hev.exists
  have : N (-Real.log (T - t)) ≤ B := hB ⟨_, rfl⟩
  linarith


end QOU.FluidDynamics.DSSObstructions
