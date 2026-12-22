import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The finite-classical-limit premise for the Weinberg period, reduced to `sin² ≥ 0`

Bean `qou-mr0u`, F5 of the N-table re-sweep. The candidate period list is
`t = 4 + c h²` (`c ∈ {0, 1, 5/2}`) plus the Sweedler candidate
`t_S = 2 log(1/(Q - 1))/π` with `Q = q²`. Excluding `t_S` was recorded as needing the premise
"the period has a finite classical limit".

This file replaces that premise by two statements, one proved and one named:

* proved (`sin2_neg_of_period_large`, here, over an ordered commutative ring): in the cleared
  one-loop form `24 · A · s = 9 A - 109 t` (`A = α_EM⁻¹ > 0`, `s = sin²θ_W(M_Z)`), a period
  `109 t > 9 A` forces `s < 0`, impossible for a squared sine;
* proved (`sweedler_unbounded`, archimedean side,
  `QOU.Transcendental.StandardModel.WeinbergPeriodFiniteLimit.SweedlerUnbounded`): `t_S` exceeds
  every bound on every interval `(1, Q₀)`;
* named premise, NOT proved: the one-loop formula holds on the whole family `1 < Q ≤ Q₀`
  with `A` bounded there (`A ≤ B`). Under it, `t_S` gives `s < 0` somewhere on the family
  (`sweedler_excluded_on_family`, in
  `QOU.Transcendental.StandardModel.WeinbergPeriodFiniteLimit.SweedlerExcludedOnFamily`).

So the remaining premise is uniformity in `q` of the period formula, not a classical limit.
This module keeps the algebraic step; the two archimedean steps sit behind the transcendental
boundary, one per module (`qou-lean-rules` §7e). Importers import both.
-/

namespace QOU.StandardModel.WeinbergPeriodFiniteLimit

/-- Cleared one-loop boundary form: a large period forces a negative `sin²`. -/
theorem sin2_neg_of_period_large {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (A s t : K) (hA : 0 < A) (hform : 24 * A * s = 9 * A - 109 * t)
    (hbig : 9 * A < 109 * t) : s < 0 := by
  have h24 : 0 < 24 * A := by positivity
  have : 24 * A * s < 0 := by linarith
  by_contra hs
  push_neg at hs
  have : 0 ≤ 24 * A * s := mul_nonneg h24.le hs
  linarith

end QOU.StandardModel.WeinbergPeriodFiniteLimit
