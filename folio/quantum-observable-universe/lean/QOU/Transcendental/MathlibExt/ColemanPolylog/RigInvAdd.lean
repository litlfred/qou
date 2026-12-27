/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCompAffine
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigCongr
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigGeom
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigSmul

/-!
# The inverse away from its pole

Archimedean step: T3 `rig_inv_add`

It is `a⁻¹` times the geometric series at `-x / a`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- For `a ≠ 0` the function `1 / (a + x)` is rigid on the disc of radius `‖a‖`. -/
theorem rig_inv_add {a : K} (ha : a ≠ 0) : Rig ‖a‖ fun x => (a + x)⁻¹ := by
  have h0 : 0 < ‖a‖ := norm_pos_iff.2 ha
  have h1 := (rig_geom.comp_affine (r := ‖a‖) 0 (-a⁻¹) (by simp)
    (by rw [norm_neg, norm_inv, inv_mul_cancel₀ h0.ne'])).smul a⁻¹
  refine h1.congr fun x _ => ?_
  rw [← mul_inv]; congr 1; field_simp; ring

end MathlibExt.ColemanPolylog
