import QOU.Core.QDifferenceHypertranscendence
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.Transcendental.Bridges.Periods.QuantumDilog — `−log (w; p)_∞` names the `Li_{2,p}` cut

Bean `qou-tnz1` (bridges sub-KG, one naming bridge per transcendental function; owner card
"Build the tiny-Transcendental layout", 2026-12-04). The q-Pochhammer symbol
`(w; p)_∞ = ∏_{j ≥ 0} (1 − p^j w)` is the building block of the Faddeev quantum
dilogarithm `Φ_b` and of the corpus `Φ_q(z) = ∏_{k ≥ 1} (1 − q^{−k} z)^{−1}`
(`QOU.MassEndomorphism.PhiQConvergence`), which is `(p z; p)_∞^{−1}` with `p = q^{−1}`.
Mathlib has neither, so the bridge names its logarithm through `Real.log`.

Human statement: for rational `0 < p < 1` and rational `|w| < 1`,

  `Σ_{j ≥ 0} −log(1 − p^j w) = value (qDilogStep p w)`,

the real point of the located cut of the quantum-dilogarithm partial sums
`Li_{2,p}^{(n)}(w) = Σ_{k<n} w^{k+1} / ((k+1)(1 − p^{k+1}))`, whose tower and rate are
algebraic (`QOU.Core.QDifferenceHypertranscendence.qDilogStep`, error at most
`|w|^{n+1} / ((1 − p)(1 − |w|))` after `n` terms).

The proof compares two orders of summation of one absolutely summable double series
`(p^j w)^{k+1}/(k+1)`: summed over `k` it is `−log(1 − p^j w)` (Mercator), summed over `j` it
is `w^{k+1}/((k+1)(1 − p^{k+1}))` (geometric series). Classical: Euler's logarithmic form of
the q-Pochhammer product (Gasper–Rahman, *Basic Hypergeometric Series*, §1.3).

Archimedean step: T2 hasSum_neg_log_qPochhammer

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.QuantumDilog

open QOU.Core.QDifferenceHypertranscendence QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset Polynomial

/-- The double series `(p^j w)^{k+1}/(k+1)`, indexed by `(j, k)`. -/
noncomputable def dTerm (p w : ℝ) (jk : ℕ × ℕ) : ℝ :=
  (p ^ jk.1 * w) ^ (jk.2 + 1) / ((jk.2 : ℝ) + 1)

theorem norm_dTerm_le {p w : ℝ} (h0 : 0 ≤ p) (h1 : p ≤ 1) (jk : ℕ × ℕ) :
    ‖dTerm p w jk‖ ≤ ‖p ^ jk.1‖ * ‖|w| ^ (jk.2 + 1)‖ := by
  obtain ⟨j, k⟩ := jk
  simp only [dTerm, Real.norm_eq_abs, abs_div, abs_pow, abs_mul, abs_abs]
  have hk : (1 : ℝ) ≤ |(k : ℝ) + 1| := by
    rw [abs_of_pos (by positivity)]; have := (Nat.cast_nonneg k : (0 : ℝ) ≤ k); linarith
  have hpj : |p| ^ j ≤ 1 := pow_le_one₀ (abs_nonneg p) (by rw [abs_of_nonneg h0]; exact h1)
  calc (|p| ^ j * |w|) ^ (k + 1) / |(k : ℝ) + 1|
      ≤ (|p| ^ j * |w|) ^ (k + 1) := div_le_self (by positivity) hk
    _ = (|p| ^ j) ^ (k + 1) * |w| ^ (k + 1) := mul_pow _ _ _
    _ ≤ (|p| ^ j) ^ 1 * |w| ^ (k + 1) :=
        mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one (by positivity) hpj (by omega))
          (by positivity)
    _ = |p| ^ j * |w| ^ (k + 1) := by rw [pow_one]

