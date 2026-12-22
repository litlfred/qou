import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-!
# A single factor off the resonance does not contribute (bean `qou-ikc9`, brick B2)

In the off-resonance limit above `x = 1` the factor next to the resonance is at least
`c (1 - q)`. Its logarithm is then at most of size `|log c| + |log (1 - q)|`, and
`(1 - q) log (1 - q) → 0`, so the rescaled logarithm tends to `0`. This is the only
place where the distance `η` from the resonance is used.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-/

namespace QOU.Archimedean
open Filter Topology

/-- **B2.** For `c > 0`, `(1 - q) · log t → 0` as `q → 1⁻`, uniformly for
    `c (1 - q) ≤ t ≤ 1`. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
theorem rescaled_log_factor_small {c : ℝ} (hc : 0 < c) :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ q t : ℝ, 1 - δ < q → q < 1 → c * (1 - q) ≤ t → t ≤ 1 →
      |(1 - q) * Real.log t| < ε := by
  intro ε hε
  have hlim : Tendsto (fun u : ℝ => u * Real.log c + u * Real.log u) (𝓝 0) (𝓝 0) := by
    have h := ((continuous_id.mul continuous_const).add Real.continuous_mul_log).tendsto
      (0 : ℝ) (f := fun u : ℝ => u * Real.log c + u * Real.log u)
    simpa using h
  obtain ⟨δ, hδ, h⟩ := Metric.tendsto_nhds_nhds.1 hlim ε hε
  refine ⟨δ, hδ, fun q t h1 h2 ht ht1 => ?_⟩
  have hu : 0 < 1 - q := by linarith
  have h3 := @h (1 - q) (by rw [Real.dist_eq, sub_zero, abs_of_pos hu]; linarith)
  rw [Real.dist_eq, sub_zero] at h3
  have hpos : 0 < c * (1 - q) := mul_pos hc hu
  have h4 : Real.log c + Real.log (1 - q) ≤ Real.log t := by
    rw [← Real.log_mul hc.ne' hu.ne']; exact Real.log_le_log hpos ht
  have h5 : Real.log t ≤ 0 := Real.log_nonpos (hpos.le.trans ht) ht1
  have h6 := mul_le_mul_of_nonneg_left h4 hu.le
  rw [abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hu.le h5)]
  linarith [(abs_lt.1 h3).1]

end QOU.Archimedean
