import QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Tactic

/-!
# `Stokes3LargeOrderAmplitude`, step 2 of 5: `cos_envelope`

Split from `QOU.Transcendental.Nuclear.Stokes3LargeOrderAmplitude` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_envelope
-/


namespace QOU.QBeta.Stokes3LargeOrderAmplitude

open Filter Topology


/-! ## Provable layer 2 — the conjugate-pair envelope (the ruled-out case) -/

/-- **Conjugate-pair envelope bound.** A single conjugate-pair contribution
`A_amp · cos(θ n)` (`A_amp ≥ 0`) never exceeds its envelope `A_amp`. Had the `4₁`
leading singularity been a genuine `±𝔙` pair, such a term would make the
amplitude oscillate; the 12-order data instead shows a single real singularity
(monotone `A_n`), so this documents the alternative the probe **ruled out**. -/
theorem cos_envelope (A_amp : ℝ) (hA : 0 ≤ A_amp) (θ : ℕ → ℝ) (n : ℕ) :
    |A_amp * Real.cos (θ n)| ≤ A_amp := by
  rw [abs_mul, abs_of_nonneg hA]
  have hc : |Real.cos (θ n)| ≤ 1 := Real.abs_cos_le_one _
  nlinarith [hc, hA, abs_nonneg (Real.cos (θ n))]


end QOU.QBeta.Stokes3LargeOrderAmplitude
