import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic
import QOU.Core.QExpEntire

/-!
# QOU.QExpEntire — the q-exponential is entire (the Wick-rotation licence): the archimedean step

The algebraic part of this module lives in `QOU.Core.QExpEntire` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: for $q > 1$ the $q$-exponential series converges at every complex point. Its coefficients and their recursion are algebraic and live in Core.

Archimedean step: T2 qExpTerm_summable
-/

namespace QOU.QExp

open Filter Topology

noncomputable section

variable {q : ℝ}

/-- **The q-exponential is entire.**  For `q > 1` the series
`∑ xⁿ / [n]_q!` is summable for every `x : ℂ` — the analytic fact that
licenses the categorical Wick rotation `F(ξ) = L(iξ)`. -/
theorem qExpTerm_summable (hq : 1 < q) (x : ℂ) : Summable (qExpTerm q x) := by
  have hx : (0 : ℝ) ≤ ‖x‖ := norm_nonneg x
  have htend : Tendsto (fun n : ℕ => q ^ n) atTop atTop :=
    tendsto_pow_atTop_atTop_of_one_lt hq
  have hev : ∀ᶠ n in atTop, 2 * ‖x‖ ≤ q ^ n :=
    htend.eventually_ge_atTop (2 * ‖x‖)
  refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
  filter_upwards [hev] with n hn
  have hfn : 0 < qFact q n := qFact_pos hq n
  have hqnat : 0 < qNat q (n + 1) := qNat_succ_pos hq n
  -- `q ^ n ≤ qNat q (n+1)` gives `2‖x‖ ≤ qNat q (n+1)`.
  have h2x : 2 * ‖x‖ ≤ qNat q (n + 1) := le_trans hn (qNat_succ_ge hq n)
  rw [norm_qExpTerm hq, norm_qExpTerm hq, qFact_succ, pow_succ]
  have hFne : qFact q n ≠ 0 := (qFact_pos hq n).ne'
  rw [div_le_iff₀ (by positivity)]
  have hEq : (1 : ℝ) / 2 * (‖x‖ ^ n / qFact q n) * (qNat q (n + 1) * qFact q n)
      = ‖x‖ ^ n * qNat q (n + 1) / 2 := by
    field_simp
  rw [hEq, le_div_iff₀ (by norm_num : (0 : ℝ) < 2)]
  nlinarith [mul_nonneg (pow_nonneg hx n) (sub_nonneg.mpr h2x)]

end

end QOU.QExp
