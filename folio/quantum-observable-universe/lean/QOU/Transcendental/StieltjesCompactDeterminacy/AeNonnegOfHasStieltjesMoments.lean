import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 1 of 10: `ae_nonneg_of_hasStieltjesMoments`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ae_nonneg_of_hasStieltjesMoments
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy

open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- A Stieltjes-moment measure is a.e. nonnegative. -/
lemma ae_nonneg_of_hasStieltjesMoments {μ : Measure ℝ} {M : ℕ → ℝ}
    (h : HasStieltjesMoments μ M) : ∀ᵐ s ∂μ, 0 ≤ s := by
  rw [ae_iff]
  have : {a : ℝ | ¬ 0 ≤ a} = Iio 0 := by ext a; simp
  rw [this]; exact h.1
end QOU.MathlibExt.StieltjesCompactDeterminacy
