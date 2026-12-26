/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Data.Real.Basic

set_option autoImplicit false

/-!
# A point moving on a vertical line moves continuously

`continuous_vertical`: the point over `(a, b)` whose height goes from `s` to `t` at constant speed. The heights of a link diagram are
changed in this way (`BraidKnotOctonion.Topology.PL.LinkDiagram.Lift`).

Archimedean step: T3 continuous_vertical

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

theorem continuous_vertical (a b s t : ℝ) : Continuous fun x : unitInterval => (![a, b, (1 - x.1) * s + x.1 * t] : Fin 3 → ℝ) := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · exact continuous_const
  · exact continuous_const
  · change Continuous fun x : unitInterval => (1 - x.1) * s + x.1 * t
    fun_prop

end QOU.MathlibExt.PL
