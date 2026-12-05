/-
  5₂ INNER SUM — the horn law from two boundary values, with explicit loss.

  `FiveTwoInnerRecurrence` gives (1 − y)F(y) − 2F(ζy) + F(ζ²y) = −1/N² on y^N = 1.
  Put F_i = F(ζ^{−i}), p = e^{−iπ/N} (so p² = ζ⁻¹) and R_i = F_i·(p;p)_i, where
  |(p;p)_i| = ∏_{k≤i} 2 sin(πk/2N) = sinProd (2N) i (`norm_pPoch`). Then (`Rseq_rec`)

      (1 + p^i)(R_i − R_{i−1}) = (1 − p^{i−1})(R_{i−1} − R_{i−2}) + (p^{i−1} − p^i)R_{i−1} − (p;p)_{i−1}/N²,

  a NEUTRAL recurrence: |1 − p^{i−1}| ≤ |1 + p^i| for 2i ≤ N+1, and the R-coupling is O(1/N).

  RESULTS (sorry-free).
  * `horn_law_const_loss` (i ≤ N/3): |F_i|·σ_i ≤ e^{5π/6}(|R₁| + (3/2)|R₁ − R₀| + (5/2)·i·B_N),
    B_N = Σ_{k<N} σ_k/N². Here the second mode contracts by 3/5 per step
    (sin(π/6)/cos(π/6) = 1/√3 < 3/5), so the loss is the constant e^{5π/6} < 14.
    This range contains the rate maximum a = 0.2389 of `norm_ohtsukiSum_le_of_innerF`.
  * `horn_law_first_half` (i ≤ N/2): the same with loss (1 + √(π/N))^{2i} ≤ e^{√(πN)}
    (no contraction at the turning point i = N/2, where |λ₊| = |λ₋|).
  * `gronwall_neutral`, `gronwall_contract`: the discrete two-scale Gronwall lemmas.

  WHAT IS LEFT. R₀ = F(1) and R₁ = F(ζ⁻¹)(1 − p), i.e. the boundary values F(1) and F(ζ)
  (F(ζ⁻¹) is fixed by them through the i = 1 equation). Numerically |F(1)| → 1 and
  |F(ζ)| ≈ N^{−1/2}. F(1) = Σ_j 1/(ζ;ζ)_j² carries a cancellation of size e^{0.323N}
  among its terms; no elementary bound is known here. The range N/2 ≤ i < N needs the
  mirror argument from the top (data F(ζ), F(ζ²) = 2F(ζ) − 1/N²); it contributes at rate
  ≤ 0.2916 < 0.4588, so any sub-exponential loss there does not move the rate.
