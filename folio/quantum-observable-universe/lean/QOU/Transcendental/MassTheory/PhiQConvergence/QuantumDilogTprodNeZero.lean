import QOU.Transcendental.MassTheory.PhiQConvergence.SummableQuantumDilogTerms
import Mathlib.Analysis.SpecialFunctions.Log.Summable

/-!
# `PhiQConvergence`: the quantum dilogarithm product is non-zero

Companion of `quantumDilog_multipliable` (`QuantumDilogMultipliable.lean`). A
`Multipliable` real product may have value `0` (for instance `∏ 1/2`), so the
convergence statement of `prop:quantum-dilog-convergence` needs this second half:
for `1 < q` and `|z| < q`,

  Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)^{-1} ≠ 0.

Writing each factor as `1 + g k` with `g k = a k / (1 - a k)` and `a k = q^{-(k+1)} z`,
the deviations are absolutely summable (geometric comparison, with the uniform lower
bound `1 - a k ≥ 1 - |z|/q > 0`), and no factor vanishes; Mathlib's
`tprod_one_add_ne_zero_of_summable` (the product is `exp` of the summable series of
`log |1 + g k|`) then gives a non-zero value.

Archimedean step: T2 quantumDilog_tprod_ne_zero
-/

namespace QOU.MassEndomorphism.PhiQConvergence

/-- **The quantum dilogarithm product is non-zero.** For `1 < q` and `|z| < q`,
    `∏' k, (1 - q^{-(k+1)} z)⁻¹ ≠ 0`, and the product is `Multipliable`. -/
-- Ref: [leitner2026] prop:quantum-dilog-convergence
theorem quantumDilog_converges_ne_zero {q z : ℝ} (hq : 1 < q) (hz : |z| < q) :
    Multipliable (fun k : ℕ => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹) ∧
      ∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ ≠ 0 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hzq_lt_one : |z| / q < 1 := (div_lt_one hq_pos).mpr hz
  set c : ℝ := 1 - |z| / q with hc_def
  have hc_pos : 0 < c := by rw [hc_def]; linarith
  have hden_ge : ∀ k : ℕ, c ≤ 1 - q ^ (-((k : ℤ) + 1)) * z := by
    intro k
    have hpow_pos : 0 < q ^ (-((k : ℤ) + 1)) := zpow_pos hq_pos _
    have hpow_le : q ^ (-((k : ℤ) + 1)) ≤ q ^ (-1 : ℤ) :=
      zpow_le_zpow_right₀ hq.le (by omega)
    have hpow_le' : q ^ (-((k : ℤ) + 1)) ≤ 1 / q := by
      rw [zpow_neg_one, ← one_div] at hpow_le; exact hpow_le
    have hak_le : q ^ (-((k : ℤ) + 1)) * z ≤ |z| / q := by
      calc q ^ (-((k : ℤ) + 1)) * z
          ≤ q ^ (-((k : ℤ) + 1)) * |z| :=
            mul_le_mul_of_nonneg_left (le_abs_self z) hpow_pos.le
        _ ≤ (1 / q) * |z| := mul_le_mul_of_nonneg_right hpow_le' (abs_nonneg z)
        _ = |z| / q := by ring
    rw [hc_def]; linarith
  have hden_pos : ∀ k : ℕ, 0 < 1 - q ^ (-((k : ℤ) + 1)) * z :=
    fun k => lt_of_lt_of_le hc_pos (hden_ge k)
  set g : ℕ → ℝ := fun k => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ - 1 with hg_def
  have hbound : ∀ k : ℕ, ‖g k‖ ≤ (1 / c) * ‖q ^ (-((k : ℤ) + 1)) * z‖ := by
    intro k
    have hd := hden_pos k
    have hgk : g k = (q ^ (-((k : ℤ) + 1)) * z) / (1 - q ^ (-((k : ℤ) + 1)) * z) := by
      rw [hg_def]; field_simp; ring
    rw [hgk, Real.norm_eq_abs, abs_div, abs_of_pos hd, div_le_iff₀ hd, one_div,
      ← div_eq_inv_mul, Real.norm_eq_abs, div_mul_eq_mul_div, le_div_iff₀ hc_pos]
    exact mul_le_mul_of_nonneg_left (hden_ge k) (abs_nonneg _)
  have hsum_norm : Summable (fun k : ℕ => ‖g k‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hbound
      (((summable_quantumDilog_terms (z := z) hq).norm).mul_left (1 / c))
  have hfac : ∀ k : ℕ, 1 + g k = (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ := by
    intro k; rw [hg_def]; ring
  have hne : ∀ k : ℕ, 1 + g k ≠ 0 := by
    intro k; rw [hfac k]; exact inv_ne_zero (hden_pos k).ne'
  refine ⟨?_, ?_⟩
  · exact (multipliable_one_add_of_summable hsum_norm).congr hfac
  · have h := tprod_one_add_ne_zero_of_summable hne hsum_norm
    simpa only [hfac] using h

end QOU.MassEndomorphism.PhiQConvergence
