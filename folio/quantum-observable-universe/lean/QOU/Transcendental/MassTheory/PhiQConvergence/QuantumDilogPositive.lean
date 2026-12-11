import QOU.Transcendental.MassTheory.PhiQConvergence.QuantumDilogMultipliable
import QOU.Core.QuantumDilogDenomPos
import Mathlib.Analysis.SpecialFunctions.Log.Summable

/-!
# `PhiQConvergence`: the quantum dilogarithm is positive

Split from `QuantumDilogMultipliable.lean` so that each module carries one archimedean step
(per-theorem strangler, `qou-lean-rules` §7e). The positivity of every factor is algebraic and
lives in Core (`QOU.Core.QuantumDilogDenomPos`, over a strictly ordered commutative ring); the
only analytic step here is summing the logarithms of the factors.

Archimedean step: T2 quantumDilog_converges_pos
-/

namespace QOU.MassEndomorphism.PhiQConvergence

/-- **The quantum dilogarithm converges to a positive (hence non-zero) real.**
    For `1 < q` and `|z| < q` the product `Φ_q(z) = ∏_{k≥1} (1 - q^{-k} z)⁻¹`
    is `Multipliable` (`quantumDilog_multipliable`) and its value is `> 0`.

    Why: write `a_k = q^{-(k+1)} z`. Every factor `(1 - a_k)⁻¹` is positive, because its
    denominator is (`quantumDilog_denom_pos`, with `u = q⁻¹`). The logarithm of a factor is
    `-log (1 + (-a_k))`, and these are summable because the `a_k` are (a geometric series,
    `summable_quantumDilog_terms`). A product of positive factors whose logarithms are summable
    equals `exp` of the sum of the logarithms (`Real.rexp_tsum_eq_tprod`), and `exp` is
    positive. -/
-- Ref: [habiro2004cyclotomic] q-Pochhammer convergence
theorem quantumDilog_converges_pos {q z : ℝ} (hq : 1 < q) (hz : |z| < q) :
    Multipliable (fun k : ℕ => (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹) ∧
      0 < ∏' k : ℕ, (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ := by
  have hq0 : 0 < q := zero_lt_one.trans hq
  have hpow : ∀ k : ℕ, q ^ (-((k : ℤ) + 1)) = q⁻¹ ^ (k + 1) := fun k => by
    rw [show -((k : ℤ) + 1) = -((k + 1 : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast,
      inv_pow]
  have hfac : ∀ k : ℕ, 0 < (1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹ := fun k => by
    rw [hpow]
    exact inv_pos.mpr
      (quantumDilog_denom_pos (inv_mul_cancel₀ hq0.ne') (inv_pos.mpr hq0) hq hz k)
  refine ⟨quantumDilog_multipliable hq hz, ?_⟩
  have hlog : Summable (fun k : ℕ => Real.log ((1 - q ^ (-((k : ℤ) + 1)) * z)⁻¹)) :=
    (Real.summable_log_one_add_of_summable (summable_quantumDilog_terms (z := z) hq).neg).neg.congr
      (fun k => by rw [Real.log_inv, sub_eq_add_neg])
  rw [← Real.rexp_tsum_eq_tprod hfac hlog]
  exact Real.exp_pos _

end QOU.MassEndomorphism.PhiQConvergence
