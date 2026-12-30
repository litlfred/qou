import QOU.Transcendental.MathlibExt.Polylog.Sign.ImPolylogPosOfNormLe

/-!
# `Sign`, step 5 of 23: `im_ramakrishnanL_pos`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 im_ramakrishnanL_pos
-/

namespace Polylog
open Complex

/-- `L_m(z) = ∑_{r<m} (-log|z|)^r / r! · Li_{m-r}(z)`. -/
noncomputable def ramakrishnanL (m : ℕ) (z : ℂ) : ℂ :=
  ∑ r ∈ Finset.range m, (((-Real.log ‖z‖) ^ r / (r.factorial : ℝ) : ℝ) : ℂ) * polylog (m - r) z

/-- `Im L_m(z) > 0` on the closed upper half disc, for `m ≥ 2`: every summand is non-negative. -/
theorem im_ramakrishnanL_pos {m : ℕ} (hm : 2 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) (him : 0 < z.im) :
    0 < (ramakrishnanL m z).im := by
  have hz0 : z ≠ 0 := by rintro rfl; simp at him
  have hl : 0 ≤ -Real.log ‖z‖ := neg_nonneg.mpr (Real.log_nonpos (norm_nonneg z) hz)
  rw [ramakrishnanL, im_sum]
  refine Finset.sum_pos' (fun r hr => ?_) ⟨0, Finset.mem_range.mpr (by omega), ?_⟩
  · rw [im_ofReal_mul]
    rcases hz.lt_or_eq with h | h
    · exact mul_nonneg (by positivity) (im_polylog_pos _ h him).le
    · rcases Nat.eq_zero_or_pos r with rfl | hr0
      · simpa using (im_polylog_pos_of_norm_le hm hz him).le
      · simp [h, hr0.ne']
  · simpa using im_polylog_pos_of_norm_le hm hz him

end Polylog
