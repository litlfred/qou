import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Two-loop running: the Λ invariant

Write `u = α⁻¹` and `t = ln μ`. At two loops the running is `du/dt = b₀ + b₁/u`.
One loop (`b₁ = 0`) is translation in `u`, which is the additive law of
`CouplingGroupLaws.oneLoop_compose`. At two loops the conjugating coordinate is

  `F(u) = u/b₀ − (b₁/b₀²)·log(b₀u + b₁)`,

so the flow is the additive law in `u` corrected by the multiplicative (`G_m`) logarithm.
We show:

* `F_straightens` (here, over any commutative ring, with `u` and `b₀u + b₁` units):
  `u/(b₀u + b₁)` is the reciprocal of the beta function `b₀ + b₁/u`;
* `F` has derivative `u/(b₀u + b₁)` (`hasDerivAt_F`);
* along any solution, `F(u(t)) − t` is constant (`lambda_invariant`). This is the two-loop `Λ`
  invariant (`ln Λ = t − F(u)` up to convention);
* at `b₁ = 0`, `F` is the one-loop coordinate `u/b₀` (`F_one_loop`).

This module keeps the algebraic step. `log` and derivatives are archimedean (§7c), so `F`,
`hasDerivAt_F` and `lambda_invariant` sit behind the transcendental boundary, one archimedean step
per module (`qou-lean-rules` §7e), in the chain
`QOU.Transcendental.StandardModel.TwoLoopRunningInvariant.{HasDerivAtF, LambdaInvariant}`.
`F_one_loop` uses no property of `log` and is in `QOU.StandardModel.TwoLoopRunningInvariant.FOneLoop`.
Importers import both. No measured value enters.
-/

namespace QOU.StandardModel.TwoLoopRunningInvariant

/-- `(u/(b₀u + b₁))·(b₀ + b₁/u) = 1`: the reciprocal of the two-loop beta function, over any
commutative ring, division written as `Ring.inverse` of a unit. -/
theorem F_straightens {R : Type*} [CommRing R] (b0 b1 u : R) (hu : IsUnit u)
    (hw : IsUnit (b0 * u + b1)) :
    u * Ring.inverse (b0 * u + b1) * (b0 + b1 * Ring.inverse u) = 1 := by
  have hu' := Ring.mul_inverse_cancel u hu
  have hw' := Ring.mul_inverse_cancel (b0 * u + b1) hw
  linear_combination (Ring.inverse (b0 * u + b1) * b1) * hu' + hw'

end QOU.StandardModel.TwoLoopRunningInvariant
