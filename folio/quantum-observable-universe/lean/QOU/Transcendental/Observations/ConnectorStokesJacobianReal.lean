import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Observations.ConnectorStokesJacobian

/-!
# Transcendental `Real.exp` / `Real.log` Layer of `ConnectorStokesJacobian` (`F(q) = q / (ln q)²`)

Isolates the `HasDerivAt`, `Tendsto`, `Real.sinh`, and `HasSum` theorems of the Stokes Jacobian
behind `QOU/Transcendental/` (`qou-dk7p`), instantiating the ordered-field `1/12` Taylor squeeze
`stokesJacobian_sub_hbar_bounds_alg` from `QOU.Observations.ConnectorStokesJacobian`.
-/

namespace QOU.Observations.ConnectorStokesJacobian

open Real Filter Topology Finset

/-- The Stokes Jacobian `F(q) = q / (ln q)²`. -/
noncomputable def stokesJacobian (q : ℝ) : ℝ := q / (Real.log q) ^ 2

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : ℝ) : ℝ := hbarQAlg q

/-! ## Item 1: the chain rule -/

/-- **Chain rule.** For `q > 1`, `d/dℏ [−Vol / (−log(1 − ℏ))]` at `ℏ = 1 − 1/q`
equals `Vol · q / (ln q)²`. -/
theorem stokesJacobian_hasDerivAt (V q : ℝ) (hq : 1 < q) :
    HasDerivAt (fun h : ℝ => -V / (-Real.log (1 - h)))
      (V * stokesJacobian q) (hbarQ q) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h1 : 1 - hbarQ q = 1 / q := by rw [hbarQ, hbarQAlg_eq_one_sub_div]; ring
  have hne1 : 1 - hbarQ q ≠ 0 := by rw [h1]; positivity
  have hlog : Real.log (1 - hbarQ q) = -Real.log q := by
    rw [h1, one_div, Real.log_inv]
  have hlogq : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have hsub : HasDerivAt (fun h : ℝ => 1 - h) (-1) (hbarQ q) := by
    simpa using (hasDerivAt_id (hbarQ q)).const_sub 1
  have hl : HasDerivAt (fun h : ℝ => -Real.log (1 - h)) (-((-1) / (1 - hbarQ q)))
      (hbarQ q) := (hsub.log hne1).neg
  have hden : -Real.log (1 - hbarQ q) ≠ 0 := by rw [hlog]; simpa using hlogq
  have hd := (hasDerivAt_const (hbarQ q) (-V)).div hl hden
  refine hd.congr_deriv ?_
  rw [hlog, h1]
  unfold stokesJacobian
  field_simp
  ring

/-! ## Item 2: the `1/12` asymptotic (via `stokesJacobian_sub_hbar_bounds_alg`) -/

/-- **Two-sided bound** (item 2). For `x > 0`, `eˣ/x² − 1/(1 − e⁻ˣ)² ≥ 1/12`;
for `0 < x ≤ 1/2` also `≤ 1/12 + x/4`. -/
theorem stokesJacobian_sub_hbar_bounds {x : ℝ} (hx : 0 < x) :
    1 / 12 ≤ Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 ∧
      (x ≤ 1 / 2 → Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2 ≤ 1 / 12 + x / 4) := by
  have remainder_nonneg : 0 ≤ Real.exp x - 1 - taylor4 x := by
    have h := Real.sum_le_exp_of_nonneg hx.le 5
    simp [Finset.sum_range_succ, Nat.factorial, taylor4] at h ⊢
    linarith
  have remainder_le : x ≤ 1 / 2 → Real.exp x - 1 - taylor4 x ≤ x ^ 5 / 100 := by
    intro hx2
    have h := Real.exp_bound' hx.le (by linarith : x ≤ 1) (n := 5) (by norm_num)
    simp [Finset.sum_range_succ, Nat.factorial, taylor4] at h ⊢
    nlinarith [pow_nonneg hx.le 5]
  have h := stokesJacobian_sub_hbar_bounds_alg (E := Real.exp x) hx remainder_nonneg remainder_le
  rwa [← Real.exp_neg] at h

