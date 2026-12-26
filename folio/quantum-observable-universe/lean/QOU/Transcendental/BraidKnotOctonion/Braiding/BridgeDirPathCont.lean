/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePath
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Algebra.Order.Group
import Mathlib.Topology.Order.Lattice

set_option autoImplicit false

/-!
# The straight path of directions is continuous

The directions `Bridge.dirPath λ θ μ Θ t k = ((1 - t) λ k + t μ k) • peri ((1 - t) θ k + t Θ k)`
move continuously in `t`: the perimeter parametrisation `Bridge.peri` is built from finitely many
absolute values and minima, and everything else is affine in `t`.

## What is a THEOREM here

* `Bridge.dirPath_continuous` — **each direction of the straight path is continuous in `t`.**

Archimedean step: T3 Bridge.dirPath_continuous

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

/-- **Each direction of the straight path is continuous in `t`.** -/
theorem dirPath_continuous (lam θ μ Θ : ℕ → ℝ) (k : ℕ) :
    Continuous fun t : unitInterval => dirPath lam θ μ Θ t k := by
  have htri : Continuous tri := by unfold tri; fun_prop
  have hperi : Continuous peri := by unfold peri; fun_prop
  unfold dirPath
  exact ((continuous_const.sub continuous_subtype_val).mul continuous_const |>.add
    (continuous_subtype_val.mul continuous_const)).smul (hperi.comp
    (((continuous_const.sub continuous_subtype_val).mul continuous_const).add
      (continuous_subtype_val.mul continuous_const)))

end Bridge

end QOU.MathlibExt.PL
