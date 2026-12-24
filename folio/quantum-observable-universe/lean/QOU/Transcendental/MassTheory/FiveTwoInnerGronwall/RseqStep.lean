import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.RseqRec

/-!
# `FiveTwoInnerGronwall`, step 8 of 11: `Rseq_step`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T3 Rseq_step
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- One step of the neutral recurrence in norm, for `2(m+2) ≤ N`. -/
theorem Rseq_step {N m : ℕ} (hN : N ≠ 0) (hm : 2 * (m + 2) ≤ N) :
    ‖Rseq N (m + 2) - Rseq N (m + 1)‖
      ≤ ‖Rseq N (m + 1) - Rseq N m‖ + Real.sqrt (π / N) ^ 2 * ‖Rseq N (m + 1)‖
        + sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  rw [Real.sq_sqrt (by positivity)]
  set c := 1 + pN N ^ (m + 2)
  have hc : ‖c‖ = 2 * Real.cos (((m + 2 : ℕ) : ℝ) * π / (2 * N)) :=
    norm_one_add_pN_pow hN (by omega)
  have hθ : ((m + 2 : ℕ) : ℝ) * π / (2 * N) ≤ π / 4 := by
    have : 2 * ((m + 2 : ℕ) : ℝ) ≤ N := by exact_mod_cast hm
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hθ0 : 0 ≤ ((m + 2 : ℕ) : ℝ) * π / (2 * N) := by positivity
  have hcos : 1 / 2 ≤ Real.cos (((m + 2 : ℕ) : ℝ) * π / (2 * N)) := by
    rw [← Real.cos_pi_div_three]
    exact Real.cos_le_cos_of_nonneg_of_le_pi hθ0 (by linarith) (by linarith)
  have hc1 : 1 ≤ ‖c‖ := by rw [hc]; linarith
  -- the three coefficients
  have ha : ‖1 - pN N ^ (m + 1)‖ ≤ ‖c‖ := by
    rw [norm_one_sub_pN_pow (by omega), hc, ← Real.sin_pi_div_two_sub]
    have hx : ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) ≤ π / 2 - ((m + 2 : ℕ) : ℝ) * π / (2 * N) := by
      have : 2 * ((m + 2 : ℕ) : ℝ) ≤ N := by exact_mod_cast hm
      push_cast
      rw [show π / 2 - ((m : ℝ) + 2) * π / (2 * N) = (N - (m + 2)) * π / (2 * N) by field_simp]
      apply div_le_div_of_nonneg_right _ (by positivity)
      have h3 : (0 : ℝ) ≤ N - (m + 2) - (m + 1) := by push_cast at this; linarith
      nlinarith [mul_nonneg h3 hpi.le]
    have hx0 : 0 ≤ ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) := by positivity
    have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hx
    linarith
  have hb : ‖pN N ^ (m + 1) - pN N ^ (m + 2)‖ ≤ π / N * ‖c‖ := by
    have : pN N ^ (m + 1) - pN N ^ (m + 2) = pN N ^ (m + 1) * (1 - pN N ^ 1) := by ring
    rw [this, norm_mul, norm_pN_pow, one_mul, norm_one_sub_pN_pow (by omega)]
    have hs := Real.sin_le (show 0 ≤ ((1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) by positivity)
    have : 2 * (((1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ)) = π / N := by push_cast; field_simp
    nlinarith [mul_le_mul_of_nonneg_left hc1 (show 0 ≤ π / N by positivity)]
  have hP : ‖pPoch N (m + 1) / (N : ℂ) ^ 2‖ = sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2 := by
    rw [norm_div, norm_pPoch (by omega), norm_pow, Complex.norm_natCast]
  have hrec := Rseq_rec (m := m) hN
  have hcpos : 0 < ‖c‖ := by linarith
  have hmain : ‖c‖ * ‖Rseq N (m + 2) - Rseq N (m + 1)‖
      ≤ ‖c‖ * (‖Rseq N (m + 1) - Rseq N m‖ + π / N * ‖Rseq N (m + 1)‖
        + sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2) := by
    rw [← norm_mul, hrec]
    have hS : 0 ≤ sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2 := by
      rw [← hP]; exact norm_nonneg _
    calc ‖(1 - pN N ^ (m + 1)) * (Rseq N (m + 1) - Rseq N m)
          + (pN N ^ (m + 1) - pN N ^ (m + 2)) * Rseq N (m + 1) - pPoch N (m + 1) / (N : ℂ) ^ 2‖
        ≤ ‖1 - pN N ^ (m + 1)‖ * ‖Rseq N (m + 1) - Rseq N m‖
          + ‖pN N ^ (m + 1) - pN N ^ (m + 2)‖ * ‖Rseq N (m + 1)‖
          + ‖pPoch N (m + 1) / (N : ℂ) ^ 2‖ := by
            refine le_trans (norm_sub_le _ _) ?_
            gcongr
            refine le_trans (norm_add_le _ _) ?_
            rw [norm_mul, norm_mul]
      _ ≤ ‖c‖ * ‖Rseq N (m + 1) - Rseq N m‖ + π / N * ‖c‖ * ‖Rseq N (m + 1)‖
          + ‖c‖ * (sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2) := by
            rw [hP]
            gcongr
            nlinarith
      _ = _ := by ring
  exact le_of_mul_le_mul_left hmain hcpos

end QOU.Knot.FiveTwoHorn
