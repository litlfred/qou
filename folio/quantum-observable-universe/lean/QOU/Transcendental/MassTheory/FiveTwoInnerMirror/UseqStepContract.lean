import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.SProdNeZero

/-!
# `FiveTwoInnerMirror`, step 6 of 9: `Useq_step_contract`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T3 Useq_step_contract
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- `U_k = F(ζ^{k+1}) / Π_{k+1}`: the mirror of `Rseq`, read from `y = ζ` upward. -/
noncomputable def Useq (N k : ℕ) : ℂ := innerF N (zetaN N ^ (k + 1)) / sProd N (k + 1)

/-- One contracted mirror step, for `3(m+2) ≤ N`. -/
theorem Useq_step_contract {N m : ℕ} (hN : N ≠ 0) (hm : 3 * (m + 2) ≤ N) :
    ‖Useq N (m + 2) - Useq N (m + 1)‖
      ≤ 3 / 5 * ‖Useq N (m + 1) - Useq N m‖ + π / N * ‖Useq N (m + 1)‖ + 1 / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  -- `|1 − s^k| = |1 − p^k|`, `s = conj p`
  have hsub : ∀ {k : ℕ}, k ≤ 2 * N →
      ‖1 - sN N ^ k‖ = 2 * Real.sin ((k : ℝ) * π / ((2 * N : ℕ) : ℝ)) := fun hk => by
    rw [sN_eq_conj, ← map_pow, ← map_one (starRingEnd ℂ), ← map_sub, Complex.norm_conj,
      norm_one_sub_pN_pow hk]
  -- the mirror recurrence (`mirror_quot_rec`, Core) at `G_j = F(ζ^j)`, `Π_j`
  have hrec : (1 + sN N ^ (m + 2)) * (Useq N (m + 2) - Useq N (m + 1))
      = (1 - sN N ^ (m + 1)) * (Useq N (m + 1) - Useq N m)
        + (sN N ^ (m + 1) - sN N ^ (m + 2)) * Useq N (m + 1)
        - (1 / (N : ℂ) ^ 2) / sProd N (m + 2) := by
    have hyN : (zetaN N ^ (m + 1)) ^ N = 1 := by
      rw [← pow_mul, mul_comm, pow_mul, zetaN_pow_N hN, one_pow]
    have h := innerF_rec hN hyN
    rw [show zetaN N * zetaN N ^ (m + 1) = zetaN N ^ (m + 2) by ring,
      show zetaN N ^ 2 * zetaN N ^ (m + 1) = zetaN N ^ (m + 3) by ring] at h
    have hP := fun j (hj : 2 * j ≤ N + 2) => sProd_ne_zero hN (j := j) hj
    have hq : ∀ k, 2 * (k + 1) ≤ N + 2 →
        sProd N (k + 1) * Useq N k = innerF N (zetaN N ^ (k + 1)) := fun k hk => by
      rw [Useq, mul_div_cancel₀ _ (hP (k + 1) hk)]
    have e3 : sProd N (m + 3) = sProd N (m + 2) * (1 + sN N ^ (m + 2)) :=
      QOU.Core.geomPoch_add_succ (sN N) (by omega)
    refine mirror_quot_rec (G2 := innerF N (zetaN N ^ (m + 2))) (c := 1 / (N : ℂ) ^ 2)
      (P1 := sProd N (m + 1)) (P2 := sProd N (m + 2))
      (by rw [← pow_mul, mul_comm, pow_mul, sN_sq]) (by rw [h]; ring)
      (QOU.Core.geomPoch_add_succ (sN N) (by omega)) (hq m (by omega)) (hq (m + 1) (by omega)) ?_
      (d := (1 / (N : ℂ) ^ 2) / sProd N (m + 2)) ?_ (hP (m + 2) (by omega))
    · rw [← e3]; exact hq (m + 2) (by omega)
    · rw [mul_div_cancel₀ _ (hP (m + 2) (by omega))]
  have hc : ‖1 + sN N ^ (m + 2)‖ = 2 * Real.cos (((m + 2 : ℕ) : ℝ) * π / (2 * N)) :=
    norm_one_add_sN_pow hN (by omega)
  have h3 : 3 * ((m + 2 : ℕ) : ℝ) ≤ N := by exact_mod_cast hm
  have hθ : ((m + 2 : ℕ) : ℝ) * π / (2 * N) ≤ π / 6 := by
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hθ0 : 0 ≤ ((m + 2 : ℕ) : ℝ) * π / (2 * N) := by positivity
  have hcos : Real.sqrt 3 / 2 ≤ Real.cos (((m + 2 : ℕ) : ℝ) * π / (2 * N)) := by
    rw [← Real.cos_pi_div_six]
    exact Real.cos_le_cos_of_nonneg_of_le_pi hθ0 (by linarith) hθ
  have hs3 : (5 : ℝ) / 3 ≤ Real.sqrt 3 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have hc1 : 1 ≤ ‖1 + sN N ^ (m + 2)‖ := by rw [hc]; nlinarith
  have ha : ‖1 - sN N ^ (m + 1)‖ ≤ 3 / 5 * ‖1 + sN N ^ (m + 2)‖ := by
    rw [hsub (by omega), hc]
    have hx : ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) ≤ π / 6 := by
      push_cast; rw [div_le_iff₀ (by positivity)]; push_cast at h3; nlinarith
    have hx0 : 0 ≤ ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) := by positivity
    have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hx
    rw [Real.sin_pi_div_six] at this
    nlinarith
  have hb : ‖sN N ^ (m + 1) - sN N ^ (m + 2)‖ ≤ π / N * ‖1 + sN N ^ (m + 2)‖ := by
    have : sN N ^ (m + 1) - sN N ^ (m + 2) = sN N ^ (m + 1) * (1 - sN N ^ 1) := by ring
    rw [this, norm_mul, sN_eq_conj, ← map_pow, Complex.norm_conj, norm_pN_pow, one_mul, ← sN_eq_conj, hsub (by omega)]
    have hs := Real.sin_le (show 0 ≤ ((1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) by positivity)
    have : 2 * (((1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ)) = π / N := by push_cast; field_simp
    nlinarith [mul_le_mul_of_nonneg_left hc1 (show 0 ≤ π / N by positivity)]
  have hP : ‖(1 / (N : ℂ) ^ 2) / sProd N (m + 2)‖ ≤ 1 / (N : ℝ) ^ 2 := by
    have h1 := one_le_norm_sProd hN (m + 2) (by omega)
    rw [norm_div, div_le_iff₀ (by linarith)]
    have : ‖(1 : ℂ) / (N : ℂ) ^ 2‖ = 1 / (N : ℝ) ^ 2 := by
      rw [norm_div, norm_one, norm_pow, Complex.norm_natCast]
    rw [this]
    have : 0 ≤ 1 / (N : ℝ) ^ 2 := by positivity
    nlinarith
  have := step_of_rec hrec ha hb hc1
  linarith

end QOU.Knot.FiveTwoHorn
