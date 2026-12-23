import QOU.Transcendental.MathlibExt.QEulerSeries.SummableEulerTerm

/-!
# `QEulerSeries`, step 9 of 21: `tendsto_scaled`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tendsto_scaled
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]
variable [CompleteSpace 𝕜]

/-- A series `S(w) = Σ cⁿ-scaled terms`, evaluated along `w = z qᴺ`, tends to its constant term. -/
theorem tendsto_scaled {q : 𝕜} (hq : ‖q‖ < 1) {a : ℕ → 𝕜} (ha : Summable fun n => ‖a n‖) :
    Tendsto (fun N : ℕ => ∑' n, (q ^ N) ^ n * a n) atTop (𝓝 (a 0)) := by
  have h := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
    (f := fun N n => (q ^ N) ^ n * a n) (g := fun n => if n = 0 then a 0 else 0) ha ?_ ?_
  · simpa using h
  · intro n
    rcases n with _ | n
    · simp
    · have h0 := ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).pow (n + 1)).mul_const (a (n + 1))
      simpa using h0
  · refine Eventually.of_forall fun N n => ?_
    rw [norm_mul, norm_pow, norm_pow]
    exact mul_le_of_le_one_left (norm_nonneg _)
      (pow_le_one₀ (by positivity) (pow_le_one₀ (norm_nonneg q) hq.le))

end MathlibExt.QEulerSeries
