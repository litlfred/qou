import QOU.Transcendental.Nuclear.BarEvenForcesStationarity.DerivZDAtOne
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic
import QOU.Core.BarEvenForcesStationarity

/-!
# `BarEvenForcesStationarity`, step 4 of 4: `zD_deriv_ne_zero`

Split from `QOU.Transcendental.Nuclear.BarEvenForcesStationarity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zD_deriv_ne_zero
-/


namespace QOU.QBeta.BarEven

open Filter Topology


/-- **The contrast, stated together.**  `z_C` is bar-even hence stationary at the
bar fixed point; `z_D` is not bar-even and is not stationary.  Since `α`'s `t²`
coefficient is `1/4 + z'(1)` and the `c·ln q` prediction is `1/4`, this is
exactly why C passes the holonomy `t²` test and D fails it — and therefore why
that failure is not independent evidence against convention D. -/
theorem zD_deriv_ne_zero : deriv zD 1 ≠ 0 := by
  rw [deriv_zD_at_one]; norm_num


end QOU.QBeta.BarEven
