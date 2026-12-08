import QOU.Transcendental.QCalculus.HabiroTailAction.Li2InvPhiSq
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `HabiroTailAction`, step 11 of 12: `habiroAction_eq_pi_sq_div_five`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 habiroAction_eq_pi_sq_div_five
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-! ## The resurgent action A₀ = π²/5 -/

/-- Cited input: the closed form of the real integral `∫₀^{ln φ} ln(2 sinh s) ds`,
    `(ln φ)²/2 + (Li₂(φ⁻²) − π²/6)/2`
    (from `ln(2 sinh s) = s + ln(1 − e^{−2s})` and
    `∫₀^x ln(1 − e^{−2s}) ds = (Li₂(e^{−2x}) − π²/6)/2`, `e^{−2 ln φ} = φ⁻²`).
    The left-hand side is Mathlib's interval integral of `s ↦ log (2 sinh s)`; only
    its evaluation through the dilogarithm `Li2` of `ClassicalDilog` is a hypothesis. -/
class LogSinhIntegral extends ClassicalDilog where
  /-- The integral formula, stated for the actual interval integral. -/
  integral_eq :
    (∫ s in (0 : ℝ)..Real.log phi, Real.log (2 * Real.sinh s)) =
      (Real.log phi) ^ 2 / 2 + (Li2 ((phi⁻¹) ^ 2) - π ^ 2 / 6) / 2

/-- The 4₁ Habiro-tail resurgent action `A₀ = -4 ∫₀^{ln φ} ln(2 sinh s) ds`, defined as
    `-4` times Mathlib's interval integral. -/
noncomputable def habiroAction : ℝ :=
  -4 * ∫ s in (0 : ℝ)..Real.log phi, Real.log (2 * Real.sinh s)

/-- **The 4₁ Habiro-tail resurgent action equals `π²/5`.**

    Derived: substitute the integral representation and the *derived* golden
    value `li2_inv_phi_sq`; the `ln²φ` cancels, leaving `π²/5`.  This is the
    archimedean `ρ_∞` action — **distinct** from the geometric (root-of-unity /
    state-integral) action `Vol(4₁)/π ≈ 0.646` (the `ħ ↔ 2πi/N` wall, exact). -/
theorem habiroAction_eq_pi_sq_div_five [d : LogSinhIntegral] :
    habiroAction = π ^ 2 / 5 := by
  unfold habiroAction
  rw [d.integral_eq, li2_inv_phi_sq (d := d.toClassicalDilog)]
  ring

end QOU.QBeta.HabiroTailAction
