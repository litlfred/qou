import QOU.Transcendental.StieltjesCompactDeterminacy.EqOfAeMemIccOfMomentsEq
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 6 of 10: `ae_mem_Icc_of_hasStieltjesMoments`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ae_mem_Icc_of_hasStieltjesMoments
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- If `μ` has Stieltjes moments and no mass right of `R`, it lives on
`[0, R]` almost everywhere. -/
lemma ae_mem_Icc_of_hasStieltjesMoments {μ : Measure ℝ} {M : ℕ → ℝ}
    (h : HasStieltjesMoments μ M) {R : ℝ} (hR : μ (Ioi R) = 0) :
    ∀ᵐ s ∂μ, s ∈ Icc 0 R := by
  have h2 : ∀ᵐ s ∂μ, s ≤ R := by
    rw [ae_iff]
    have : {a : ℝ | ¬ a ≤ R} = Ioi R := by ext a; simp
    rw [this]; exact hR
  filter_upwards [ae_nonneg_of_hasStieltjesMoments h, h2] with s h0 h1
  exact ⟨h0, h1⟩
end QOU.MathlibExt.StieltjesCompactDeterminacy