/-- **`x → 0⁺` limit** (item 2): `eˣ/x² − 1/(1 − e⁻ˣ)² → 1/12`. -/
theorem tendsto_exp_div_sq_sub_hbar :
    Tendsto (fun x : ℝ => Real.exp x / x ^ 2 - 1 / (1 - Real.exp (-x)) ^ 2)
      (𝓝[>] 0) (𝓝 (1 / 12)) := by
  have hup : Tendsto (fun x : ℝ => 1 / 12 + x / 4) (𝓝[>] 0) (𝓝 (1 / 12)) := by
    have : Tendsto (fun x : ℝ => 1 / 12 + x / 4) (𝓝 0) (𝓝 (1 / 12 + 0 / 4)) :=
      tendsto_const_nhds.add (tendsto_id.div_const 4)
    simpa using this.mono_left nhdsWithin_le_nhds
  have hev : ∀ᶠ x in 𝓝[>] (0 : ℝ), x ∈ Set.Ioo 0 (1 / 2) :=
    Ioo_mem_nhdsGT (by norm_num)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
  · filter_upwards [hev] with x hx
    exact (stokesJacobian_sub_hbar_bounds hx.1).1
  · filter_upwards [hev] with x hx
    exact (stokesJacobian_sub_hbar_bounds hx.1).2 hx.2.le

