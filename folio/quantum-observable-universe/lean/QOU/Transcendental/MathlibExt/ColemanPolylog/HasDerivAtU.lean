/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# The coordinate `u = 1 / (1 - z)`

Archimedean step: T3 `hasDerivAt_u`

The derivative of an inverse.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- The function `1 / (1 - z)` has derivative `1 / (1 - z)^2` for `z ≠ 1`. -/
theorem hasDerivAt_u {z : K} (hz : z ≠ 1) :
    HasDerivAt (fun z : K => (1 - z)⁻¹) (((1 - z) ^ 2)⁻¹) z := by
  have h0 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz)
  have h := ((hasDerivAt_id z).const_sub 1).inv h0
  have e : (((1 : K) - z) ^ 2)⁻¹ = -(-1) / (1 - id z) ^ 2 := by simp
  rw [e]; exact h

end MathlibExt.ColemanPolylog
