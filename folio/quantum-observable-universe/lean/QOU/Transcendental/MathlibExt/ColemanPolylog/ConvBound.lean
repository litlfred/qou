/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# A nonnegative Gauss bound

Archimedean step: T3 `Conv.bound`

The bound of the definition, replaced by its maximum with `0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- In every radius `s < r` the terms `‖c j‖ s^j` have a nonnegative bound. -/
theorem Conv.bound {r : ℝ} {c : ℕ → K} (h : Conv r c) {s : ℝ} (h0 : 0 < s) (hs : s < r) :
    ∃ C, 0 < C ∧ ∀ j, ‖c j‖ * s ^ j ≤ C := by
  obtain ⟨C, hC⟩ := h s h0 hs
  exact ⟨max C 1, lt_max_of_lt_right one_pos, fun j => (hC j).trans (le_max_left _ _)⟩

end MathlibExt.ColemanPolylog
