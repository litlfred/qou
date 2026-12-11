import QOU.Transcendental.MassTheory.PhiQConvergence.QuantumDilogDenomMultipliable

/-!
# `PhiQConvergence`, step 4 of 5: `quantumDilog_multipliable`

Split from `QOU.Transcendental.MassTheory.PhiQConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiQConvergence.lean`.

Archimedean step: T2 quantumDilog_multipliable
-/

namespace QOU.MassEndomorphism.PhiQConvergence

/-- The deviations `g k = (1 - q^{-(k+1)} z)⁻¹ - 1` of the Φ_q factors from `1`
    are summable for `1 < q`, `|z| < q`: every denominator is at least
    `c = 1 - |z|/q > 0`, so `|g k| ≤ |q^{-(k+1)} z| / c`, a geometric bound. -/
theorem quantumDilog_deviation_summable {q z : ℝ} (hq : 1 < q) (hz : |z| < q) :
    Summable (fun k : ℕ => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ - 1) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq_ne : q ≠ 0 := hq_pos.ne'
  -- `c = 1 - |z|/q` is a positive lower bound for every denominator.
  have hzq_lt_one : |z| / q < 1 := (div_lt_one hq_pos).mpr hz
  set c : ℝ := 1 - |z| / q with hc_def
  have hc_pos : 0 < c := by rw [hc_def]; linarith
  -- For each `k`, `|a k| ≤ |z| / q`, hence `1 - a k ≥ c > 0`.
  have hden_ge : ∀ k : ℕ, c ≤ 1 - q ^ (-((k : ℤ) + 1)) * z := by
    intro k
    have hpow_pos : 0 < q ^ (-((k : ℤ) + 1)) := zpow_pos hq_pos _
    -- `q^(-(k+1)) ≤ q^(-1) = 1/q`  (since `-(k+1) ≤ -1` and `q ≥ 1`)
    have hpow_le : q ^ (-((k : ℤ) + 1)) ≤ q ^ (-1 : ℤ) :=
      zpow_le_zpow_right₀ hq.le (by omega)
    have hq_inv_eq : q ^ (-1 : ℤ) = 1 / q := by
      rw [zpow_neg_one, one_div]
    have hpow_le' : q ^ (-((k : ℤ) + 1)) ≤ 1 / q := by
      rw [← hq_inv_eq]; exact hpow_le
    -- `a k = q^(-(k+1)) z ≤ q^(-(k+1)) |z| ≤ (1/q) |z| = |z|/q`
    have hak_le : q ^ (-((k : ℤ) + 1)) * z ≤ |z| / q := by
      calc q ^ (-((k : ℤ) + 1)) * z
          ≤ q ^ (-((k : ℤ) + 1)) * |z| := by
            apply mul_le_mul_of_nonneg_left (le_abs_self z) hpow_pos.le
        _ ≤ (1 / q) * |z| := by
            apply mul_le_mul_of_nonneg_right hpow_le' (abs_nonneg z)
        _ = |z| / q := by ring
    rw [hc_def]; linarith
  -- Define the deviation `g k = (1 - a k)⁻¹ - 1` and prove its summability.
  set g : ℕ → ℝ := fun k => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ - 1 with hg_def
  show Summable g
  -- comparison: `|g k| ≤ (1/c) * |a k|`
  have hbound : ∀ k : ℕ, ‖g k‖ ≤ (1 / c) * ‖q ^ (-((k : ℤ) + 1)) * z‖ := by
    intro k
    have hden_pos : 0 < 1 - q ^ (-((k : ℤ) + 1)) * z := lt_of_lt_of_le hc_pos (hden_ge k)
    have hden_ne : (1 - q ^ (-((k : ℤ) + 1)) * z) ≠ 0 := hden_pos.ne'
    -- `g k = a k / (1 - a k)`
    have hgk : g k = (q ^ (-((k : ℤ) + 1)) * z) / (1 - q ^ (-((k : ℤ) + 1)) * z) := by
      rw [hg_def]; field_simp; ring
    rw [hgk, Real.norm_eq_abs, abs_div]
    rw [abs_of_pos hden_pos]
    rw [div_le_iff₀ hden_pos]
    rw [one_div, ← div_eq_inv_mul, Real.norm_eq_abs]
    rw [div_mul_eq_mul_div, le_div_iff₀ hc_pos]
    -- goal: |a k| * c ≤ |a k| * (1 - a k)
    apply mul_le_mul_of_nonneg_left (hden_ge k) (abs_nonneg _)
  -- `(1/c) • |a|` is summable, so `g` is summable by comparison.
  have hsum_abs : Summable (fun k : ℕ => (1 / c) * ‖q ^ (-((k : ℤ) + 1)) * z‖) :=
    ((summable_quantumDilog_terms (z := z) hq).norm).mul_left (1 / c)
  exact Summable.of_norm_bounded hsum_abs hbound

