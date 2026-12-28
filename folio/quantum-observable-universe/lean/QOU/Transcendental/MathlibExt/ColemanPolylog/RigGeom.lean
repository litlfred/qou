/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# The geometric series

Archimedean step: T3 `rig_geom`

Its series is the geometric series.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- The function `1 / (1 - x)` is rigid on the open unit disc. -/
theorem rig_geom : Rig 1 fun x : K => (1 - x)⁻¹ := by
  refine ⟨fun _ => 1, fun s h0 hs => ⟨1, fun j => ?_⟩, fun x hx => ?_⟩
  · simpa using pow_le_one₀ h0.le hs.le
  · simpa using hasSum_geometric_of_norm_lt_one hx

end MathlibExt.ColemanPolylog
