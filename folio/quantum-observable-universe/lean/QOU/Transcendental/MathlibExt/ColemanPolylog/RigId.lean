/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# The coordinate is rigid

Archimedean step: T3 `rig_id`

Its series has one term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- The identity function is rigid on every disc. -/
theorem rig_id (r : ℝ) : Rig r fun x : K => x := by
  refine ⟨fun j => if j = 1 then 1 else 0, fun s h0 _ => ⟨s, fun j => ?_⟩, fun x _ => ?_⟩
  · by_cases h : j = 1 <;> simp [h, h0.le]
  · convert hasSum_single (f := fun j : ℕ => (if j = 1 then (1 : K) else 0) * x ^ j) 1 ?_ using 1
    · simp
    · intro j hj; simp [hj]

end MathlibExt.ColemanPolylog
