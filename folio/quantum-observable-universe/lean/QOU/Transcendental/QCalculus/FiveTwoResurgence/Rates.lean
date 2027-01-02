import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.MathlibExt.StateAxis.RateSum
import QOU.Transcendental.MathlibExt.StateHeight.ReActionNeg

/-!
# The rates in the jumps

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 rates
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateHeight Complex.StateAxis in
/-- `Re e₀ < 0` and `−4 ≤ s + Im e₀ < 0`. -/
theorem rates {z : ℂ} {p c : ℝ} (h : IsCrit z p c) : (expo z).re < 0 ∧ -4 ≤ thirdExpo c + (expo z).im ∧
    thirdExpo c + (expo z).im < 0 := by
  have y0 := (crit_im h.p1 h.p2 h.im).1
  have rs := rate_sum h.cubic h.p1 h.p2 h.im h.re1 h.re2 h.hc
  have ei : (expo z).im = (action 1 2 0 z).im - Real.pi / 8 := by simp [expo]
  have ev : (expo z).re = (action 1 2 0 z).re := by simp [expo]
  have es : upper 2 (-1) (-1 + c * I) - Real.pi / 4 = thirdExpo c := rfl
  rw [← ei, es] at rs
  exact ⟨ev ▸ re_action_neg (by linarith [h.re1]) (by linarith [h.re2]) (by linarith), rs⟩

end QOU.QCalculus.FiveTwoResurgence
