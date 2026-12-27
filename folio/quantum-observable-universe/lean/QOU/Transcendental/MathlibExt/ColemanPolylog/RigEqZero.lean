/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvEqZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvUnshift
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigId
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigMul

/-!
# The identity theorem

Archimedean step: T3 `Rig.eq_zero`

By continuity the value at `0` vanishes too, so all coefficients vanish.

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
/-- A rigid function that vanishes at the nonzero points of some disc about `0` vanishes on its
whole disc. -/
theorem Rig.eq_zero {r δ : ℝ} (hδ : 0 < δ) {f : K → K} (hf : Rig r f)
    (h : ∀ x, x ≠ 0 → ‖x‖ < δ → f x = 0) {x : K} (hx : ‖x‖ < r) : f x = 0 := by
  have hr : 0 < r := (norm_nonneg x).trans_lt hx
  obtain ⟨c, hc, h'⟩ := (rig_id r).mul hf
  have h1 := Conv.eq_zero p hr (lt_min hδ hr) hc fun y hy => by
    have h2 : HasSum _ (y * f y) := h' y (hy.trans_le (min_le_right _ _))
    by_cases h0 : y = 0
    · simpa [h0] using h2
    · rwa [h y h0 (hy.trans_le (min_le_left _ _)), mul_zero] at h2
  have h3 (y : K) (hy : ‖y‖ < r) : y * f y = 0 := by
    refine (h' y hy).unique ?_
    simpa [h1] using (hasSum_zero : HasSum (fun _ : ℕ => (0 : K)) 0)
  by_cases h0 : x = 0
  · subst h0
    obtain ⟨d, hd, h4⟩ := hf
    have h5 := Conv.eq_zero p hr hr (b := fun j => if j = 0 then 0 else d (j - 1))
      (Conv.unshift (by simpa using hd)) fun y hy => by
        rw [← hasSum_nat_add_iff' 1]
        simp only [range_one, sum_singleton, if_pos, zero_mul, sub_zero, Nat.add_eq_zero,
          one_ne_zero, and_false, if_false, Nat.add_sub_cancel]
        rw [← h3 y hy]
        convert (h4 y hy).mul_left y using 1
        funext j; ring
    refine (h4 0 hx).unique ?_
    have h6 (j : ℕ) : d j = 0 := by simpa using h5 (j + 1)
    simpa [h6] using (hasSum_zero : HasSum (fun _ : ℕ => (0 : K)) 0)
  · exact (mul_eq_zero.1 (h3 x hx)).resolve_left h0

end MathlibExt.ColemanPolylog
