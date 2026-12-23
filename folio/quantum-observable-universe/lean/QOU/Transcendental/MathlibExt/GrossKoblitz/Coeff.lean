import QOU.Transcendental.MathlibExt.GrossKoblitz.Mahler
import QOU.Transcendental.MathlibExt.GrossKoblitz.DworkExp

/-!
# The Mahler coefficients of `Γ_p` are exponential coefficients

The Mahler coefficients of `z ↦ Γ_p(-a - p z)` are `b_k = (-p)^k k! c_{a + p k}`
(`gammaCoeff_eq`): both sides satisfy the same binomial system, by `factorial_mul_gammaZp_neg` and
`sum_choose_dworkCoeff`. Hence `‖p^i c_n‖ ≤ ‖b_{⌊n/p⌋}‖` whenever `n ≤ (p - 1) i`, and these bounds
tend to `0`. Evaluating the Mahler series at `-t` gives
`Σ_k p^k t(t+1)⋯(t+k-1) c_{a + p k} = Γ_p(p t - a)` (`hasSum_rising`).
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The Mahler coefficients of `z ↦ Γ_p(-a - p z)` are the coefficients of `exp(X + X^p / p)`. -/
theorem gammaCoeff_eq (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) :
    (gammaCoeff hp2 a k : ℚ_[p]) = (-(p : ℚ_[p])) ^ k * k.factorial * (dworkCoeff p (a + p * k) : ℚ) := by
  induction k using Nat.strong_induction_on with
  | _ m ih =>
    have h1 := congrArg ((↑) : ℤ_[p] → ℚ_[p]) (factorial_mul_gammaZp_neg hp2 (a + p * m))
    have h2 := congrArg ((↑) : ℚ → ℚ_[p]) (sum_choose_dworkCoeff ha m)
    have h3 : (((a + p * m).factorial : ℕ) : ℚ_[p]) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    rw [Nat.add_mul_div_left _ _ hp.out.pos, Nat.div_eq_of_lt ha, zero_add,
      gammaZp_eq_sum_choose, sum_range_succ] at h1
    rw [sum_range_succ] at h2
    push_cast at h1 h2
    have h4 := mul_left_cancel₀ h3 (((mul_comm _ _).trans ((eq_div_iff h3).mp h2)).trans h1.symm)
    have hs : ((∑ k ∈ range m, (m.choose k : ℤ_[p]) * gammaCoeff hp2 a k : ℤ_[p]) : ℚ_[p])
        = ∑ k ∈ range m, (m.choose k : ℚ_[p]) * gammaCoeff hp2 a k :=
      (map_sum (PadicInt.Coe.ringHom (p := p)) _ _).trans (sum_congr rfl fun k _ => by
        change ((_ * _ : ℤ_[p]) : ℚ_[p]) = _; push_cast; rfl)
    push_cast at h4
    rw [hs] at h4
    rw [sum_congr rfl fun k hk => by rw [← ih k (mem_range.mp hk)], Nat.choose_self, Nat.cast_one,
      one_mul, one_mul] at h4
    exact (add_left_cancel h4).symm

theorem norm_factorial (k : ℕ) :
    ‖(k.factorial : ℚ_[p])‖ = ‖(p : ℚ_[p])‖ ^ padicValNat p k.factorial := by
  rw [Padic.norm_eq_zpow_neg_valuation (Nat.cast_ne_zero.mpr k.factorial_ne_zero),
    Padic.valuation_natCast, Padic.norm_p, inv_pow, zpow_neg, zpow_natCast]

/-- The size of the coefficients of `exp(X + X^p / p)`. -/
noncomputable def coeffBound (hp2 : p ≠ 2) (n : ℕ) : ℝ := ‖gammaCoeff (p := p) hp2 (n % p) (n / p)‖

theorem tendsto_coeffBound (hp2 : p ≠ 2) : Tendsto (coeffBound (p := p) hp2) atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  have h : ∀ᶠ k in atTop, ∀ a ∈ range p, ‖gammaCoeff (p := p) hp2 a k‖ < ε :=
    (eventually_all_finset _).mpr fun a _ =>
      (tendsto_zero_iff_norm_tendsto_zero.mp (tendsto_gammaCoeff hp2 a)).eventually_lt_const hε
  obtain ⟨K, hK⟩ := eventually_atTop.mp h
  refine ⟨p * K, fun n hn => ?_⟩
  rw [dist_zero_right, coeffBound, norm_norm]
  exact hK _ ((Nat.le_div_iff_mul_le hp.out.pos).mpr (by rwa [mul_comm])) _
    (mem_range.mpr (Nat.mod_lt _ hp.out.pos))

