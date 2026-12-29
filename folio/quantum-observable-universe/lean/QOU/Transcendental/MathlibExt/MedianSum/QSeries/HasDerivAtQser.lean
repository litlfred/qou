import QOU.Transcendental.MathlibExt.MedianSum.QSeries.QCoeffSummableQser

/-!
# The mean of the two ray integrals of a `q`-series: `hasDerivAt_qser`

A step of `QSeries`.

Archimedean step: T2 hasDerivAt_qser
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem hasDerivAt_qser {c : ℕ → ℂ} (hc : QCoeff c) (s : ℝ) {w : ℂ} (hw : 0 < w.im) :
    HasDerivAt (qser c s) (2 * Real.pi * I * qser c (s - 1) w) w := by
  have ho : IsOpen {z : ℂ | w.im / 2 < z.im} := isOpen_lt continuous_const continuous_im
  have hconv : Convex ℝ {z : ℂ | w.im / 2 < z.im} := convex_halfSpace_im_gt _
  have hmem : w ∈ {z : ℂ | w.im / 2 < z.im} := by simp only [mem_setOf_eq]; linarith
  have hs := ((hc.summable_pow (s - 1) (half_pos hw)).mul_left ‖2 * (Real.pi : ℂ) * I‖)
  have h := hasDerivAt_tsum_of_isPreconnected
    (g := fun (n : ℕ) z => c n * (n : ℂ) ^ (-(s : ℂ)) * exp (2 * Real.pi * I * n * z))
    (g' := fun (n : ℕ) z => 2 * Real.pi * I *
      (c n * (n : ℂ) ^ (-((s - 1 : ℝ) : ℂ)) * exp (2 * Real.pi * I * n * z)))
    hs ho hconv.isPreconnected (fun n z _ => ?_) (fun n z hz => ?_) hmem
    (hc.summable_qser s hw) hmem
  · rw [tsum_mul_left] at h
    exact h
  · have h1 : HasDerivAt (fun z : ℂ => exp (2 * Real.pi * I * n * z))
        (exp (2 * Real.pi * I * n * z) * (2 * Real.pi * I * n)) z := by
      simpa using ((hasDerivAt_id z).const_mul (2 * Real.pi * I * n)).cexp
    refine (h1.const_mul _).congr_deriv ?_
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [hc.zero]
    · have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
      have h2 : (n : ℂ) ^ (-((s - 1 : ℝ) : ℂ)) = (n : ℂ) ^ (-(s : ℂ)) * n := by
        rw [show -((s - 1 : ℝ) : ℂ) = -(s : ℂ) + 1 by push_cast; ring, cpow_add _ _ hn0, cpow_one]
      simp only [h2]; ring
  · rw [norm_mul, norm_mul _ (exp _), norm_qexp]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)) (norm_nonneg _)
    have : w.im / 2 < z.im := hz
    gcongr

end MathlibExt.MedianSum
