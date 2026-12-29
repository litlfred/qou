import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.BraidsAndKnots.M1DescentDPPConvergence — the leading Cauchy–Schwarz margin of `M₁`

`M₁(n) = Cov_Planch(Σ_□ h, Σ_□ c²)` is positive for every `n ≥ 3`: this is
`QOU.BraidsAndKnots.FirstOddMoment.m1_pos`, proved with no limit theorem. This file keeps the
comparison of the two limit constants of the Cauchy–Schwarz route: the limit `2√6/5` of the
correlation `ρ_P(n)` is larger than the limit `√(V_D/V_A)` of `σ_D(n)/σ_A(n)`, `V_A = 8/(9π²)`, as soon
as `V_D < 64/(75π²)`.

-- Ref: [ivanov-olshanski2003] V. Ivanov, G. Olshanski, Kerov's central limit theorem (the limits)
-/

namespace QOU.BraidsAndKnots.M1DescentDPPConvergence

/-- **The leading margin is positive, given the ceiling on `V_D`.**

The claim is `sigRatioInf < rhoInf` with `sigRatioInf = √(V_D/V_A)`, `rhoInf = 2√6/5`.
Because `π` cancels in the square, this is exactly `V_D < 64/(75π²)` — and that bound is proved
rigorously (certified interval partial sum + explicit analytic tail majorant,
`wlambda_covariance_epic_M1_VD_ceiling_rigorous.py`: `V_D < 0.0415975 < 0.0864607`). This lemma is the
Lean reduction: given `V_A = 8/(9π²)`, `sigRatioInf² = V_D/V_A`, `rhoInf² = 24/25`
(`CSMarginCorrelationConstant.csMargin_rhoSq_eq`), `0 ≤ rhoInf`, and the ceiling `V_D < 64/(75π²)`,
the strict inequality follows by `π`-cancellation in the square.

-- Ref: [leitner2026] docs/audits/2026-08-29-covariance-kernel-M1-po72-leading-constants.md -/
theorem leading_margin_pos_of_VD_ceiling
    (VA VD sigRatioInf rhoInf p : ℝ)
    (hp : 0 < p)
    (hVA : VA = 8 / (9 * p ^ 2))
    (hceil : VD < 64 / (75 * p ^ 2))
    (hsig : sigRatioInf ^ 2 = VD / VA)
    (hrho2 : rhoInf ^ 2 = 24 / 25)
    (hrhonn : 0 ≤ rhoInf) :
    sigRatioInf < rhoInf := by
  have hsq : sigRatioInf ^ 2 < rhoInf ^ 2 := by
    rw [hsig, hrho2, hVA, div_lt_iff₀ (by positivity)]
    have h : (24 : ℝ) / 25 * (8 / (9 * p ^ 2)) = 64 / (75 * p ^ 2) := by
      field_simp; ring
    rw [h]; exact hceil
  exact lt_of_pow_lt_pow_left₀ 2 hrhonn hsq

end QOU.BraidsAndKnots.M1DescentDPPConvergence
