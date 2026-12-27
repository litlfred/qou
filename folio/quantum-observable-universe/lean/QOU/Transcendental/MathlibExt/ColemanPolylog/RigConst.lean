/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Constants are rigid

Archimedean step: T3 `rig_const`

Its series has one term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A constant function is rigid on every disc. -/
theorem rig_const (r : ℝ) (a : K) : Rig r fun _ => a := by
  refine ⟨fun j => if j = 0 then a else 0, fun s h0 _ => ⟨‖a‖, fun j => ?_⟩, fun x _ => ?_⟩
  · by_cases h : j = 0 <;> simp [h]
  · convert hasSum_single (f := fun j : ℕ => (if j = 0 then a else 0) * x ^ j) 0 ?_ using 1
    · simp
    · intro j hj; simp [hj]

end MathlibExt.ColemanPolylog
