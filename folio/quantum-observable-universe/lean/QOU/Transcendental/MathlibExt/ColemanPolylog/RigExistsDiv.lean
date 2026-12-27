/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvShift
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable
import QOU.Transcendental.MathlibExt.ColemanPolylog.NonarchimedeanRing

/-!
# Division by the coordinate

Archimedean step: T3 `Rig.exists_div`

Shift the coefficients.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A rigid function that vanishes at `0` is `x` times a rigid function. -/
theorem Rig.exists_div {r : ℝ} {f : K → K} (h : Rig r f) (hf : f 0 = 0) :
    ∃ g, Rig r g ∧ ∀ x, ‖x‖ < r → f x = x * g x := by
  obtain ⟨c, hc, h⟩ := h
  refine ⟨fun x => ∑' j, c (j + 1) * x ^ j,
    ⟨_, hc.shift, fun x hx => (hc.shift.summable hx).hasSum⟩, fun x hx => ?_⟩
  have hc0 : c 0 = 0 := by
    have h1 := h 0 (by simpa using (norm_nonneg x).trans_lt hx)
    rw [hf] at h1
    have h2 := hasSum_single (f := fun j : ℕ => c j * (0 : K) ^ j) 0 (by intro j hj; simp [hj])
    simpa using h2.unique h1
  have h1 := (hasSum_nat_add_iff' 1).2 (h x hx)
  simp only [range_one, sum_singleton, pow_zero, mul_one, hc0, sub_zero] at h1
  refine h1.unique ?_
  convert (hc.shift.summable hx).hasSum.mul_left x using 1
  funext j; ring

end MathlibExt.ColemanPolylog
