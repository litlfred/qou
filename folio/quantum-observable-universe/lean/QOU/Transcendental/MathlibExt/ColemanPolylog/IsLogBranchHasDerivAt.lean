/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchHasDerivAtOneAdd

/-!
# The derivative of the logarithm

Archimedean step: T3 `IsLogBranch.hasDerivAt`

Near `a` one has `log x = log a + log (1 + (x - a) / a)`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

variable (p) in
include hp in
/-- A branch of the logarithm has derivative `1 / a` at every `a ≠ 0`. -/
theorem IsLogBranch.hasDerivAt (hl : IsLogBranch log) {a : K} (ha : a ≠ 0) :
    HasDerivAt log a⁻¹ a := by
  have h0 : 0 < ‖a‖ := norm_pos_iff.2 ha
  have h1 : HasDerivAt (fun x : K => a⁻¹ * x - 1) a⁻¹ a := by
    simpa using ((hasDerivAt_id a).const_mul a⁻¹).sub_const 1
  have h2 : a⁻¹ * a - 1 = 0 := by rw [inv_mul_cancel₀ ha, sub_self]
  have h3 : HasDerivAt (fun x => log (1 + (a⁻¹ * x - 1))) (1 * a⁻¹) a := by
    refine HasDerivAt.comp (h₂ := fun x => log (1 + x)) (h := fun x : K => a⁻¹ * x - 1) a ?_ h1
    show HasDerivAt _ _ (a⁻¹ * a - 1)
    rw [h2]
    simpa using hl.hasDerivAt_one_add p (x := 0) (by simp)
  have h4 := h3.const_add (log a)
  rw [one_mul] at h4
  refine h4.congr_of_eventuallyEq ?_
  filter_upwards [isOpen_ne.mem_nhds ha] with x hx
  show log x = log a + log (1 + (a⁻¹ * x - 1))
  rw [add_sub_cancel, ← hl.mul a _ ha (mul_ne_zero (inv_ne_zero ha) hx), mul_inv_cancel_left₀ ha]

end MathlibExt.ColemanPolylog