/-- **`q → 1⁺` limit** (item 2): `q/(ln q)² − 1/ℏ_q² → 1/12`. -/
theorem tendsto_stokesJacobian_sub_hbar :
    Tendsto (fun q : ℝ => stokesJacobian q - 1 / hbarQ q ^ 2) (𝓝[>] 1) (𝓝 (1 / 12)) := by
  have hlog : Tendsto Real.log (𝓝[>] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
    · have h := (Real.continuousAt_log one_ne_zero).tendsto
      rw [Real.log_one] at h
      exact h.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with q hq
      exact Real.log_pos hq
  have hc := tendsto_exp_div_sq_sub_hbar.comp hlog
  refine hc.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with q hq
  have hq0 : (0 : ℝ) < q := lt_trans one_pos hq
  simp only [Function.comp]
  have hsub : stokesJacobian q - 1 / hbarQ q ^ 2 =
      Real.exp (Real.log q) / (Real.log q) ^ 2 -
        1 / (1 - Real.exp (-Real.log q)) ^ 2 := by
    unfold stokesJacobian
    simp only [hbarQ, hbarQAlg_eq_one_sub_div]
    rw [Real.exp_log hq0, Real.exp_neg, Real.exp_log hq0, one_div q]
  rw [hsub]

/-! ## Item 4: signs -/

/-- `F(q) > 0` for `q > 1`. -/
theorem stokesJacobian_pos {q : ℝ} (hq : 1 < q) : 0 < stokesJacobian q := by
  have : 0 < Real.log q := Real.log_pos hq
  unfold stokesJacobian; positivity

/-- `F(q) − 1/ℏ_q² ≥ 1/12` for every `q > 1`. -/
theorem stokesJacobian_sub_hbar_ge {q : ℝ} (hq : 1 < q) :
    1 / 12 ≤ stokesJacobian q - 1 / hbarQ q ^ 2 := by
  have hq0 : (0 : ℝ) < q := lt_trans one_pos hq
  have hsub : stokesJacobian q - 1 / hbarQ q ^ 2 =
      Real.exp (Real.log q) / (Real.log q) ^ 2 -
        1 / (1 - Real.exp (-Real.log q)) ^ 2 := by
    unfold stokesJacobian
    simp only [hbarQ, hbarQAlg_eq_one_sub_div]
    rw [Real.exp_log hq0, Real.exp_neg, Real.exp_log hq0, one_div q]
  rw [hsub]
  exact (stokesJacobian_sub_hbar_bounds (Real.log_pos hq)).1

/-- `F(q) > 1/ℏ_q²` for every `q > 1`. -/
theorem stokesJacobian_gt_inv_hbar_sq {q : ℝ} (hq : 1 < q) :
    1 / hbarQ q ^ 2 < stokesJacobian q := by
  have := stokesJacobian_sub_hbar_ge hq
  linarith

/-! ## Item 5: the `Â²` factorisation of `1/ℏ_q²` -/

/-- The `Â` generating function `Â(x) = (x/2) / sinh(x/2)`. -/
noncomputable def Ahat (x : ℝ) : ℝ := (x / 2) / Real.sinh (x / 2)

/-- **`Â²` identity.** For real `t ≠ 0`, `1/(1 − e⁻ᵗ)² = eᵗ/t² · Â(t)²`. -/
theorem inv_one_sub_exp_neg_sq_eq {t : ℝ} (ht : t ≠ 0) :
    1 / (1 - Real.exp (-t)) ^ 2 = Real.exp t / t ^ 2 * Ahat t ^ 2 := by
  unfold Ahat
  have ha : 0 < Real.exp (t / 2) := Real.exp_pos _
  have hsh : Real.sinh (t / 2) ≠ 0 := by
    have h2 : t / 2 ≠ 0 := by intro h; apply ht; linarith
    exact Real.sinh_ne_zero.mpr h2
  have h1 : 1 - Real.exp (-t) ≠ 0 := by
    intro h
    have : Real.exp (-t) = Real.exp 0 := by rw [Real.exp_zero]; linarith
    exact ht (by simpa using Real.exp_injective this)
  have hsinh : Real.sinh (t / 2) = (Real.exp (t / 2) - (Real.exp (t / 2))⁻¹) / 2 := by
    rw [Real.sinh_eq, Real.exp_neg]
  have he : Real.exp t = Real.exp (t / 2) ^ 2 := by
    rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
  have hen : Real.exp (-t) = ((Real.exp (t / 2))⁻¹) ^ 2 := by
    rw [Real.exp_neg, he, inv_pow]
  rw [hsinh] at hsh ⊢
  rw [hen] at h1 ⊢
  rw [he]
  have hd : rexp (t / 2) - (rexp (t / 2))⁻¹ ≠ 0 := by intro hd; apply hsh; rw [hd, zero_div]
  have h := inv_one_sub_sq_eq_ahat_sq_alg (K := ℝ) (u := rexp (t / 2)) (t := t)
    (IsUnit.mk0 _ ha.ne') (IsUnit.mk0 _ ht) (IsUnit.mk0 _ two_ne_zero)
    (by rw [Ring.inverse_eq_inv']; exact IsUnit.mk0 _ hd)
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using h

/-- **`q`-form.** For `q > 1`, `1/ℏ_q² = F(q) · Â(ln q)²`. -/
theorem inv_hbarQ_sq_eq_stokesJacobian_mul_Ahat_sq {q : ℝ} (hq : 1 < q) :
    1 / hbarQ q ^ 2 = stokesJacobian q * Ahat (Real.log q) ^ 2 := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have hl : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have h := inv_one_sub_exp_neg_sq_eq hl
  rw [Real.exp_neg, Real.exp_log hq0] at h
  simp only [hbarQ, hbarQAlg_eq_one_sub_div]
  unfold stokesJacobian
  rw [one_div q, h]

/-! ## Item 6: lattice sum versus integral -/

/-- `Σ_{n ≥ 0} q^{-n} = 1/ℏ_q` for `q > 1`. -/
theorem hasSum_inv_pow_inv_hbarQ {q : ℝ} (hq : 1 < q) :
    HasSum (fun n : ℕ => (q⁻¹) ^ n) (hbarQ q)⁻¹ := by
  have h0 : 0 ≤ q⁻¹ := inv_nonneg.2 (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h := hasSum_geometric_of_lt_one h0 h1
  simp only [hbarQ, hbarQAlg_eq_one_sub_div]
  rw [one_div]
  exact h

/-- `Σ_{n ≥ 0} (n + 1) q^{-n} = 1/ℏ_q²` for `q > 1`. -/
theorem hasSum_succ_mul_inv_pow_inv_hbarQ_sq {q : ℝ} (hq : 1 < q) :
    HasSum (fun n : ℕ => ((n : ℝ) + 1) * (q⁻¹) ^ n) ((hbarQ q)⁻¹ ^ 2) := by
  have h0 : 0 ≤ q⁻¹ := inv_nonneg.2 (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hn : ‖q⁻¹‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg h0]; exact h1
  have hA := hasSum_coe_mul_geometric_of_norm_lt_one hn
  have hB := hasSum_geometric_of_lt_one h0 h1
  have hne : (1 : ℝ) - q⁻¹ ≠ 0 := by linarith
  have hsum := hA.add hB
  have hf : (fun n : ℕ => ((n : ℝ) + 1) * (q⁻¹) ^ n)
      = fun n : ℕ => (n : ℝ) * (q⁻¹) ^ n + (q⁻¹) ^ n := by
    funext n; ring
  rw [hf]
  convert hsum using 1
  simp only [hbarQ, hbarQAlg_eq_one_sub_div]
  rw [one_div]
  field_simp
  ring

end QOU.Observations.ConnectorStokesJacobian
