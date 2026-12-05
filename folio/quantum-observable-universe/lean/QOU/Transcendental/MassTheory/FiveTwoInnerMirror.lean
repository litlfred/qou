/-
  5₂ INNER SUM, MIRROR HALF — the horn law near y = 1 from the single value F(ζ).

  With G_j = F(ζ^j) the cyclic recurrence reads G_{j+2} = 2G_{j+1} − (1 − ζ^j)G_j − 1/N², and
  its y = 1 instance gives G_2 = 2G_1 − 1/N² (`innerF_zeta_sq`). With s = e^{iπ/N} (s² = ζ) and
  Π_j = ∏_{1≤m<j}(1 + s^m), the quotient U_k = G_{k+1}/Π_{k+1} obeys (`Useq_rec`)

      (1 + s^{m+2})(U_{m+2} − U_{m+1}) = (1 − s^{m+1})(U_{m+1} − U_m) + (s^{m+1} − s^{m+2})U_{m+1} − N⁻²/Π_{m+2},

  the mirror of `Rseq_rec`. `horn_law_mirror_const_loss`: for 3(n+1) ≤ N,
  |F(ζ^{n+2})| ≤ |Π_{n+2}|·e^{5π/6}(|U₁| + (3/2)|U₁ − U₀| + (5/2)n/N²), U₀ = F(ζ),
  U₁ = (2F(ζ) − N⁻²)/(1 + s). Since ∏_{k≤N−j} 2 sin(πk/2N) = √N/|Π_j|, this is the horn law at
  i = N − j ≥ 2N/3. Together with `horn_law_const_loss` (i ≤ N/3) both ends are covered with
  constant loss, and only the boundary values F(1), F(ζ) remain.
-/
import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- Generic contracted step: from `c·D = a·D' + b·R' − P` with `‖a‖ ≤ κ‖c‖`,
`‖b‖ ≤ ε‖c‖`, `1 ≤ ‖c‖`, get `‖D‖ ≤ κ‖D'‖ + ε‖R'‖ + ‖P‖`. -/
theorem step_of_rec {c a b P D D' R' : ℂ} {κ e : ℝ}
    (hrec : c * D = a * D' + b * R' - P) (ha : ‖a‖ ≤ κ * ‖c‖) (hb : ‖b‖ ≤ e * ‖c‖)
    (hc : 1 ≤ ‖c‖) :
    ‖D‖ ≤ κ * ‖D'‖ + e * ‖R'‖ + ‖P‖ := by
  have hcpos : 0 < ‖c‖ := by linarith
  have h : ‖c‖ * ‖D‖ ≤ ‖c‖ * (κ * ‖D'‖ + e * ‖R'‖ + ‖P‖) := by
    rw [← norm_mul, hrec]
    calc ‖a * D' + b * R' - P‖ ≤ ‖a‖ * ‖D'‖ + ‖b‖ * ‖R'‖ + ‖P‖ := by
          refine le_trans (norm_sub_le _ _) ?_
          gcongr
          refine le_trans (norm_add_le _ _) ?_
          rw [norm_mul, norm_mul]
      _ ≤ κ * ‖c‖ * ‖D'‖ + e * ‖c‖ * ‖R'‖ + ‖c‖ * ‖P‖ := by
          gcongr
          nlinarith [norm_nonneg P]
      _ = _ := by ring
  exact le_of_mul_le_mul_left h hcpos

/-! ## The mirror half: `s = e^{iπ/N}`, `s² = ζ`, running up from `y = ζ` -/

noncomputable def sN (N : ℕ) : ℂ := Complex.exp (((π / N) : ℝ) * Complex.I)

theorem sN_pow (N k : ℕ) : sN N ^ k = Complex.exp ((((k : ℝ) * π / N : ℝ) : ℂ) * Complex.I) := by
  rw [sN, ← Complex.exp_nat_mul]; congr 1; push_cast; ring

theorem sN_sq (N : ℕ) : sN N ^ 2 = zetaN N := by
  rw [sN_pow, zetaN]; congr 1; push_cast; ring

theorem norm_sN_pow (N k : ℕ) : ‖sN N ^ k‖ = 1 := by
  rw [sN_pow]; exact Complex.norm_exp_ofReal_mul_I _