/-- **Brane-tower convergence half of Gap 4.**
    For `1 < q` and `|z| < q`, the q-dilogarithm / q-Pochhammer product

      Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)^{-1}

    is `Multipliable`: its deviations from `1` are summable
    (`quantumDilog_deviation_summable`), so `Real.multipliable_one_add_of_summable`
    applies. That the value is non-zero (indeed positive) is
    `quantumDilog_converges_pos`. -/
-- Ref: [leitner2026] prop:beta-decay-energy-scale §"calibration cross-check"
-- Ref: [habiro2004cyclotomic] q-Pochhammer convergence
theorem quantumDilog_multipliable {q z : ℝ} (hq : 1 < q) (hz : |z| < q) :
    Multipliable (fun k : ℕ => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹) :=
  (Real.multipliable_one_add_of_summable (quantumDilog_deviation_summable hq hz)).congr
    (fun k => by ring)

/-- Every Φ_q factor `(1 - q^{-(k+1)} z)⁻¹` is positive for `1 < q`, `|z| < q`. -/
theorem quantumDilog_factor_pos {q z : ℝ} (hq : 1 < q) (hz : |z| < q) (k : ℕ) :
    0 < (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hpow_pos : 0 < q ^ (-((k : ℤ) + 1)) := zpow_pos hq_pos _
  have hpow_le : q ^ (-((k : ℤ) + 1)) ≤ q ^ (-1 : ℤ) :=
    zpow_le_zpow_right₀ hq.le (by omega)
  have hinv : q ^ (-1 : ℤ) * q = 1 := by rw [zpow_neg_one]; exact inv_mul_cancel₀ hq_pos.ne'
  have h1 : q ^ (-((k : ℤ) + 1)) * z ≤ q ^ (-((k : ℤ) + 1)) * |z| :=
    mul_le_mul_of_nonneg_left (le_abs_self z) hpow_pos.le
  have h2 : q ^ (-((k : ℤ) + 1)) * |z| < q ^ (-1 : ℤ) * q := by
    calc q ^ (-((k : ℤ) + 1)) * |z| ≤ q ^ (-1 : ℤ) * |z| :=
          mul_le_mul_of_nonneg_right hpow_le (abs_nonneg z)
      _ < q ^ (-1 : ℤ) * q :=
          mul_lt_mul_of_pos_left hz (zpow_pos hq_pos _)
  exact inv_pos.mpr (by linarith)

/-- **The quantum dilogarithm converges to a positive (hence non-zero) real.**
    For `1 < q` and `|z| < q` the product `Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)⁻¹`
    is `Multipliable` and its value is `> 0`. Positivity: every factor is
    positive and the logs of the factors, `log (1 + g k)`, are summable
    because the deviations `g k` are; so the product equals
    `exp (∑ log (1 + g k)) > 0` (`Real.rexp_tsum_eq_tprod`). -/
theorem quantumDilog_converges_pos {q z : ℝ} (hq : 1 < q) (hz : |z| < q) :
    Multipliable (fun k : ℕ => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹) ∧
      0 < ∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ := by
  refine ⟨quantumDilog_multipliable hq hz, ?_⟩
  have hlog : Summable (fun k : ℕ => Real.log ((1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹)) :=
    (Real.summable_log_one_add_of_summable (quantumDilog_deviation_summable hq hz)).congr
      (fun k => by ring_nf)
  rw [← Real.rexp_tsum_eq_tprod (quantumDilog_factor_pos hq hz) hlog]
  exact Real.exp_pos _

end QOU.MassEndomorphism.PhiQConvergence
