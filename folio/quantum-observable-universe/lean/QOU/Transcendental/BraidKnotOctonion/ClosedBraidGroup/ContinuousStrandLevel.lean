/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Diagram

set_option autoImplicit false

/-!
# The level of a strand is continuous

`Shape.R j` is a finite sum of bends, and each bend is made from linear functions by minima and maxima.

Archimedean step: T3 `continuous_R`
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology

open QOU.MathlibExt.PL.GeomBraid (closureLevel)

namespace Shape

variable (B : Shape)

variable {B}

/-- The level of a strand is continuous. -/
theorem continuous_R (j : ℕ) : Continuous (B.R j) := by
  unfold R bend
  refine continuous_const.add (continuous_finset_sum _ fun s _ => ?_)
  split_ifs <;> fun_prop

end Shape
end BraidKnotOctonion.ClosedBraidPlane
