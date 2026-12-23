import QOU.Transcendental.MathlibExt.GrossKoblitz.Coeff

/-!
# `Γ_p(a/(p-1))` as a series

**`Γ_p` at `a/(p - 1)` as a series** (Dwork's method).
If `(p - 1) t = a` with `a < p`, then `(p - 1) Σ_j (-p)^j c_{a + (p-1) j} = -Γ_p(t)`
(`sum_dworkCoeff_eq_gammaZp`). Proof: the recursion of `c_n` makes the difference of two series a
telescoping sum of the terms of `hasSum_rising`; at the levels `k = p^e` the remainder tends to `0`.
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The terms of the two series of the telescoping: `s = 0, 1`. -/
noncomputable def teleTerm (p : ℕ) [Fact p.Prime] (a k : ℕ) (x : ℤ_[p]) (j : ℕ) : ℚ_[p] :=
  (-(p : ℚ_[p])) ^ j * (p : ℚ_[p]) ^ k * rising k (x + (j : ℤ_[p]))
    * ((dworkCoeff p (a + p * k + (p - 1) * j) : ℚ) : ℚ_[p])

theorem norm_teleTerm_le (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) (x : ℤ_[p]) (j : ℕ) :
    ‖teleTerm p a k x j‖
      ≤ (p : ℝ) ^ (2 * k + 2) * coeffBound (p := p) hp2 (a + p * k + (p - 1) * j) := by
  have h2 := hp.out.two_le
  have hp1 : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero
  have h1 : a + p * k + (p - 1) * j ≤ (p - 1) * (j + (2 * k + 2)) := by
    obtain ⟨q, rfl⟩ : ∃ q, p = q + 2 := ⟨p - 2, by omega⟩
    rw [show q + 2 - 1 = q + 1 by omega]; nlinarith [Nat.zero_le (q * k)]
  have h3 := norm_pow_mul_dworkCoeff_le hp2 h1
  have hr : ‖rising k (x + (j : ℤ_[p]))‖ ≤ 1 := by rw [rising, padic_norm_e_of_padicInt]; exact norm_le_one _
  have hq : ‖(p : ℚ_[p]) ^ k‖ ≤ 1 := by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) (by exact_mod_cast Padic.norm_int_le_one (p := p) p)
  rw [pow_add, mul_right_comm, norm_mul, norm_pow (p : ℚ_[p]) (2 * k + 2), Padic.norm_p] at h3
  have h4 : ‖(p : ℚ_[p]) ^ j * (dworkCoeff p (a + p * k + (p - 1) * j) : ℚ)‖
      ≤ (p : ℝ) ^ (2 * k + 2) * coeffBound (p := p) hp2 (a + p * k + (p - 1) * j) := by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h3 (by positivity))
    rw [mul_left_comm, ← mul_pow, mul_inv_cancel₀ hp1, one_pow, mul_one]
  refine le_trans ?_ h4
  rw [teleTerm, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, ← norm_pow]
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  rw [mul_assoc]
  exact mul_le_of_le_one_right (norm_nonneg _) (mul_le_one₀ hq (norm_nonneg _) hr)

theorem tendsto_index (a k : ℕ) : Tendsto (fun j => a + p * k + (p - 1) * j) atTop atTop :=
  tendsto_atTop_mono (fun j => (Nat.le_mul_of_pos_left j
    (Nat.sub_pos_of_lt hp.out.one_lt)).trans (Nat.le_add_left _ _)) tendsto_id

theorem summable_teleTerm (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) (x : ℤ_[p]) :
    Summable (teleTerm p a k x) := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop, tendsto_zero_iff_norm_tendsto_zero]
  refine squeeze_zero (fun _ => norm_nonneg _) (norm_teleTerm_le hp2 ha k x) ?_
  simpa only [mul_zero, Function.comp_def] using
    ((tendsto_coeffBound hp2).comp (tendsto_index a k)).const_mul ((p : ℝ) ^ (2 * k + 2))

/-- The difference `p S(k, t + 1) - S(k, t)` of the two series at level `k`, for a family of sums
`S`; it is used with `S(k, x) = Σ_j teleTerm p a k x j`. -/
noncomputable def tele (p : ℕ) [Fact p.Prime] (S : ℕ → ℤ_[p] → ℚ_[p]) (k : ℕ) (t : ℤ_[p]) : ℚ_[p] :=
  p * S k (t + 1) - S k t

