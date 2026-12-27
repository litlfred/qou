/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvAdd

/-!
# Sums of rigid functions

Archimedean step: T3 `Rig.add`

Add the series term by term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The sum of two rigid functions is rigid. -/
theorem Rig.add {r : ℝ} {f g : K → K} (h : Rig r f) (h' : Rig r g) :
    Rig r (fun x => f x + g x) := by
  obtain ⟨c, hc, h⟩ := h
  obtain ⟨d, hd, h'⟩ := h'
  refine ⟨_, hc.add hd, fun x hx => ?_⟩
  simpa [add_mul] using (h x hx).add (h' x hx)

end MathlibExt.ColemanPolylog
