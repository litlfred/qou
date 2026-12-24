import QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude.CosRatioLeOne
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Tactic

/-!
# `Stokes3LargeOrderAmplitude`, step 4 of 5: `action_recip_tendsto`

Split from `QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 action_recip_tendsto
-/


namespace QOU.QBeta.Stokes3LargeOrderAmplitude

open Filter Topology


/-- **Conditional consequence (proved from the carrier).** If the resurgent
action holds, the reciprocal ratio `κ_{n+1}/(n·κ_n)` converges to `A⁻¹`. This
inverts the action limit — a genuine derivation of a *new* limit from the class
field (not a restatement), so the carrier is non-degenerate (§3b-cond item 5). -/
theorem action_recip_tendsto (κ : ℕ → ℝ) (A : ℝ)
    [inst : GeometricKappaAction κ A] :
    Tendsto (fun n : ℕ => κ (n + 1) / ((n : ℝ) * κ n)) atTop (𝓝 A⁻¹) := by
  have h := inst.action_limit.inv₀ (ne_of_gt inst.hA)
  exact h.congr (fun n => inv_div ((n : ℝ) * κ n) (κ (n + 1)))


end QOU.QBeta.Stokes3LargeOrderAmplitude
