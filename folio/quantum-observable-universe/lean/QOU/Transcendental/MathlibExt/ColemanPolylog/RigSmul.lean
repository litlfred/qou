/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSmul

/-!
# Multiples of a rigid function

Archimedean step: T3 `Rig.smul`

Multiply the series term by term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A constant multiple of a rigid function is rigid. -/
theorem Rig.smul {r : ℝ} {f : K → K} (h : Rig r f) (a : K) : Rig r (fun x => a * f x) := by
  obtain ⟨c, hc, h⟩ := h
  refine ⟨_, hc.smul a, fun x hx => ?_⟩
  simpa [mul_assoc] using (h x hx).mul_left a

end MathlibExt.ColemanPolylog
