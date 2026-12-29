/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Charts

set_option autoImplicit false

/-!
# The position relative to the under-strand is continuous

Archimedean step: T3 `continuous_un`
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable {B : Shape} {K : Type*} [Group K] {S : ℕ → ℕ → K}

/-- The place relative to the under-strand is a continuous function. -/
theorem continuous_un (s : ℕ) : Continuous (un B s) := by
  unfold un f k; split_ifs <;> fun_prop

end Shape
end BraidKnotOctonion.ClosedBraidPlane