theorem norm_one_sub_sN_pow {N k : ℕ} (hk : k ≤ 2 * N) :
    ‖1 - sN N ^ k‖ = 2 * Real.sin ((k : ℝ) * π / ((2 * N : ℕ) : ℝ)) := by
  rw [sN_pow, QOU.Knot.norm_one_sub_exp_ofReal_mul_I]
  rcases Nat.eq_zero_or_pos N with h | h
  · subst h; simp
  have hNR : (0 : ℝ) < N := by exact_mod_cast h
  have hx : (k : ℝ) * π / N / 2 = (k : ℝ) * π / ((2 * N : ℕ) : ℝ) := by
    push_cast; field_simp
  rw [hx, abs_of_nonneg]
  apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
  have hk' : (k : ℝ) ≤ 2 * N := by exact_mod_cast hk
  rw [div_le_iff₀ (by push_cast; positivity)]; push_cast; nlinarith [Real.pi_pos]

theorem norm_one_add_sN_pow {N k : ℕ} (hN : N ≠ 0) (hk : k ≤ N) :
    ‖1 + sN N ^ k‖ = 2 * Real.cos ((k : ℝ) * π / (2 * N)) := by
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have h1 : 1 + sN N ^ k = 1 - Complex.exp ((((k : ℝ) * π / N + π : ℝ) : ℂ) * Complex.I) := by
    rw [sN_pow]
    have : Complex.exp ((((k : ℝ) * π / N + π : ℝ) : ℂ) * Complex.I)
        = Complex.exp ((((k : ℝ) * π / N : ℝ) : ℂ) * Complex.I) * Complex.exp (π * Complex.I) := by
      rw [← Complex.exp_add]; congr 1; push_cast; ring
    rw [this, Complex.exp_pi_mul_I]; ring
  rw [h1, QOU.Knot.norm_one_sub_exp_ofReal_mul_I]
  have hx : ((k : ℝ) * π / N + π) / 2 = (k : ℝ) * π / (2 * N) + π / 2 := by field_simp
  rw [hx, Real.sin_add_pi_div_two, abs_of_nonneg]
  apply Real.cos_nonneg_of_mem_Icc
  have hk' : (k : ℝ) ≤ N := by exact_mod_cast hk
  constructor
  · have : 0 ≤ (k : ℝ) * π / (2 * N) := by positivity
    linarith [Real.pi_pos]
  · rw [div_le_iff₀ (by positivity)]; nlinarith [Real.pi_pos]

/-- `Π_j = ∏_{1≤m<j} (1 + s^m)`, `|Π_j| = ∏_{1≤m<j} 2 cos(πm/2N)`. -/
noncomputable def sProd (N j : ℕ) : ℂ := ∏ m ∈ Finset.Ico 1 j, (1 + sN N ^ m)

theorem sProd_succ {N j : ℕ} (hj : 1 ≤ j) : sProd N (j + 1) = sProd N j * (1 + sN N ^ j) := by
  unfold sProd; rw [Finset.prod_Ico_succ_top hj]

theorem one_le_norm_sProd {N : ℕ} (hN : N ≠ 0) : ∀ j, 2 * j ≤ N + 2 → 1 ≤ ‖sProd N j‖
  | 0, _ => by simp [sProd]
  | 1, _ => by simp [sProd]
  | j + 2, hj => by
    have ih := one_le_norm_sProd hN (j + 1) (by omega)
    rw [sProd_succ (by omega), norm_mul, norm_one_add_sN_pow hN (by omega)]
    have hpi := Real.pi_pos
    have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
    have hθ : ((j + 1 : ℕ) : ℝ) * π / (2 * N) ≤ π / 4 := by
      have : 2 * ((j + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : 2 * (j + 1) ≤ N)
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have hcos : 1 / 2 ≤ Real.cos (((j + 1 : ℕ) : ℝ) * π / (2 * N)) := by
      rw [← Real.cos_pi_div_three]
      exact Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by linarith) (by linarith)
    nlinarith

theorem sProd_ne_zero {N j : ℕ} (hN : N ≠ 0) (hj : 2 * j ≤ N + 2) : sProd N j ≠ 0 := by
  have := one_le_norm_sProd hN j hj; intro h; rw [h, norm_zero] at this; linarith

/-- `G_2 = 2G_1 − 1/N²`: the `y = 1` instance of the cyclic recurrence. -/
theorem innerF_zeta_sq {N : ℕ} (hN : N ≠ 0) :
    innerF N (zetaN N ^ 2) = 2 * innerF N (zetaN N) - 1 / (N : ℂ) ^ 2 := by
  have h := innerF_rec hN (y := 1) (one_pow N)
  simp only [sub_self, zero_mul, zero_sub, mul_one] at h
  linear_combination h

