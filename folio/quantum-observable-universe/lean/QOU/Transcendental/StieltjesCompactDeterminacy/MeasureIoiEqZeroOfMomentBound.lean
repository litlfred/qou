import QOU.Transcendental.StieltjesCompactDeterminacy.MeasureIciEqZeroOfMomentBound
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 3 of 10: `measure_Ioi_eq_zero_of_moment_bound`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 measure_Ioi_eq_zero_of_moment_bound
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- **Support bound from geometric moment growth.** If `μ` (finite) has
Stieltjes moments `M` with `M k ≤ C · R^k`, then `μ` puts no mass on
`(R, ∞)`. -/
theorem measure_Ioi_eq_zero_of_moment_bound {μ : Measure ℝ} [IsFiniteMeasure μ]
    {M : ℕ → ℝ} (h : HasStieltjesMoments μ M) {C R : ℝ} (hR : 0 ≤ R)
    (hM : ∀ k, M k ≤ C * R ^ k) : μ (Ioi R) = 0 := by
  have hU : Ioi R = ⋃ n : ℕ, Ici (R + 1 / ((n : ℝ) + 1)) := by
    ext x
    simp only [mem_Ioi, mem_iUnion, mem_Ici]
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hx)
      exact ⟨n, by linarith⟩
    · rintro ⟨n, hn⟩
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith
  rw [hU]
  refine measure_iUnion_null fun n => ?_
  apply measure_Ici_eq_zero_of_moment_bound h hR hM
  have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  linarith
end QOU.MathlibExt.StieltjesCompactDeterminacy
