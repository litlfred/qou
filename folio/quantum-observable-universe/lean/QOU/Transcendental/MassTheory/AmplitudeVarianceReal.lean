import QOU.Core.AmplitudeVariance
import QOU.Transcendental.MassTheory.AmplitudeVarianceReal.Window

/-!
# `α` as the variance of a real amplitude

**Proposal, not a definition of the paper.** Audit:
`docs/audits/2026-12-23-two-loop-alpha-independence.md`, section "A definition of `α`".

Let `a` be a real amplitude with weight `e^{−S(a)}`, `S(a) = ½ T a² + ¼ u a⁴ + ⅙ v a⁶`, and let `α` be its
variance `∫ a² e^{−S} / ∫ e^{−S}`.

* `integrable_moment`: all moments exist for `T > 0`, `u, v ≥ 0`.
* `moment_step`: they satisfy the equations of `QOU.Core.AmplitudeVariance.IsMomentSystem` for one
  component, `N = 1`.
* `variance_window`: `0 < α` and `T α ≤ 1`. The window condition of the two-loop conjecture is then a
  theorem.

The expansion in `x = 1/T` is `QOU.Core.AmplitudeVariance.third_order`. It is proved for formal power
series. That the series is asymptotic to the integral is not proved here. No measured value enters.
-/
