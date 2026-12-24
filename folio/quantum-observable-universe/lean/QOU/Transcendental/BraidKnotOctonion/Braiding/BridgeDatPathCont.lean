/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePath
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# The straight path of data is continuous

The data `Bridge.datPath D0 D1 t p k = (1 - t) • D0 p k + t • D1 p k` are affine in `t`, so
continuous.

## What is a THEOREM here

* `Bridge.datPath_continuous` — **each datum of the straight path is continuous in `t`.**

Archimedean step: T3 Bridge.datPath_continuous

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

variable {n : ℕ}

/-- **Each datum of the straight path is continuous in `t`.** -/
theorem datPath_continuous (D0 D1 : Fin n → ℕ → ℝ × ℝ) (p : Fin n) (k : ℕ) :
    Continuous fun t : unitInterval => datPath D0 D1 t p k := by
  unfold datPath
  exact ((continuous_const.sub continuous_subtype_val).smul continuous_const).add
    (continuous_subtype_val.smul continuous_const)

end Bridge

end QOU.MathlibExt.PL
