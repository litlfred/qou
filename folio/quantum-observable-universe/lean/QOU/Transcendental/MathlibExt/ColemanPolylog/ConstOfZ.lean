/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigEqConst

/-!
# Derivative zero in the coordinate `z`

Archimedean step: T3 `const_of_z`

The chain rule and `Rig.eq_const`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

variable (p) in
include hp in
/-- A rigid function of `u = 1 / (1 - z)` whose derivative in `z` vanishes away from `z = 0, 1` is
constant. -/
theorem const_of_z {R : ℝ} (hR : 1 < R) {F : K → K} (hF : Rig R F)
    (h : ∀ z, ‖(1 - z)⁻¹‖ < R → z ≠ 0 → z ≠ 1 → HasDerivAt (fun z => F (1 - z)⁻¹) 0 z)
    {u : K} (hu : ‖u‖ < R) : F u = F 0 := by
  refine Rig.eq_const p one_pos hF (fun u h0 hu => ?_) hu
  have h1 : u ≠ 1 := by rintro rfl; simp at hu
  have e : (1 - (1 - u⁻¹))⁻¹ = u := by simp
  have h2 := h (1 - u⁻¹) (by rw [e]; exact hu.trans hR)
    (by rw [sub_ne_zero]; exact fun h => h1 (by simpa using h.symm))
    (by simpa using h0)
  have h3 : HasDerivAt (fun u : K => 1 - u⁻¹) ((u ^ 2)⁻¹) u := by
    have := (hasDerivAt_inv h0).const_sub 1
    simpa using this
  have h4 := HasDerivAt.comp (h₂ := fun z => F (1 - z)⁻¹) (h := fun u : K => 1 - u⁻¹) u h2 h3
  rw [zero_mul] at h4
  refine h4.congr_of_eventuallyEq (Eventually.of_forall fun w => ?_)
  simp

end MathlibExt.ColemanPolylog
