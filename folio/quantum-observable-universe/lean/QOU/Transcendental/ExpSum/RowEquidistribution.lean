import QOU.Transcendental.ExpSum.VanDerCorput
import QOU.Transcendental.ExpSum.BernoulliTruncation

/-!
# Weighted equidistribution of a row

If the second differences of `u` lie in `[λ, Kλ]` and the weights `w` are nonincreasing in `[0, W]`,
then `|∑_{m<N} w_m P₂(u_m)| ≤ 10 W (H+1)(K N √λ + 1/√λ) + 2 N W/(π²(H+1))` for every `H`.

Truncate `P₂` to its first `H` cosines, bound each `∑ w_m e(n u_m)` by Abel's inequality and the
van der Corput test applied to `n·u`, and pay `2/(π²(H+1))` per term for the truncation.

Archimedean step: T3 row_P2
-/

open Real Finset QOU.ExpSum QOU.EulerMaclaurin

namespace QOU.RowSum



set_option maxHeartbeats 4000000 in
/-- **Weighted equidistribution of a row.** Second differences of `u` in `[λ, Kλ]`, weights
nonincreasing in `[0, W]`: the `P₂`-weighted sum is small. -/
theorem row_P2 (u w : ℕ → ℝ) (N H : ℕ) (lam K W : ℝ) (hl : 0 < lam) (hK : 1 ≤ K) (hpos : 0 < N)
    (hD : ∀ n, n + 1 < N → lam ≤ (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) ∧
      (u (n + 2) - u (n + 1)) - (u (n + 1) - u n) ≤ K * lam)
    (hw0 : ∀ m < N, 0 ≤ w m) (hanti : ∀ m, m + 1 < N → w (m + 1) ≤ w m) (hW : w 0 ≤ W) :
    |∑ m ∈ range N, w m * Pk 2 (u m)| ≤
      10 * W * (H + 1) * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) +
        2 * N * W / (π ^ 2 * (H + 1)) := by
  have e_re : ∀ (x : ℝ), (e x).re = Real.cos (2 * π * x) := by
    intro x
    rw [e, Complex.exp_re]
    have h1 : (2 * (π : ℂ) * x * Complex.I).re = 0 := by simp
    have h2 : (2 * (π : ℂ) * x * Complex.I).im = 2 * π * x := by simp
    rw [h1, h2, Real.exp_zero, one_mul]
  have abel_weighted : ∀ (w : ℕ → ℝ) (z : ℕ → ℂ) (N : ℕ) (hpos : 0 < N) (B : ℝ) (hw0 : ∀ m < N, 0 ≤ w m) (hanti : ∀ m, m + 1 < N → w (m + 1) ≤ w m) (hS : ∀ k ≤ N, ‖∑ m ∈ range k, z m‖ ≤ B), ‖∑ m ∈ range N, (w m : ℂ) * z m‖ ≤ w 0 * B := by
    intro w z N hpos B hw0 hanti hS
    have hB : 0 ≤ B := le_trans (norm_nonneg _) (hS 0 (Nat.zero_le _))
    have e1 : ∑ m ∈ range N, (w m : ℂ) * z m = ∑ m ∈ range N, (w m : ℂ) • z m := by
      simp [smul_eq_mul]
    rw [e1, sum_range_by_parts]
    refine (norm_sub_le _ _).trans ?_
    have h1 : ‖(w (N - 1) : ℂ) • ∑ m ∈ range N, z m‖ ≤ w (N - 1) * B := by
      rw [norm_smul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hw0 _ (by omega))]
      exact mul_le_mul_of_nonneg_left (hS N le_rfl) (hw0 _ (by omega))
    have h2 : ‖∑ i ∈ range (N - 1), ((w (i + 1) : ℂ) - w i) • ∑ m ∈ range (i + 1), z m‖ ≤
        ∑ i ∈ range (N - 1), (w i - w (i + 1)) * B := by
      refine (norm_sum_le _ _).trans (sum_le_sum fun i hi => ?_)
      have hi' := mem_range.mp hi
      rw [norm_smul, show ((w (i + 1) : ℂ) - w i) = ((w (i + 1) - w i : ℝ) : ℂ) by push_cast; ring,
        Complex.norm_real, Real.norm_eq_abs, abs_of_nonpos (by linarith [hanti i (by omega)])]
      have := hS (i + 1) (by omega)
      nlinarith [hanti i (by omega)]
    have htel : ∑ i ∈ range (N - 1), (w i - w (i + 1)) * B = (w 0 - w (N - 1)) * B := by
      rw [← sum_mul]; congr 1
      have := sum_range_sub' w (N - 1)
      rw [this]
    linarith
  have hπ : 0 < π ^ 2 := by positivity
  have hsq : 0 < Real.sqrt lam := Real.sqrt_pos.2 hl
  have hwle : ∀ m < N, w m ≤ W := by
    intro m hm
    induction m with
    | zero => exact hW
    | succ m ih => exact (hanti m hm).trans (ih (by omega))
  have hW0 : 0 ≤ W := (hw0 0 hpos).trans hW
  set T : ℝ → ℝ := fun t => (1 / π ^ 2) * ∑ n ∈ range (H + 1),
    1 / (n : ℝ) ^ 2 * Real.cos (2 * π * n * t) with hT
  have hsplit : ∑ m ∈ range N, w m * Pk 2 (u m) =
      ∑ m ∈ range N, w m * T (u m) + ∑ m ∈ range N, w m * (Pk 2 (u m) - T (u m)) := by
    rw [← sum_add_distrib]; congr 1; ext m; ring
  rw [hsplit]
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · -- the trigonometric polynomial part
    have hswap : ∑ m ∈ range N, w m * T (u m) = (1 / π ^ 2) * ∑ n ∈ range (H + 1),
        1 / (n : ℝ) ^ 2 * ∑ m ∈ range N, w m * Real.cos (2 * π * n * u m) := by
      simp only [hT, mul_sum]; rw [sum_comm]; congr 1; ext n; congr 1; ext m; ring
    rw [hswap, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 1 / π ^ 2)]
    have hterm : ∀ n ∈ range (H + 1), |1 / (n : ℝ) ^ 2 * ∑ m ∈ range N,
        w m * Real.cos (2 * π * n * u m)| ≤ 10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by
      intro n _
      rcases Nat.eq_zero_or_pos n with h0 | hn
      · subst h0; simp; positivity
      have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have hnl : 0 < (n : ℝ) * lam := by positivity
      have hS : ∀ k ≤ N, ‖∑ m ∈ range k, e ((n : ℝ) * u m)‖ ≤
          10 * (K * N * Real.sqrt (n * lam) + 1 / Real.sqrt (n * lam)) := by
        intro k hk
        have := vdc2_seq (fun m => (n : ℝ) * u m) k ((n : ℝ) * lam) K hnl hK (fun j hj => by
          have h := hD j (by omega)
          constructor <;> nlinarith [h.1, h.2])
        refine this.trans ?_
        have : (k : ℝ) ≤ N := by exact_mod_cast hk
        have : 0 ≤ Real.sqrt (n * lam) := Real.sqrt_nonneg _
        gcongr
      have hab := abel_weighted w (fun m => e ((n : ℝ) * u m)) N hpos _ hw0 hanti hS
      have hre : ∑ m ∈ range N, w m * Real.cos (2 * π * n * u m) =
          (∑ m ∈ range N, (w m : ℂ) * e ((n : ℝ) * u m)).re := by
        rw [Complex.re_sum]; congr 1; ext m
        rw [Complex.re_ofReal_mul, e_re]; ring_nf
      rw [hre, abs_mul]
      have h1 := (Complex.abs_re_le_norm _).trans hab
      have hsn : Real.sqrt (n * lam) = Real.sqrt n * Real.sqrt lam := Real.sqrt_mul (by positivity) _
      have hsn1 : 1 ≤ Real.sqrt n := by rw [Real.one_le_sqrt]; exact hn1
      have hsn2 : Real.sqrt n ≤ (n : ℝ) ^ 2 := by
        rw [Real.sqrt_le_left (by positivity)]
        have h3 : (1 : ℝ) ≤ (n : ℝ) ^ 3 := one_le_pow₀ hn1
        nlinarith
      rw [abs_of_pos (by positivity : (0 : ℝ) < 1 / (n : ℝ) ^ 2)]
      have hn2 : 1 ≤ (n : ℝ) ^ 2 := by nlinarith
      calc 1 / (n : ℝ) ^ 2 * |(∑ m ∈ range N, (w m : ℂ) * e ((n : ℝ) * u m)).re|
          ≤ 1 / (n : ℝ) ^ 2 * (w 0 * (10 * (K * N * Real.sqrt (n * lam) +
              1 / Real.sqrt (n * lam)))) := by gcongr
        _ ≤ 10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by
          rw [hsn]
          have hA : 1 / (n : ℝ) ^ 2 * (K * N * (Real.sqrt n * Real.sqrt lam)) ≤
              K * N * Real.sqrt lam := by
            rw [show 1 / (n : ℝ) ^ 2 * (K * N * (Real.sqrt n * Real.sqrt lam)) =
              K * N * Real.sqrt lam * (Real.sqrt n / (n : ℝ) ^ 2) by field_simp]
            have : Real.sqrt n / (n : ℝ) ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; exact hsn2
            have : 0 ≤ K * N * Real.sqrt lam := by positivity
            nlinarith
          have hB : 1 / (n : ℝ) ^ 2 * (1 / (Real.sqrt n * Real.sqrt lam)) ≤ 1 / Real.sqrt lam := by
            rw [show 1 / (n : ℝ) ^ 2 * (1 / (Real.sqrt n * Real.sqrt lam)) =
              (1 / Real.sqrt lam) * (1 / ((n : ℝ) ^ 2 * Real.sqrt n)) by field_simp]
            have : 1 / ((n : ℝ) ^ 2 * Real.sqrt n) ≤ 1 := by
              rw [div_le_one (by positivity)]; nlinarith
            have : 0 ≤ 1 / Real.sqrt lam := by positivity
            nlinarith
          have hpos' : 0 ≤ w 0 := hw0 0 hpos
          calc 1 / (n : ℝ) ^ 2 * (w 0 * (10 * (K * N * (Real.sqrt n * Real.sqrt lam) +
                1 / (Real.sqrt n * Real.sqrt lam))))
              = 10 * w 0 * (1 / (n : ℝ) ^ 2 * (K * N * (Real.sqrt n * Real.sqrt lam)) +
                1 / (n : ℝ) ^ 2 * (1 / (Real.sqrt n * Real.sqrt lam))) := by ring
            _ ≤ 10 * w 0 * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by
                gcongr
            _ ≤ 10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by gcongr
    calc 1 / π ^ 2 * |∑ n ∈ range (H + 1), 1 / (n : ℝ) ^ 2 * ∑ m ∈ range N,
          w m * Real.cos (2 * π * n * u m)|
        ≤ 1 / π ^ 2 * ∑ n ∈ range (H + 1), 10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by
          gcongr; exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum hterm)
      _ ≤ 10 * W * (H + 1) * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by
          rw [sum_const, card_range, nsmul_eq_mul]
          have : 1 / π ^ 2 ≤ 1 := by
            rw [div_le_one hπ]; nlinarith [Real.two_le_pi]
          have : 0 ≤ ((H + 1 : ℕ) : ℝ) * (10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam)) := by
            positivity
          push_cast at this ⊢
          calc 1 / π ^ 2 * (((H : ℝ) + 1) * (10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam)))
              ≤ 1 * (((H : ℝ) + 1) * (10 * W * (K * N * Real.sqrt lam + 1 / Real.sqrt lam))) := by
                gcongr
            _ = 10 * W * ((H : ℝ) + 1) * (K * N * Real.sqrt lam + 1 / Real.sqrt lam) := by ring
  · -- the truncation error
    refine (abs_sum_le_sum_abs _ _).trans ?_
    calc ∑ m ∈ range N, |w m * (Pk 2 (u m) - T (u m))|
        ≤ ∑ m ∈ range N, W * (2 / (π ^ 2 * (H + 1))) := by
          refine sum_le_sum fun m hm => ?_
          have hm' := mem_range.mp hm
          rw [abs_mul, abs_of_nonneg (hw0 m hm')]
          exact mul_le_mul (hwle m hm') (P2_trunc (u m) H) (abs_nonneg _) hW0
      _ = 2 * N * W / (π ^ 2 * (H + 1)) := by
          rw [sum_const, card_range, nsmul_eq_mul]; field_simp

end QOU.RowSum
