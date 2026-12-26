/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigComp

/-!
# The coordinate `u` on a residue disc

Archimedean step: T3 `Rig.comp_u`

There `1 / (1 - a - x)` is rigid, with Gauss norms at most `1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- If `F` is rigid on a disc of radius `R > 1` and `‖1 - a‖ = 1`, then `F (1 / (1 - a - x))` is
rigid on the open unit disc. -/
theorem Rig.comp_u {R : ℝ} (hR : 1 < R) {F : K → K} (hF : Rig R F) {a : K} (ha : ‖1 - a‖ = 1) :
    Rig 1 fun x => F (1 - (a + x))⁻¹ := by
  have h0 : 1 - a ≠ 0 := norm_ne_zero_iff.1 (by rw [ha]; exact one_ne_zero)
  refine hF.comp (t := fun j => (1 - a)⁻¹ ^ (j + 1)) (fun s h0 hs => ⟨1, one_pos, hR, fun j => ?_⟩)
    fun x hx => ?_
  · rw [norm_pow, norm_inv, ha, inv_one, one_pow, one_mul]; exact pow_le_one₀ h0.le hs.le
  · have h1 := (hasSum_geometric_of_norm_lt_one (ξ := (1 - a)⁻¹ * x)
      (by rwa [norm_mul, norm_inv, ha, inv_one, one_mul])).mul_left (1 - a)⁻¹
    have e : (1 - a)⁻¹ * (1 - (1 - a)⁻¹ * x)⁻¹ = (1 - (a + x))⁻¹ := by
      rw [← mul_inv]; congr 1; field_simp; ring
    rw [e] at h1
    convert h1 using 1
    funext j; show (1 - a)⁻¹ ^ (j + 1) * x ^ j = _; ring

end MathlibExt.ColemanPolylog
