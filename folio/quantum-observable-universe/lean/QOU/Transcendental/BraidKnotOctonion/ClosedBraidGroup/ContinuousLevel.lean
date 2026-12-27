/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Diagram

set_option autoImplicit false

/-!
# The distance from the braid axis is continuous

It is a maximum of linear functions and absolute values.

Archimedean step: T3 `continuous_ρ`
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology

open QOU.MathlibExt.PL.GeomBraid (closureLevel)

namespace Shape

variable (B : Shape)

variable {B}

/-- The distance from the axis is continuous. -/
theorem continuous_ρ : Continuous B.ρ := by unfold ρ closureLevel; fun_prop

end Shape
end BraidKnotOctonion.ClosedBraidPlane
