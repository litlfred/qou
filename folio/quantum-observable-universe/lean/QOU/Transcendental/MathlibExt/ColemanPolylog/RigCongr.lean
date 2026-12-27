/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Rigidity depends on the values in the disc

Archimedean step: T3 `Rig.congr`

The same series works.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A function equal to a rigid function on the disc is rigid there. -/
theorem Rig.congr {r : ℝ} {f g : K → K} (h : Rig r f) (e : ∀ x, ‖x‖ < r → g x = f x) :
    Rig r g := by
  obtain ⟨c, hc, h⟩ := h
  exact ⟨c, hc, fun x hx => by rw [e x hx]; exact h x hx⟩

end MathlibExt.ColemanPolylog