/-- `U_k = F(ζ^{k+1}) / Π_{k+1}`: the mirror of `Rseq`, read from `y = ζ` upward. -/
noncomputable def Useq (N k : ℕ) : ℂ := innerF N (zetaN N ^ (k + 1)) / sProd N (k + 1)

theorem Useq_rec {N m : ℕ} (hN : N ≠ 0) (hm : 2 * (m + 2) ≤ N) :
    (1 + sN N ^ (m + 2)) * (Useq N (m + 2) - Useq N (m + 1))
      = (1 - sN N ^ (m + 1)) * (Useq N (m + 1) - Useq N m)
        + (sN N ^ (m + 1) - sN N ^ (m + 2)) * Useq N (m + 1)
        - (1 / (N : ℂ) ^ 2) / sProd N (m + 2) := by
  have hyN : (zetaN N ^ (m + 1)) ^ N = 1 := by
    rw [← pow_mul, mul_comm, pow_mul, zetaN_pow_N hN, one_pow]
  have hrec := innerF_rec hN hyN
  have e1 : zetaN N * zetaN N ^ (m + 1) = zetaN N ^ (m + 2) := by ring
  have e1' : zetaN N ^ 2 * zetaN N ^ (m + 1) = zetaN N ^ (m + 3) := by ring
  rw [e1, e1'] at hrec
  have hP1 := sProd_ne_zero hN (j := m + 1) (by omega)
  have hP2 := sProd_ne_zero hN (j := m + 2) (by omega)
  have hP3 := sProd_ne_zero hN (j := m + 3) (by omega)
  have e2 : sProd N (m + 2) = sProd N (m + 1) * (1 + sN N ^ (m + 1)) := sProd_succ (by omega)
  have e3 : sProd N (m + 3) = sProd N (m + 2) * (1 + sN N ^ (m + 2)) := sProd_succ (by omega)
  have ez : 1 - zetaN N ^ (m + 1) = (1 - sN N ^ (m + 1)) * (1 + sN N ^ (m + 1)) := by
    rw [← sN_sq, ← pow_mul]; ring
  have ha2 : (1 + sN N ^ (m + 2)) ≠ 0 := by
    intro h; apply hP3; rw [e3, h, mul_zero]
  have ha1 : (1 + sN N ^ (m + 1)) ≠ 0 := by
    intro h; apply hP2; rw [e2, h, mul_zero]
  unfold Useq
  rw [show m + 1 + 1 = m + 2 by ring, show m + 2 + 1 = m + 3 by ring]
  have key : (1 + sN N ^ (m + 2)) * (innerF N (zetaN N ^ (m + 3)) / sProd N (m + 3)
        - innerF N (zetaN N ^ (m + 2)) / sProd N (m + 2))
      - ((1 - sN N ^ (m + 1)) * (innerF N (zetaN N ^ (m + 2)) / sProd N (m + 2)
          - innerF N (zetaN N ^ (m + 1)) / sProd N (m + 1))
        + (sN N ^ (m + 1) - sN N ^ (m + 2)) * (innerF N (zetaN N ^ (m + 2)) / sProd N (m + 2))
        - (1 / (N : ℂ) ^ 2) / sProd N (m + 2))
      = ((1 - zetaN N ^ (m + 1)) * innerF N (zetaN N ^ (m + 1))
          - 2 * innerF N (zetaN N ^ (m + 2)) + innerF N (zetaN N ^ (m + 3))
          + 1 / (N : ℂ) ^ 2) / sProd N (m + 2) := by
    rw [ez, e3, e2]; field_simp; ring
  rw [hrec] at key
  have hz : (-1 / (N : ℂ) ^ 2 + 1 / (N : ℂ) ^ 2) / sProd N (m + 2) = 0 := by ring
  rw [hz] at key
  exact sub_eq_zero.mp key

/-- One contracted mirror step, for `3(m+2) ≤ N`. -/
theorem Useq_step_contract {N m : ℕ} (hN : N ≠ 0) (hm : 3 * (m + 2) ≤ N) :
    ‖Useq N (m + 2) - Useq N (m + 1)‖
      ≤ 3 / 5 * ‖Useq N (m + 1) - Useq N m‖ + π / N * ‖Useq N (m + 1)‖ + 1 / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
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
    rw [norm_one_sub_sN_pow (by omega), hc]
    have hx : ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) ≤ π / 6 := by
      push_cast; rw [div_le_iff₀ (by positivity)]; push_cast at h3; nlinarith
    have hx0 : 0 ≤ ((m + 1 : ℕ) : ℝ) * π / ((2 * N : ℕ) : ℝ) := by positivity
    have := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hx
    rw [Real.sin_pi_div_six] at this
    nlinarith
  have hb : ‖sN N ^ (m + 1) - sN N ^ (m + 2)‖ ≤ π / N * ‖1 + sN N ^ (m + 2)‖ := by
    have : sN N ^ (m + 1) - sN N ^ (m + 2) = sN N ^ (m + 1) * (1 - sN N ^ 1) := by ring
    rw [this, norm_mul, norm_sN_pow, one_mul, norm_one_sub_sN_pow (by omega)]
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
  have := step_of_rec (Useq_rec hN (by omega)) ha hb hc1
  linarith

