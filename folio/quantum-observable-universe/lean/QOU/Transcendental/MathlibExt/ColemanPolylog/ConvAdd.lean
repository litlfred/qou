/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Sums of coefficient sequences

Archimedean step: T3 `Conv.add`

The triangle inequality.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- Sums preserve convergence below `r`. -/
theorem Conv.add {r : ℝ} {c d : ℕ → K} (h : Conv r c) (h' : Conv r d) :
    Conv r (fun j => c j + d j) := by
  intro s h0 hs
  obtain ⟨C, hC⟩ := h s h0 hs
  obtain ⟨D, hD⟩ := h' s h0 hs
  refine ⟨C + D, fun j => ?_⟩
  calc ‖c j + d j‖ * s ^ j ≤ (‖c j‖ + ‖d j‖) * s ^ j := by gcongr; exact norm_add_le _ _
    _ ≤ _ := by rw [add_mul]; exact add_le_add (hC j) (hD j)

end MathlibExt.ColemanPolylog
