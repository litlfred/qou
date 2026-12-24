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

Archimedean step: T3 `norm_dTerm_le`. The remaining 5 statement(s) of this file are one per module in the `QuantumDilog/` chain; import `QOU.Transcendental.Bridges.Periods.QuantumDilog.HasSumNegLogQPochhammer` for all of them.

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


end QOU.Transcendental.Bridges.Periods.QuantumDilog
