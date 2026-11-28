import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# One additive energy scale cannot carry both the electron and the n–p split

Archimedean half of `QOU.Nuclear.ChargeSectorWeights` (`Real.log`, ordering; §7c). The weights
themselves (`Z_n = q⁻² Z_p`, `Z_e`) are proved there; this file takes them as stated.

The energy of a state is `E = −Λ · log Z`, with `Z` its charge-sector weight. Among energies that
are functions of the weight at fixed `q`, this is the only one, up to the scale `Λ`, that is additive
where the weight is multiplicative (split unions; `QOU.QBeta.LogTraceAdditiveEnergy.logEnergy_mul`),
and a Q-value compares free states, so it must be additive. (Operators on `log Z`, such as the Euler
chart of `QOU.Observations.EnergyScaleBridge`, are additive too; the audit treats that chart.) The scale is fixed by CAL-1 on the same functional: `Λ = m_e / (−log Z_e)`.
Then `(m_n − m_p)/m_e = (−log Z_n + log Z_p)/(−log Z_e)`, which this file computes exactly.

* `np_energy_gap`: `Z_n = q⁻² Z_p` gives `E(n) − E(p) = 2Λ log q` (any normalisation).
* `ratioB_eq_third`: normalisation B gives `(m_n − m_p)/m_e = 1/3` for every `q > 1`.
* `ratioA_pos`, `ratioA_lt_two_thirds`: normalisation A gives
  `2 log q / (3 log [2]_q) ∈ (0, 2/3)` for every `q > 1`.
* `ratioA'_lt_two_ninths`: normalisation A′ gives `(2/3) log q / log(q³ + q) ∈ (0, 2/9)`.
* `electron_energy_pos_A`: under A the electron energy is positive (`Z_e = 1/[2]³ < 1`).

Scope (a): these objects and this functional. No measured value is used. The comparison with the
measured split (≈ 2.53) is in the audit, not here.
-/

namespace QOU.Nuclear.ChargeSectorLogEnergy

open Real

/-- `Z_n = q⁻² · Z_p` gives `E(n) − E(p) = 2Λ log q` for `E = −Λ log Z`. -/
theorem np_energy_gap (Λ q Zp : ℝ) (hq : 0 < q) (hZ : 0 < Zp) :
    (-Λ * log (q ^ (-2 : ℤ) * Zp)) - (-Λ * log Zp) = 2 * Λ * log q := by
  rw [log_mul (zpow_pos hq _).ne' hZ.ne', log_zpow]
  push_cast
  ring

/-- Normalisation B: `Z_n/Z_p = q⁻²`, `Z_e = q⁻⁶`, so the ratio is `2 log q / (6 log q) = 1/3`. -/
theorem ratioB_eq_third (q : ℝ) (hq : 1 < q) :
    (2 * log q) / (-log (q ^ (-6 : ℤ))) = 1 / 3 := by
  have hl : 0 < log q := log_pos hq
  rw [log_zpow]
  push_cast
  field_simp
  ring

/-- Normalisation A ratio `2 log q / (3 log [2]_q)`. -/
noncomputable def ratioA (q : ℝ) : ℝ := 2 * log q / (3 * log (q + q⁻¹))

/-- Normalisation A′ ratio `2 log q / (3 log [2]_q + 6 log q)`. -/
noncomputable def ratioA' (q : ℝ) : ℝ := 2 * log q / (3 * log (q + q⁻¹) + 6 * log q)

lemma q_lt_qTwo (q : ℝ) (hq : 0 < q) : q < q + q⁻¹ := by
  have : 0 < q⁻¹ := inv_pos.mpr hq
  linarith

lemma log_q_lt_log_qTwo (q : ℝ) (hq : 0 < q) : log q < log (q + q⁻¹) :=
  log_lt_log hq (q_lt_qTwo q hq)

/-- Under A the electron energy `−log Z_e = 3 log [2]_q` is positive for every `q > 0`. -/
theorem electron_energy_pos_A (q : ℝ) (hq : 0 < q) : 0 < -log (1 / (q + q⁻¹) ^ 3) := by
  have h2 : 1 < q + q⁻¹ := by
    by_cases h : 1 ≤ q
    · have : 0 < q⁻¹ := inv_pos.mpr hq
      linarith
    · push_neg at h
      have : 1 < q⁻¹ := one_lt_inv₀ hq |>.mpr h
      linarith
  rw [one_div, log_inv, neg_neg, log_pow]
  have := log_pos h2
  positivity

theorem ratioA_pos (q : ℝ) (hq : 1 < q) : 0 < ratioA q := by
  have h0 : 0 < q := by linarith
  have hl : 0 < log q := log_pos hq
  have hl2 : 0 < log (q + q⁻¹) := lt_trans hl (log_q_lt_log_qTwo q h0)
  unfold ratioA
  positivity

theorem ratioA_lt_two_thirds (q : ℝ) (hq : 1 < q) : ratioA q < 2 / 3 := by
  have h0 : 0 < q := by linarith
  have hl : 0 < log q := log_pos hq
  have hlt := log_q_lt_log_qTwo q h0
  have hl2 : 0 < log (q + q⁻¹) := lt_trans hl hlt
  unfold ratioA
  rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
  nlinarith

theorem ratioA'_lt_two_ninths (q : ℝ) (hq : 1 < q) : ratioA' q < 2 / 9 := by
  have h0 : 0 < q := by linarith
  have hl : 0 < log q := log_pos hq
  have hlt := log_q_lt_log_qTwo q h0
  have hl2 : 0 < log (q + q⁻¹) := lt_trans hl hlt
  unfold ratioA'
  rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
  nlinarith

end QOU.Nuclear.ChargeSectorLogEnergy
