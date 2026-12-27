/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Adding a first coefficient

Archimedean step: T3 `Conv.unshift`

Multiply the bound by `s` and include the term of index `0`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- If `c (j + 1)` converges below `r`, so does `c`. -/
theorem Conv.unshift {r : ℝ} {c : ℕ → K} (h : Conv r fun j => c (j + 1)) : Conv r c := by
  intro s h0 hs
  obtain ⟨C, hC⟩ := h s h0 hs
  refine ⟨max ‖c 0‖ (C * s), fun j => ?_⟩
  cases j with
  | zero => simp
  | succ j =>
    refine le_trans ?_ (le_max_right _ _)
    rw [pow_succ, ← mul_assoc]
    gcongr
    exact hC j

end MathlibExt.ColemanPolylog
