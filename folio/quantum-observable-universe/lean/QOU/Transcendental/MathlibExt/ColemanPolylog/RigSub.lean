/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigAdd
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigNeg

/-!
# Differences of rigid functions

Archimedean step: T3 `Rig.sub`

Add the negative.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The difference of two rigid functions is rigid. -/
theorem Rig.sub {r : ℝ} {f g : K → K} (h : Rig r f) (h' : Rig r g) :
    Rig r (fun x => f x - g x) :=
  (h.add h'.neg).congr fun x _ => by ring

end MathlibExt.ColemanPolylog