/-- One step of the telescoping. -/
theorem tele_succ (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    tele p (fun k x => ∑' j, teleTerm p a k x j) k t + (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) = tele p (fun k x => ∑' j, teleTerm p a k x j) (k + 1) t := by
  have h1 := summable_teleTerm hp2 ha k (t + 1)
  have h2 := summable_teleTerm hp2 ha k t
  have h3 := summable_teleTerm hp2 ha (k + 1) (t + 1)
  have h4 := summable_teleTerm hp2 ha (k + 1) t
  have h5 := (summable_nat_add_iff 1).mpr h2
  have h0 : teleTerm p a k t 0 = (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) := by
    simp [teleTerm]
  dsimp only [tele]
  rw [h2.tsum_eq_zero_add, h0, ← tsum_mul_left, ← tsum_mul_left]
  have ht' : ((p : ℚ_[p]) - 1) * t = a := by
    have := congrArg ((↑) : ℤ_[p] → ℚ_[p]) ht
    rw [Nat.cast_sub hp.out.one_lt.le] at this
    push_cast at this; exact this
  have key : ∀ j, (p : ℚ_[p]) * teleTerm p a k (t + 1) j - teleTerm p a k t (j + 1)
      = p * teleTerm p a (k + 1) (t + 1) j - teleTerm p a (k + 1) t j := fun j => by
    obtain ⟨q, hq⟩ : ∃ q, p = q + 1 := ⟨p - 1, (Nat.sub_add_cancel hp.out.one_lt.le).symm⟩
    have hrec := congrArg ((↑) : ℚ → ℚ_[p]) (dworkCoeff_rec hp.out.ne_zero (a + p * k + (p - 1) * j))
    have e1 : a + p * k + (p - 1) * j + p = a + p * (k + 1) + (p - 1) * j := by ring
    have e2 : a + p * k + (p - 1) * j + p - 1 = a + p * k + (p - 1) * (j + 1) := by
      have := hp.out.one_lt
      rw [mul_add (p - 1), mul_one]; omega
    rw [e2, e1] at hrec
    have hs1 : t + 1 + (j : ℤ_[p]) = t + j + 1 := by ring
    have hs2 : t + ((j + 1 : ℕ) : ℤ_[p]) = t + j + 1 := by push_cast; ring
    have hc : ((p - 1 : ℕ) : ℚ_[p]) = p - 1 := by rw [Nat.cast_sub hp.out.one_lt.le, Nat.cast_one]
    simp only [teleTerm, hs1, hs2]
    rw [rising_succ, rising_succ' k (t + (j : ℤ_[p]))]
    push_cast [hc] at hrec ⊢
    set C0 : ℚ_[p] := ((dworkCoeff p (a + p * k + (p - 1) * j) : ℚ) : ℚ_[p])
    set C1 : ℚ_[p] := ((dworkCoeff p (a + p * k + (p - 1) * (j + 1)) : ℚ) : ℚ_[p])
    set C2 : ℚ_[p] := ((dworkCoeff p (a + p * (k + 1) + (p - 1) * j) : ℚ) : ℚ_[p])
    set P := (-(p : ℚ_[p])) ^ j
    rw [pow_succ (-(p : ℚ_[p])), pow_succ (p : ℚ_[p])]
    linear_combination (-(P * p ^ k * p * rising k (t + (j : ℤ_[p]) + 1))) * hrec
      - (P * p ^ k * p * rising k (t + (j : ℤ_[p]) + 1) * C2) * ht'
  have h6 := tsum_congr (L := .unconditional ℕ) key
  rw [(h1.mul_left _).tsum_sub h5, (h3.mul_left _).tsum_sub h4] at h6
  rw [← h6]; ring

theorem tele_eq_sum (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) (K : ℕ) :
    tele p (fun k x => ∑' j, teleTerm p a k x j) K t = tele p (fun k x => ∑' j, teleTerm p a k x j) 0 t
      + ∑ k ∈ range K, (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) := by
  induction K with
  | zero => rw [sum_range_zero, add_zero]
  | succ K ih => rw [← tele_succ hp2 ha K ht, ih, sum_range_succ, add_assoc]

theorem padicValNat_factorial_pow (e : ℕ) :
    (p - 1) * padicValNat p (p ^ e).factorial = p ^ e - 1 := by
  rw [sub_one_mul_padicValNat_factorial]
  have := Nat.digits_base_pow_mul (k := e) (m := 1) hp.out.one_lt one_pos
  rw [mul_one] at this
  rw [this, Nat.digits_of_lt p 1 one_ne_zero hp.out.one_lt]; simp

/-- At the levels `k = p^e` the terms are small. -/
theorem norm_teleTerm_pow_le (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (e : ℕ) (x : ℤ_[p]) (j : ℕ) :
    ‖teleTerm p a (p ^ e) x j‖
      ≤ (p : ℝ) ^ 2 * coeffBound (p := p) hp2 (a + p * p ^ e + (p - 1) * j) := by
  have hp1 : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hp.out.ne_zero
  have hpos : 0 < p ^ e := pow_pos hp.out.pos e
  set v := padicValNat p (p ^ e).factorial with hv
  have h1 : a + p * p ^ e + (p - 1) * j ≤ (p - 1) * (j + p ^ e + v + 2) := by
    have h2 := padicValNat_factorial_pow (p := p) e
    have h3 : (p - 1) * p ^ e + p ^ e = p * p ^ e := by
      rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hp.out.one_lt.le]
    have := hp.out.two_le
    rw [← hv] at h2
    rw [mul_add, mul_add, mul_add, h2]; omega
  have h3 := norm_pow_mul_dworkCoeff_le hp2 h1
  rw [pow_add, mul_right_comm, norm_mul, norm_pow (p : ℚ_[p]) 2, Padic.norm_p] at h3
  have h4 : ‖(p : ℚ_[p]) ^ (j + p ^ e + v) * (dworkCoeff p (a + p * p ^ e + (p - 1) * j) : ℚ)‖
      ≤ (p : ℝ) ^ 2 * coeffBound (p := p) hp2 (a + p * p ^ e + (p - 1) * j) := by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left h3 (by positivity))
    rw [mul_left_comm, ← mul_pow, mul_inv_cancel₀ hp1, one_pow, mul_one]
  refine le_trans ?_ h4
  rw [teleTerm, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, pow_add, pow_add, norm_mul,
    norm_mul, norm_pow (p : ℚ_[p]) j, norm_pow _ v, hv, ← norm_factorial]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (norm_rising_le _ _)
    (mul_nonneg (pow_nonneg (norm_nonneg _) _) (norm_nonneg _)))
    (norm_nonneg _)

