import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay

/-!
# The `masterErr` rate: `N · masterErr N ≤ 30 (1 + log N)`

Small-argument Clausen bound `0 ≤ clausen θ ≤ θ(1 + log π) − θ log θ` on `[0, π]`
(monotonicity, with derivative `log(2π sin(θ/2)/θ) ≥ log 2` by Jordan), and the
logarithmic rate of the master Riemann-sum error used by the Whitehead tail bound.

Archimedean step: T3 `continuous_clausenGap`. The remaining 5 statement(s) of this file are one per module in the `WhiteheadMasterErrRate/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.NatMulMasterErrLe` for all of them.

-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

/-- `F θ = θ(1 + log π) − θ log θ − clausen θ`. -/
noncomputable def clausenGap (θ : ℝ) : ℝ := θ * (1 + Real.log π) - θ * Real.log θ - clausen θ

theorem continuous_clausenGap : Continuous clausenGap := by
  unfold clausenGap
  exact ((continuous_id.mul continuous_const).sub Real.continuous_mul_log).sub
    QOU.Knot.continuous_clausen


end QOU.Knot.WhiteheadInner
