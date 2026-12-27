/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCongr
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSmul

/-!
# The negative of a rigid function

Archimedean step: T3 `Rig.neg`

Multiply by `-1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The negative of a rigid function is rigid. -/
theorem Rig.neg {r : ℝ} {f : K → K} (h : Rig r f) : Rig r (fun x => - f x) :=
  (h.smul (-1)).congr fun x _ => by simp

end MathlibExt.ColemanPolylog
