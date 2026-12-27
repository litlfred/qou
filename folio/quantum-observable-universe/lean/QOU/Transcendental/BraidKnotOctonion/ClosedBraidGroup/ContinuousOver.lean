/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Charts

set_option autoImplicit false

/-!
# The position relative to the over-strand is continuous

Archimedean step: T3 `continuous_ov`
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable {B : Shape} {K : Type*} [Group K] {S : ℕ → ℕ → K}

/-- The place relative to the over-strand is a continuous function. -/
theorem continuous_ov (s : ℕ) : Continuous (ov B s) := by
  unfold ov f k; split_ifs <;> fun_prop

end Shape
end BraidKnotOctonion.ClosedBraidPlane
