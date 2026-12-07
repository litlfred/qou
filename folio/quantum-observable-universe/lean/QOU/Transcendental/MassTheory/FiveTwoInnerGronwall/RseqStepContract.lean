import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.HornLawFirstHalf

/-!
# `FiveTwoInnerGronwall`, step 10 of 11: `Rseq_step_contract`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T3 Rseq_step_contract
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- One contracted step, for `3(m+2) ≤ N`. -/
theorem Rseq_step_contract {N m : ℕ} (hN : N ≠ 0) (hm : 3 * (m + 2) ≤ N) :
    ‖Rseq N (m + 2) - Rseq N (m + 1)‖
      ≤ 3 / 5 * ‖Rseq N (m + 1) - Rseq N m‖ + π / N * ‖Rseq N (m + 1)‖
        + sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  set c := 1 + pN N ^ (m + 2)
  have hc : ‖c‖ = 2 * Real.cos (((m + 2 : ℕ) : ℝ) * π / (2 * N)) :=
    norm_one_add_pN_pow hN (by omega)
  have h3 : 3 * ((m + 2 : ℕ) : ℝ) ≤ N := by exact_mod_cast hm
  have hθ : ((m + 2 : ℕ) : ℝ) * π / (2 * N) ≤ π / 6 := by
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hθ0 : 0 ≤ ((m + 2 : ℕ) : ℝ) * π / (2 * N) := by positivity
  have hcos : Real.sqrt 3 / 2 ≤ Real.cos (((m + 2 : ℕ) : ℝ) * π / (2 * N)) := by
    rw [← Real.cos_pi_div_six]
    exact Real.cos_le_cos_of_nonneg_of_le_pi hθ0 (by linarith) hθ
  have hs3 : (5 : ℝ) / 3 ≤ Real.sqrt 3 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have hc1 : 1 ≤ ‖c‖ := by rw [hc]; nlinarith
  have ha : ‖1 - pN N ^ (m + 1)‖ ≤ 3 / 5 * ‖c‖ := by
    rw [norm_one_sub_pN_pow (by omega), hc]
    have hx : ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) ≤ π / 6 := by
      push_cast; rw [div_le_iff₀ (by positivity)]; push_cast at h3; nlinarith
    have hx0 : 0 ≤ ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) := by positivity
    have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hx
    rw [Real.sin_pi_div_six] at this
    nlinarith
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
      ≤ ‖c‖ * (3 / 5 * ‖Rseq N (m + 1) - Rseq N m‖ + π / N * ‖Rseq N (m + 1)‖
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
      _ ≤ 3 / 5 * ‖c‖ * ‖Rseq N (m + 1) - Rseq N m‖ + π / N * ‖c‖ * ‖Rseq N (m + 1)‖
          + ‖c‖ * (sinProd (2 * N) (m + 1) / (N : ℝ) ^ 2) := by
            rw [hP]
            gcongr
            nlinarith
      _ = _ := by ring
  exact le_of_mul_le_mul_left hmain hcpos

end QOU.Knot.FiveTwoHorn