/-- **Mirror half, constant loss.** For `3(n+1) ≤ N`,
`|F(ζ^{n+2})| ≤ |Π_{n+2}|·e^{5π/6}(|U₁| + (3/2)|U₁ − U₀| + (5/2)n/N²)`, with
`U₀ = F(ζ)`, `U₁ = (2F(ζ) − 1/N²)/(1 + s)` and `|Π_j| = ∏_{1≤m<j} 2 cos(πm/2N)`.
Since `∏_{k≤N−j} 2 sin(πk/2N) = √N / |Π_j|`, this is the horn law at `i = N − j`
with the single boundary datum `F(ζ)`. -/
theorem horn_law_mirror_const_loss {N n : ℕ} (hN : N ≠ 0) (hn : 3 * (n + 1) ≤ N) :
    ‖innerF N (zetaN N ^ (n + 2))‖
      ≤ ‖sProd N (n + 2)‖ * (Real.exp (5 * π / 6)
        * (‖Useq N 1‖ + 3 / 2 * ‖Useq N 1 - Useq N 0‖ + n * (5 / 2 * (1 / (N : ℝ) ^ 2)))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have ha : 0 ≤ π / N := by positivity
  have hB : 0 ≤ 1 / (N : ℝ) ^ 2 := by positivity
  have hg := gronwall_contract (R := Useq N) ha hB n (fun k hk =>
    Useq_step_contract hN (by omega))
  have hexp : (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 * π / 6) := by
    calc (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 / 2 * (π / N)) ^ n := by
          gcongr; linarith [Real.add_one_le_exp (5 / 2 * (π / N))]
      _ = Real.exp (n * (5 / 2 * (π / N))) := by rw [← Real.exp_nat_mul]
      _ ≤ Real.exp (5 * π / 6) := by
          apply Real.exp_le_exp.mpr
          have : 3 * (n : ℝ) ≤ N := by exact_mod_cast (by omega : 3 * n ≤ N)
          rw [show (n : ℝ) * (5 / 2 * (π / N)) = 5 * π * n / (2 * N) by field_simp]
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hP := sProd_ne_zero hN (j := n + 2) (by omega)
  have hU : ‖innerF N (zetaN N ^ (n + 2))‖ = ‖sProd N (n + 2)‖ * ‖Useq N (n + 1)‖ := by
    unfold Useq; rw [norm_div]; field_simp [norm_ne_zero_iff.mpr hP]
  rw [hU]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  have h0 : 0 ≤ ‖Useq N 1‖ + 3 / 2 * ‖Useq N 1 - Useq N 0‖
      + n * (5 / 2 * (1 / (N : ℝ) ^ 2)) := by positivity
  have : ‖Useq N (n + 1)‖ ≤ (1 + 5 / 2 * (π / N)) ^ n
      * (‖Useq N 1‖ + 3 / 2 * ‖Useq N 1 - Useq N 0‖ + n * (5 / 2 * (1 / (N : ℝ) ^ 2))) := by
    have : 0 ≤ 3 / 2 * ‖Useq N (n + 1) - Useq N n‖ := by positivity
    linarith
  exact le_trans this (mul_le_mul_of_nonneg_right hexp h0)

/-- The mirror half starts from the single value `F(ζ)`. -/
theorem Useq_zero (N : ℕ) : Useq N 0 = innerF N (zetaN N) := by
  simp [Useq, sProd]

theorem Useq_one {N : ℕ} (hN : N ≠ 0) :
    Useq N 1 = (2 * innerF N (zetaN N) - 1 / (N : ℂ) ^ 2) / (1 + sN N) := by
  unfold Useq
  rw [show (1 : ℕ) + 1 = 2 by rfl, innerF_zeta_sq hN]
  congr 1
  simp [sProd]

end QOU.Knot.FiveTwoHorn