theorem tendsto_tele (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (t : ℤ_[p]) :
    Tendsto (fun e => tele p (fun k x => ∑' j, teleTerm p a k x j) (p ^ e) t) atTop (𝓝 0) := by
  have h : ∀ x : ℤ_[p], Tendsto (fun e => ∑' j, teleTerm p a (p ^ e) x j) atTop (𝓝 0) := fun x => by
    rw [Metric.tendsto_atTop]
    intro ε hε
    have hp0 : (0 : ℝ) < (p : ℝ) ^ 2 := pow_pos (Nat.cast_pos.mpr hp.out.pos) 2
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp (tendsto_coeffBound (p := p) hp2) (ε / 2 / p ^ 2)
      (by positivity)
    refine ⟨N, fun e he => ?_⟩
    rw [dist_zero_right]
    refine lt_of_le_of_lt (IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg
      (C := ε / 2) (by positivity) fun j => (norm_teleTerm_pow_le hp2 ha e x j).trans ?_) (half_lt_self hε)
    have h1 := hN (a + p * p ^ e + (p - 1) * j) (by
      have h2 : e < p ^ e := Nat.lt_pow_self hp.out.one_lt
      have h3 : p ^ e ≤ p * p ^ e := Nat.le_mul_of_pos_left _ hp.out.pos
      omega)
    rw [dist_zero_right] at h1
    have h2 := (le_abs_self _).trans h1.le
    rwa [le_div_iff₀' hp0] at h2
  simpa only [tele, mul_zero, sub_zero] using ((h (t + 1)).const_mul (p : ℚ_[p])).sub (h t)

/-- **The `p`-adic Γ-value as a series over one residue class modulo `p - 1`.**
`(p - 1) Σ_j (-p)^j c_{a + (p - 1) j} = -Γ_p(a / (p - 1))`, with `Σ c_n X^n = exp(X + X^p / p)`. -/
theorem sum_dworkCoeff_eq_gammaZp (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    Summable (fun j => (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ)) ∧
    ((p : ℚ_[p]) - 1) * ∑' j, (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ)
      = -(gammaZp hp2 t : ℚ_[p]) := by
  have h0 : ∀ x, teleTerm p a 0 x = fun j => (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ) :=
    fun x => by ext j; simp [teleTerm, rising_zero]
  refine ⟨h0 t ▸ summable_teleTerm hp2 ha 0 t, ?_⟩
  have h1 : tele p (fun k x => ∑' j, teleTerm p a k x j) 0 t = ((p : ℚ_[p]) - 1) *
      ∑' j, (-(p : ℚ_[p])) ^ j * (dworkCoeff p (a + (p - 1) * j) : ℚ) := by
    dsimp only [tele]; rw [h0, h0]; ring
  have hpt : (p : ℤ_[p]) * t - a = t := by
    rw [← ht, Nat.cast_sub hp.out.one_lt.le, Nat.cast_one]; ring
  have h2 := (hasSum_rising hp2 ha t).tendsto_sum_nat.comp
    (Nat.tendsto_pow_atTop_atTop_of_one_lt hp.out.one_lt)
  rw [hpt] at h2
  have h3 := h2.const_add (tele p (fun k x => ∑' j, teleTerm p a k x j) 0 t)
  have h4 := tendsto_nhds_unique (h3.congr fun e => (tele_eq_sum hp2 ha ht (p ^ e)).symm)
    (tendsto_tele hp2 ha t)
  rw [← h1]; exact eq_neg_of_add_eq_zero_left h4
end MoritaGamma