/-- The double series is absolutely summable for `0 ≤ p < 1`, `|w| < 1`. -/
theorem summable_dTerm {p w : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (hw : |w| < 1) :
    Summable (dTerm p w) := by
  have hp : Summable fun j : ℕ => ‖p ^ j‖ := by
    simpa [Real.norm_eq_abs, abs_pow, abs_of_nonneg h0] using
      summable_geometric_of_lt_one h0 h1
  have hw' : Summable fun k : ℕ => ‖|w| ^ (k + 1)‖ := by
    have := (summable_geometric_of_lt_one (abs_nonneg w) hw).mul_left |w|
    simpa [Real.norm_eq_abs, abs_pow, abs_abs, pow_succ, mul_comm] using this
  have hprod := summable_mul_of_summable_norm hp hw'
  refine Summable.of_norm_bounded ?_ (norm_dTerm_le h0 h1.le)
  simpa [norm_mul, Real.norm_eq_abs, abs_pow, abs_of_nonneg h0, abs_abs] using hprod

/-- Summed over `k`: the Mercator series gives `−log(1 − p^j w)`. -/
theorem hasSum_dTerm_k {p w : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (hw : |w| < 1) (j : ℕ) :
    HasSum (fun k => dTerm p w (j, k)) (-Real.log (1 - p ^ j * w)) := by
  have hx : |p ^ j * w| < 1 := by
    rw [abs_mul, abs_pow, abs_of_nonneg h0]
    calc p ^ j * |w| ≤ 1 * |w| := by gcongr; exact pow_le_one₀ h0 h1.le
      _ < 1 := by rw [one_mul]; exact hw
  simpa [dTerm] using Real.hasSum_pow_div_log_of_abs_lt_one hx

/-- Summed over `j`: the geometric series gives `w^{k+1}/((k+1)(1 − p^{k+1}))`. -/
theorem hasSum_dTerm_j {p w : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (k : ℕ) :
    HasSum (fun j => dTerm p w (j, k))
      (w ^ (k + 1) / (((k : ℝ) + 1) * (1 - p ^ (k + 1)))) := by
  have hr0 : 0 ≤ p ^ (k + 1) := pow_nonneg h0 _
  have hr1 : p ^ (k + 1) < 1 := pow_lt_one₀ h0 h1 (Nat.succ_ne_zero k)
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_right (w ^ (k + 1) / ((k : ℝ) + 1))
  have hne : (1 : ℝ) - p ^ (k + 1) ≠ 0 := by linarith
  have hk : ((k : ℝ) + 1) ≠ 0 := by positivity
  convert hg using 1
  · funext j
    simp only [dTerm]
    rw [mul_pow, ← pow_mul, mul_comm j (k + 1), pow_mul]
    ring
  · field_simp

/-- The `Li_{2,p}` series in `ℝ` sums to the realised cut. -/
theorem hasSum_qDilog_value {p : ℚ} (h0 : 0 < p) (h1 : p < 1) (w : ℚ) (hw : |w| < 1) :
    HasSum (fun k : ℕ => (w : ℝ) ^ (k + 1) / (((k : ℝ) + 1) * (1 - (p : ℝ) ^ (k + 1))))
      (value (qDilogStep h0 h1 w hw)) := by
  have h0' : (0 : ℝ) ≤ p := by exact_mod_cast h0.le
  have h1' : (p : ℝ) < 1 := by exact_mod_cast h1
  have hw' : |(w : ℝ)| < 1 := by exact_mod_cast hw
  have hsum : Summable fun k : ℕ =>
      (w : ℝ) ^ (k + 1) / (((k : ℝ) + 1) * (1 - (p : ℝ) ^ (k + 1))) :=
    ((summable_dTerm h0' h1' hw').prod_symm.prod).congr fun k =>
      (hasSum_dTerm_j h0' h1' k).tsum_eq
  have hlim := hsum.hasSum.tendsto_sum_nat
  have h3 := tendsto_realise (qDilogStep h0 h1 w hw)
  have h4 : (fun n => ((qDilogStep h0 h1 w hw).realStage n : ℝ)) = fun n =>
      ∑ k ∈ range n, (w : ℝ) ^ (k + 1) / (((k : ℝ) + 1) * (1 - (p : ℝ) ^ (k + 1))) := by
    funext n
    show (((qDilogPoly p n).eval w : ℚ) : ℝ) = _
    rw [eval_qDilogPoly, qDilogStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [qDilogCoeff]
    push_cast
    ring
  rw [h4] at h3
  rw [tendsto_nhds_unique h3 hlim]
  exact hsum.hasSum

/-- **Bridge.** For rational `0 < p < 1` and `|w| < 1`, `Σ_j −log(1 − p^j w)`, the logarithm
of `(w; p)_∞^{−1}`, is the real point of the located `Li_{2,p}` cut. -/
theorem hasSum_neg_log_qPochhammer {p : ℚ} (h0 : 0 < p) (h1 : p < 1) (w : ℚ) (hw : |w| < 1) :
    HasSum (fun j : ℕ => -Real.log (1 - (p : ℝ) ^ j * w)) (value (qDilogStep h0 h1 w hw)) := by
  have h0' : (0 : ℝ) ≤ p := by exact_mod_cast h0.le
  have h1' : (p : ℝ) < 1 := by exact_mod_cast h1
  have hw' : |(w : ℝ)| < 1 := by exact_mod_cast hw
  have hS := summable_dTerm h0' h1' hw'
  -- summing over `j` first gives the `Li_{2,p}` series, hence the cut value
  have hT : HasSum (dTerm (p : ℝ) w) (value (qDilogStep h0 h1 w hw)) := by
    have hk := hS.prod_symm.hasSum.prod_fiberwise fun k => hasSum_dTerm_j h0' h1' (w := w) k
    have hv := hasSum_qDilog_value h0 h1 w hw
    rw [hv.unique hk]
    exact (Equiv.prodComm ℕ ℕ).hasSum_iff.mp hS.prod_symm.hasSum
  -- summing over `k` first gives `Σ_j −log(1 − p^j w)`
  exact hT.prod_fiberwise fun j => hasSum_dTerm_k h0' h1' hw' j

end QOU.Transcendental.Bridges.Periods.QuantumDilog
