/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Dropping the first coefficient

Archimedean step: T3 `Conv.shift`

Divide the bound by `s`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- The shifted sequence `c (j + 1)` converges below `r` if `c` does. -/
theorem Conv.shift {r : ℝ} {c : ℕ → K} (h : Conv r c) : Conv r (fun j => c (j + 1)) := by
  intro s h0 hs
  obtain ⟨C, hC⟩ := h s h0 hs
  refine ⟨C / s, fun j => ?_⟩
  rw [le_div_iff₀ h0]
  simpa [pow_succ, mul_assoc] using hC (j + 1)

end MathlibExt.ColemanPolylog