-/
import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- One step of the two-scale discrete Gronwall bound. -/
theorem gronwall_step {r r' d d' b l : ℝ} (hl : 0 < l) (hr : 0 ≤ r) (hd' : 0 ≤ d')
    (_hb : 0 ≤ b)
    (hd : d ≤ d' + l ^ 2 * r + b) (hr' : r' ≤ r + d) :
    r' + d / l ≤ (1 + l) ^ 2 * (r + d' / l) + (1 + 1 / l) * b := by
  have hl' : 0 < 1 / l := by positivity
  have key : r' + d / l ≤ r + (1 + 1 / l) * d := by
    have : d / l = (1 / l) * d := by ring
    nlinarith
  have hdd : (1 + 1 / l) * d ≤ (1 + 1 / l) * (d' + l ^ 2 * r + b) :=
    mul_le_mul_of_nonneg_left hd (by positivity)
  have e1 : (1 + 1 / l) * (l ^ 2 * r) = (l ^ 2 + l) * r := by field_simp
  have e2 : (1 + l) ^ 2 * (d' / l) = (1 / l + 2 + l) * d' := by field_simp; ring
  nlinarith [mul_nonneg hl.le hr, mul_nonneg hl.le hd', mul_nonneg (by norm_num : (0:ℝ) ≤ 1) hd']

/-- **Discrete Gronwall for a neutral second-order recurrence.** If
`‖R(k+2) − R(k+1)‖ ≤ ‖R(k+1) − R k‖ + l²‖R(k+1)‖ + B` for all `k < n`, then
`‖R(n+1)‖ ≤ (1+l)^{2n} (‖R 1‖ + ‖R 1 − R 0‖/l + n(1 + 1/l)B)`. -/
theorem gronwall_neutral {R : ℕ → ℂ} {l B : ℝ} (hl : 0 < l) (hB : 0 ≤ B) (n : ℕ)
    (h : ∀ k < n, ‖R (k + 2) - R (k + 1)‖ ≤ ‖R (k + 1) - R k‖ + l ^ 2 * ‖R (k + 1)‖ + B) :
    ‖R (n + 1)‖ + ‖R (n + 1) - R n‖ / l
      ≤ (1 + l) ^ (2 * n) * (‖R 1‖ + ‖R 1 - R 0‖ / l + n * (1 + 1 / l) * B) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ih := ih (fun k hk => h k (by omega))
    have hstep := gronwall_step (r := ‖R (n + 1)‖) (r' := ‖R (n + 2)‖)
      (d := ‖R (n + 2) - R (n + 1)‖) (d' := ‖R (n + 1) - R n‖) (b := B) hl (norm_nonneg _)
      (norm_nonneg _) hB (h n (by omega))
      (by have := norm_add_le (R (n + 1)) (R (n + 2) - R (n + 1)); simpa using this)
    have hpow : (1 : ℝ) ≤ (1 + l) ^ (2 * n) := one_le_pow₀ (by linarith)
    have hq : 0 ≤ (1 + l) ^ 2 := by positivity
    calc ‖R (n + 1 + 1)‖ + ‖R (n + 1 + 1) - R (n + 1)‖ / l
        ≤ (1 + l) ^ 2 * (‖R (n + 1)‖ + ‖R (n + 1) - R n‖ / l) + (1 + 1 / l) * B := hstep
      _ ≤ (1 + l) ^ 2 * ((1 + l) ^ (2 * n) * (‖R 1‖ + ‖R 1 - R 0‖ / l + n * (1 + 1 / l) * B))
            + (1 + 1 / l) * B := by gcongr
      _ ≤ (1 + l) ^ (2 * (n + 1)) * (‖R 1‖ + ‖R 1 - R 0‖ / l + ((n + 1 : ℕ) : ℝ) * (1 + 1 / l) * B) := by
          rw [show 2 * (n + 1) = 2 + 2 * n by ring, pow_add]
          push_cast
          have hc : 0 ≤ (1 + 1 / l) * B := by positivity
          have h2 : (1 : ℝ) ≤ (1 + l) ^ 2 * (1 + l) ^ (2 * n) := by nlinarith
          nlinarith [mul_le_mul_of_nonneg_right h2 hc]


/-! ## The half-angle unit `p = e^{−iπ/N}` and the level-2N horn product -/

noncomputable def pN (N : ℕ) : ℂ := Complex.exp (((-(π / N)) : ℝ) * Complex.I)

theorem pN_pow (N k : ℕ) :
    pN N ^ k = Complex.exp (((-((k : ℝ) * π / N)) : ℝ) * Complex.I) := by
  rw [pN, ← Complex.exp_nat_mul]; congr 1; push_cast; ring

theorem pN_sq (N : ℕ) : pN N ^ 2 = (zetaN N)⁻¹ := by
  rw [pN_pow, zetaN, ← Complex.exp_neg]; congr 1; push_cast; ring

theorem norm_pN_pow (N k : ℕ) : ‖pN N ^ k‖ = 1 := by
  rw [pN_pow]; exact Complex.norm_exp_ofReal_mul_I _

theorem norm_one_sub_pN_pow {N k : ℕ} (hk : k ≤ 2 * N) :
    ‖1 - pN N ^ k‖ = 2 * Real.sin ((k : ℝ) * π / ((2 * N : ℕ) : ℝ)) := by
  rw [pN_pow, QOU.Knot.norm_one_sub_exp_ofReal_mul_I]
  rcases Nat.eq_zero_or_pos N with h | h
  · subst h; simp
  have hNR : (0 : ℝ) < N := by exact_mod_cast h
  have hx : -((k : ℝ) * π / N) / 2 = -((k : ℝ) * π / ((2 * N : ℕ) : ℝ)) := by
    push_cast; field_simp
  rw [hx, Real.sin_neg, abs_neg, abs_of_nonneg]
  apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
  have hk' : (k : ℝ) ≤ 2 * N := by exact_mod_cast hk
  rw [div_le_iff₀ (by push_cast; positivity)]; push_cast; nlinarith [Real.pi_pos]

theorem norm_one_add_pN_pow {N k : ℕ} (hN : N ≠ 0) (hk : k ≤ N) :
    ‖1 + pN N ^ k‖ = 2 * Real.cos ((k : ℝ) * π / (2 * N)) := by
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have h1 : 1 + pN N ^ k = 1 - Complex.exp (((π - (k : ℝ) * π / N) : ℝ) * Complex.I) := by
    rw [pN_pow]
    have : Complex.exp (((π - (k : ℝ) * π / N) : ℝ) * Complex.I)
        = Complex.exp (π * Complex.I) * Complex.exp (((-((k : ℝ) * π / N)) : ℝ) * Complex.I) := by
      rw [← Complex.exp_add]; congr 1; push_cast; ring
    rw [this, Complex.exp_pi_mul_I]; ring
  rw [h1, QOU.Knot.norm_one_sub_exp_ofReal_mul_I]
  have hx : (π - (k : ℝ) * π / N) / 2 = π / 2 - (k : ℝ) * π / (2 * N) := by field_simp
  rw [hx, Real.sin_pi_div_two_sub, abs_of_nonneg]
  apply Real.cos_nonneg_of_mem_Icc
  have hk' : (k : ℝ) ≤ N := by exact_mod_cast hk
  constructor
  · have : 0 ≤ (k : ℝ) * π / (2 * N) := by positivity
    linarith [Real.pi_pos]
  · rw [div_le_iff₀ (by positivity)]; nlinarith [Real.pi_pos]

noncomputable def pPoch (N i : ℕ) : ℂ := ∏ k ∈ Finset.Icc 1 i, (1 - pN N ^ k)

theorem pPoch_succ (N i : ℕ) : pPoch N (i + 1) = pPoch N i * (1 - pN N ^ (i + 1)) := by
  unfold pPoch; rw [Finset.prod_Icc_succ_top (by omega)]

theorem norm_pPoch {N i : ℕ} (hi : i ≤ 2 * N) : ‖pPoch N i‖ = sinProd (2 * N) i := by
  unfold pPoch sinProd
  rw [norm_prod]
  refine Finset.prod_congr rfl (fun k hk => ?_)
  exact norm_one_sub_pN_pow (by have := (Finset.mem_Icc.mp hk).2; omega)

/-! ## The neutral recurrence for `R_i = F(ζ^{−i})·(p;p)_i` -/

noncomputable def Rseq (N i : ℕ) : ℂ := innerF N ((zetaN N)⁻¹ ^ i) * pPoch N i

theorem Rseq_rec {N m : ℕ} (hN : N ≠ 0) :
    (1 + pN N ^ (m + 2)) * (Rseq N (m + 2) - Rseq N (m + 1))
      = (1 - pN N ^ (m + 1)) * (Rseq N (m + 1) - Rseq N m)
        + (pN N ^ (m + 1) - pN N ^ (m + 2)) * Rseq N (m + 1)
        - pPoch N (m + 1) / (N : ℂ) ^ 2 := by
  have hz : zetaN N ≠ 0 := Complex.exp_ne_zero _
  set y := (zetaN N)⁻¹ ^ (m + 2) with hy
  have hyN : y ^ N = 1 := by
    rw [hy, ← pow_mul, mul_comm, pow_mul, inv_pow, zetaN_pow_N hN, inv_one, one_pow]
  have hrec := innerF_rec hN hyN
  have e1 : zetaN N * y = (zetaN N)⁻¹ ^ (m + 1) := by rw [hy, pow_succ]; field_simp
  have e2 : zetaN N ^ 2 * y = (zetaN N)⁻¹ ^ m := by
    rw [hy, show m + 2 = m + 2 by rfl, inv_pow, inv_pow, pow_add]; field_simp
  rw [e1, e2] at hrec
  have ey : 1 - y = (1 - pN N ^ (m + 2)) * (1 + pN N ^ (m + 2)) := by
    rw [hy, ← pN_sq, ← pow_mul]; ring
  rw [ey] at hrec
  unfold Rseq
  rw [show m + 2 = m + 1 + 1 by ring, pPoch_succ N (m + 1), pPoch_succ N m]
  rw [show m + 1 + 1 = m + 2 by ring]
  linear_combination (pPoch N m * (1 - pN N ^ (m + 1))) * hrec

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

/-- **First half of the horn law.** For `1 ≤ n + 1 ≤ N/2`,
`|F(ζ^{−(n+1)})|·∏_{k≤n+1} 2 sin(πk/2N) ≤ (1+l)^{2n}(|R₁| + |R₁ − R₀|/l + n(1+1/l)B_N)`,
`l = √(π/N)`, `B_N = Σ_{k<N} σ_k / N²`. The growth `(1+l)^{2n} ≤ e^{2√(πN)}` is
sub-exponential: the rate is decided by `R₀ = F(1)` and `R₁ = F(ζ⁻¹)(1 − p)` alone. -/
theorem horn_law_first_half {N n : ℕ} (hN : N ≠ 0) (hn : 2 * (n + 1) ≤ N) :
    ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1)
      ≤ (1 + Real.sqrt (π / N)) ^ (2 * n)
        * (‖Rseq N 1‖ + ‖Rseq N 1 - Rseq N 0‖ / Real.sqrt (π / N)
          + n * (1 + 1 / Real.sqrt (π / N))
            * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2)) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hl : 0 < Real.sqrt (π / N) := Real.sqrt_pos.mpr (by positivity)
  have hσ : ∀ k, k < N → 0 ≤ sinProd (2 * N) k := fun k hk => (sinProd_pos (by omega)).le
  have hB : 0 ≤ (∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2 :=
    div_nonneg (Finset.sum_nonneg (fun k hk => hσ k (Finset.mem_range.mp hk))) (by positivity)
  have hg := gronwall_neutral (R := Rseq N) hl hB n (fun k hk => by
    refine le_trans (Rseq_step hN (by omega)) ?_
    gcongr
    exact Finset.single_le_sum (f := fun k => sinProd (2 * N) k)
      (fun k hk => hσ k (Finset.mem_range.mp hk)) (Finset.mem_range.mpr (by omega)))
  have hR : ‖Rseq N (n + 1)‖ = ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1) := by
    unfold Rseq; rw [norm_mul, norm_pPoch (by omega)]
  rw [← hR]
  have : 0 ≤ ‖Rseq N (n + 1) - Rseq N n‖ / Real.sqrt (π / N) := by positivity
  linarith

/-! ## Constant loss on the dominant range `i ≤ N/3`

On `i ≤ N/3` the second mode is contracted by at least `3/5` per step
(`sin(π/6)/cos(π/6) = 1/√3 < 3/5`), so the loss is a constant, `e^{5π/6} < 14`,
not `e^{O(√N)}`. The rate maximum `a = 0.2389` lies in this range. -/

theorem gronwall_contract_step {r r' d d' b a : ℝ} (ha : 0 ≤ a) (hr : 0 ≤ r) (hd' : 0 ≤ d')
    (hd : d ≤ 3 / 5 * d' + a * r + b) (hr' : r' ≤ r + d) :
    r' + 3 / 2 * d ≤ (1 + 5 / 2 * a) * (r + 3 / 2 * d') + 5 / 2 * b := by
  nlinarith [mul_nonneg ha hr, mul_nonneg ha hd']

theorem gronwall_contract {R : ℕ → ℂ} {a B : ℝ} (ha : 0 ≤ a) (hB : 0 ≤ B) (n : ℕ)
    (h : ∀ k < n, ‖R (k + 2) - R (k + 1)‖
      ≤ 3 / 5 * ‖R (k + 1) - R k‖ + a * ‖R (k + 1)‖ + B) :
    ‖R (n + 1)‖ + 3 / 2 * ‖R (n + 1) - R n‖
      ≤ (1 + 5 / 2 * a) ^ n * (‖R 1‖ + 3 / 2 * ‖R 1 - R 0‖ + n * (5 / 2 * B)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ih := ih (fun k hk => h k (by omega))
    have hstep := gronwall_contract_step (r := ‖R (n + 1)‖) (r' := ‖R (n + 2)‖)
      (d := ‖R (n + 2) - R (n + 1)‖) (d' := ‖R (n + 1) - R n‖) (b := B) ha (norm_nonneg _) (norm_nonneg _)
      (h n (by omega))
      (by have := norm_add_le (R (n + 1)) (R (n + 2) - R (n + 1)); simpa using this)
    have hpow : (1 : ℝ) ≤ (1 + 5 / 2 * a) ^ n := one_le_pow₀ (by linarith)
    calc ‖R (n + 1 + 1)‖ + 3 / 2 * ‖R (n + 1 + 1) - R (n + 1)‖
        ≤ (1 + 5 / 2 * a) * (‖R (n + 1)‖ + 3 / 2 * ‖R (n + 1) - R n‖) + 5 / 2 * B := hstep
      _ ≤ (1 + 5 / 2 * a) * ((1 + 5 / 2 * a) ^ n
            * (‖R 1‖ + 3 / 2 * ‖R 1 - R 0‖ + n * (5 / 2 * B))) + 5 / 2 * B := by
          gcongr
      _ ≤ (1 + 5 / 2 * a) ^ (n + 1)
            * (‖R 1‖ + 3 / 2 * ‖R 1 - R 0‖ + ((n + 1 : ℕ) : ℝ) * (5 / 2 * B)) := by
          rw [pow_succ]; push_cast
          have hc : 0 ≤ 5 / 2 * B := by positivity
          have h2 : (1 : ℝ) ≤ (1 + 5 / 2 * a) ^ n * (1 + 5 / 2 * a) := by nlinarith
          nlinarith [mul_le_mul_of_nonneg_right h2 hc]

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

/-- **Horn law with constant loss on `i ≤ N/3`.**
`|F(ζ^{−(n+1)})|·∏_{k≤n+1} 2 sin(πk/2N) ≤ e^{5π/6}·(|R₁| + (3/2)|R₁ − R₀| + (5/2)·n·B_N)`
for `3(n+1) ≤ N`; `e^{5π/6} < 14`. -/
theorem horn_law_const_loss {N n : ℕ} (hN : N ≠ 0) (hn : 3 * (n + 1) ≤ N) :
    ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1)
      ≤ Real.exp (5 * π / 6)
        * (‖Rseq N 1‖ + 3 / 2 * ‖Rseq N 1 - Rseq N 0‖
          + n * (5 / 2 * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hσ : ∀ k, k < N → 0 ≤ sinProd (2 * N) k := fun k hk => (sinProd_pos (by omega)).le
  have hB : 0 ≤ (∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2 :=
    div_nonneg (Finset.sum_nonneg (fun k hk => hσ k (Finset.mem_range.mp hk))) (by positivity)
  have ha : 0 ≤ π / N := by positivity
  have hg := gronwall_contract (R := Rseq N) ha hB n (fun k hk => by
    refine le_trans (Rseq_step_contract hN (by omega)) ?_
    gcongr
    exact Finset.single_le_sum (f := fun k => sinProd (2 * N) k)
      (fun k hk => hσ k (Finset.mem_range.mp hk)) (Finset.mem_range.mpr (by omega)))
  have hR : ‖Rseq N (n + 1)‖ = ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1) := by
    unfold Rseq; rw [norm_mul, norm_pPoch (by omega)]
  -- (1 + 5a/2)^n ≤ exp(5an/2) ≤ exp(5π/6)
  have hexp : (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 * π / 6) := by
    calc (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 / 2 * (π / N)) ^ n := by
          gcongr; linarith [Real.add_one_le_exp (5 / 2 * (π / N))]
      _ = Real.exp (n * (5 / 2 * (π / N))) := by rw [← Real.exp_nat_mul]
      _ ≤ Real.exp (5 * π / 6) := by
          apply Real.exp_le_exp.mpr
          have : 3 * (n : ℝ) ≤ N := by exact_mod_cast (by omega : 3 * n ≤ N)
          rw [show (n : ℝ) * (5 / 2 * (π / N)) = 5 * π * n / (2 * N) by field_simp]
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  rw [← hR]
  have h0 : 0 ≤ ‖Rseq N 1‖ + 3 / 2 * ‖Rseq N 1 - Rseq N 0‖
      + n * (5 / 2 * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2)) := by positivity
  have : ‖Rseq N (n + 1)‖ ≤ (1 + 5 / 2 * (π / N)) ^ n
      * (‖Rseq N 1‖ + 3 / 2 * ‖Rseq N 1 - Rseq N 0‖
        + n * (5 / 2 * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2))) := by
    have : 0 ≤ 3 / 2 * ‖Rseq N (n + 1) - Rseq N n‖ := by positivity
    linarith
  exact le_trans this (mul_le_mul_of_nonneg_right hexp h0)

end QOU.Knot.FiveTwoHorn
