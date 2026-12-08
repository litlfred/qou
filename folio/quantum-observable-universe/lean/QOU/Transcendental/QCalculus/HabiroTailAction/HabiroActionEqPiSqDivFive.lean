import QOU.Transcendental.QCalculus.HabiroTailAction.Li2InvPhiSq

/-!
# `HabiroTailAction`, step 11 of 12: `habiroAction_eq_pi_sq_div_five`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 habiroAction_eq_pi_sq_div_five
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-! ## The resurgent action A₀ = π²/5 -/

/-- Cited input: the `log(2 sinh)` integral representation
    `∫₀^{ln φ} ln(2 sinh s) ds = (ln φ)²/2 + (Li₂(φ⁻²) − π²/6)/2`
    (from `ln(2 sinh s) = s + ln(1 − e^{−2s})` and
    `∫₀^x ln(1 − e^{−2s}) ds = (Li₂(e^{−2x}) − π²/6)/2`, `e^{−2 ln φ} = φ⁻²`). -/
class LogSinhIntegral extends ClassicalDilog where
  /-- `∫₀^{ln φ} ln(2 sinh s) ds`. -/
  integralLogSinh : ℝ
  /-- Its closed form in terms of the golden dilogarithm value. -/
  integral_eq :
    integralLogSinh =
      (Real.log phi) ^ 2 / 2 + (Li2 ((phi⁻¹) ^ 2) - π ^ 2 / 6) / 2

/-- The 4₁ Habiro-tail resurgent action `A₀ = -4 ∫₀^{ln φ} ln(2 sinh s) ds`. -/
noncomputable def habiroAction [d : LogSinhIntegral] : ℝ :=
  -4 * d.integralLogSinh

/-- **The 4₁ Habiro-tail resurgent action equals `π²/5`.**

    Derived: substitute the integral representation and the *derived* golden
    value `li2_inv_phi_sq`; the `ln²φ` cancels, leaving `π²/5`.  This is the
    archimedean `ρ_∞` action — **distinct** from the geometric (root-of-unity /
    state-integral) action `Vol(4₁)/π ≈ 0.646` (the `ħ ↔ 2πi/N` wall, exact). -/
theorem habiroAction_eq_pi_sq_div_five [d : LogSinhIntegral] :
    habiroAction = π ^ 2 / 5 := by
  unfold habiroAction
  rw [d.integral_eq, li2_inv_phi_sq]
  ring

end QOU.QBeta.HabiroTailAction
