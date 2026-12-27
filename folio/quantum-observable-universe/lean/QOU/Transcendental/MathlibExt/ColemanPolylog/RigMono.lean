/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvMono

/-!
# Restriction to a smaller disc

Archimedean step: T3 `Rig.mono`

The same series works.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A rigid function on the disc of radius `r` is rigid on every smaller disc. -/
theorem Rig.mono {r r' : ℝ} {f : K → K} (h : Rig r f) (hr : r' ≤ r) : Rig r' f := by
  obtain ⟨c, hc, h⟩ := h
  exact ⟨c, hc.mono hr, fun x hx => h x (hx.trans_le hr)⟩

end MathlibExt.ColemanPolylog
