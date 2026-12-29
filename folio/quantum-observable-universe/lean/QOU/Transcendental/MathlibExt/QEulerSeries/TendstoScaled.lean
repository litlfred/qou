import QOU.Transcendental.MathlibExt.QEulerSeries.SummableEulerTerm

/-!
# `QEulerSeries`, step 9 of 21: `tendsto_scaled`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 tendsto_scaled
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]
variable [CompleteSpace A]

/-- A series `S(w) = Σ cⁿ-scaled terms`, evaluated along `w = z qᴺ`, tends to its constant term. -/
theorem tendsto_scaled {q : A} (hq : ‖q‖ < 1) {a : ℕ → A} (ha : Summable fun n => ‖a n‖) :
    Tendsto (fun N : ℕ => ∑' n, (q ^ N) ^ n * a n) atTop (𝓝 (a 0)) := by
  obtain ⟨B, hB⟩ := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).norm.bddAbove_range
  have h := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
    (f := fun N n => (q ^ N) ^ n * a n) (g := fun n => if n = 0 then a 0 else 0) (ha.mul_left B) ?_ ?_
  · simpa using h
  · intro n
    rcases n with _ | n
    · simp
    · have h0 := ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).pow (n + 1)).mul_const (a (n + 1))
      simpa using h0
  · refine Eventually.of_forall fun N n => ?_
    try dsimp only
    rw [← pow_mul]
    exact (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (hB ⟨N * n, rfl⟩) (norm_nonneg _))

end MathlibExt.QEulerSeries