theorem norm_pow_mul_dworkCoeff_le (hp2 : p ≠ 2) {n i : ℕ} (h : n ≤ (p - 1) * i) :
    ‖(p : ℚ_[p]) ^ i * (dworkCoeff p n : ℚ)‖ ≤ coeffBound (p := p) hp2 n := by
  set k := n / p with hk
  have hn : n % p + p * k = n := Nat.mod_add_div n p
  have h1 := gammaCoeff_eq hp2 (Nat.mod_lt n hp.out.pos) k
  rw [hn] at h1
  have hp1 : ‖(p : ℚ_[p])‖ ≤ 1 := by exact_mod_cast Padic.norm_int_le_one (p := p) p
  have hv : k + padicValNat p k.factorial ≤ i := by
    have h2 := sub_one_mul_padicValNat_factorial (p := p) k
    have h3 : (p - 1) * (k + padicValNat p k.factorial) ≤ (p - 1) * i := by
      have h4 : (p - 1) * k + k = p * k := by
        rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hp.out.one_lt.le]
      have h5 := Nat.digit_sum_le p k
      rw [mul_add]; omega
    exact Nat.le_of_mul_le_mul_left h3 (by have := hp.out.one_lt; omega)
  obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hv
  rw [coeffBound, ← padic_norm_e_of_padicInt, h1, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_neg,
    norm_factorial, pow_add, pow_add]
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  exact mul_le_of_le_one_right (by positivity) (pow_le_one₀ (norm_nonneg _) hp1)

/-- Rising factorials at `p`-adic integers. -/
noncomputable def rising (k : ℕ) (x : ℤ_[p]) : ℚ_[p] := ((ascPochhammer ℤ_[p] k).eval x : ℤ_[p])

theorem norm_rising_le (k : ℕ) (x : ℤ_[p]) : ‖rising k x‖ ≤ ‖(k.factorial : ℚ_[p])‖ := by
  have := norm_ascPochhammer_le k x
  rwa [← padic_norm_e_of_padicInt, ← padic_norm_e_of_padicInt, PadicInt.coe_natCast] at this

theorem rising_zero (x : ℤ_[p]) : rising 0 x = 1 := by simp [rising]

theorem rising_succ (k : ℕ) (x : ℤ_[p]) : rising (k + 1) x = rising k x * ((x : ℚ_[p]) + k) := by
  rw [rising, rising, ascPochhammer_succ_eval]; push_cast; rfl

theorem rising_succ' (k : ℕ) (x : ℤ_[p]) : rising (k + 1) x = (x : ℚ_[p]) * rising k (x + 1) := by
  rw [rising, rising, ascPochhammer_succ_left]; simp

/-- `C(-t, k) b_k = p^k t(t+1)⋯(t+k-1) c_{a + p k}`. -/
theorem mahler_neg_mul_gammaCoeff (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) (t : ℤ_[p]) :
    ((mahler k (-t) * gammaCoeff hp2 a k : ℤ_[p]) : ℚ_[p])
      = (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) := by
  have h : (k.factorial : ℤ_[p]) * mahler k (-t) = (-1) ^ k * (ascPochhammer ℤ_[p] k).eval t := by
    rw [mahler_apply, Ring.choose_neg, Units.smul_def, zsmul_eq_mul, mul_left_comm, Ring.choose,
      ← nsmul_eq_mul (k.factorial)]
    rw [Ring.factorial_nsmul_multichoose_eq_ascPochhammer, Polynomial.ascPochhammer_smeval_eq_eval]
    congr 1
    · rw [Int.negOnePow_def]; simp
    · congr 1; ring
  have h1 := congrArg ((↑) : ℤ_[p] → ℚ_[p]) h
  push_cast at h1
  rw [PadicInt.coe_mul, gammaCoeff_eq hp2 ha, neg_pow, rising]
  have h2 : ((-1 : ℚ_[p]) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; norm_num
  linear_combination ((-1) ^ k * (p : ℚ_[p]) ^ k * (dworkCoeff p (a + p * k) : ℚ)) * h1
    + ((p : ℚ_[p]) ^ k * ((ascPochhammer ℤ_[p] k).eval t : ℤ_[p]) * (dworkCoeff p (a + p * k) : ℚ)) * h2

/-- `Σ_k p^k t(t+1)⋯(t+k-1) c_{a + p k} = Γ_p(p t - a)`. -/
theorem hasSum_rising (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (t : ℤ_[p]) :
    HasSum (fun k => (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ))
      (gammaZp hp2 (p * t - a) : ℚ_[p]) := by
  have h := (hasSum_gammaCoeff hp2 a (-t)).map (PadicInt.Coe.ringHom (p := p)).toAddMonoidHom
    continuous_subtype_val
  convert h using 1
  · ext k; exact (mahler_neg_mul_gammaCoeff hp2 ha k t).symm
  · change _ = ((gammaZp hp2 _ : ℤ_[p]) : ℚ_[p])
    congr 2; ring
end MoritaGamma
