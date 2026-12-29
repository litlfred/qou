/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigConst
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigMul

/-!
# Powers of rigid functions

Archimedean step: T3 `Rig.pow`

Induction on the exponent.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A power of a rigid function is rigid. -/
theorem Rig.pow {r : ℝ} {f : K → K} (h : Rig r f) (k : ℕ) : Rig r (fun x => f x ^ k) := by
  induction k with
  | zero => simpa using rig_const r 1
  | succ k ih => simpa [pow_succ] using ih.mul h

end MathlibExt.ColemanPolylog
