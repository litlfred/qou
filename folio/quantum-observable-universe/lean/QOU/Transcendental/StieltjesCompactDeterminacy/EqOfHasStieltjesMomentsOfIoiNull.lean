import QOU.Transcendental.StieltjesCompactDeterminacy.StieltjesDeterminateOfBounded
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 9 of 10: `eq_of_hasStieltjesMoments_of_Ioi_null`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 eq_of_hasStieltjesMoments_of_Ioi_null
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- **Measure-level form.** If a probability measure `μ` has Stieltjes
moments `M` and carries no mass on `(R, ∞)` (`0 ≤ R`), then every
probability measure `ν` on `[0, ∞)` with the same moments equals `μ`. -/
theorem eq_of_hasStieltjesMoments_of_Ioi_null {μ ν : Measure ℝ}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] {M : ℕ → ℝ} {R : ℝ}
    (hR : 0 ≤ R) (hμ : HasStieltjesMoments μ M) (hμR : μ (Ioi R) = 0)
    (hν : HasStieltjesMoments ν M) : μ = ν := by
  have sμ := ae_mem_Icc_of_hasStieltjesMoments hμ hμR
  -- moments of μ are bounded by R^k
  have hM : ∀ k, M k ≤ 1 * R ^ k := by
    intro k
    rw [← (hμ.2 k).2, one_mul]
    have := norm_integral_le_of_norm_le_const (μ := μ) (f := fun s : ℝ => s ^ k)
      (C := R ^ k) (sμ.mono fun s hs => by
        rw [Real.norm_eq_abs, abs_pow, abs_of_nonneg hs.1]
        exact pow_le_pow_left₀ hs.1 hs.2 k)
    rw [measureReal_univ_eq_one, mul_one, Real.norm_eq_abs] at this
    exact le_trans (le_abs_self _) this
  exact stieltjesDeterminate_of_moment_bound hR hM μ ν inferInstance inferInstance hμ hν

end QOU.MathlibExt.StieltjesCompactDeterminacy
