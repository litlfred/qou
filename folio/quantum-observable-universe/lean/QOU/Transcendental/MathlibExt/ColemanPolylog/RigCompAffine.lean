/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigComp

/-!
# Composition with an affine map

Archimedean step: T3 `Rig.comp_affine`

The affine map has a series with two terms.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]

/-- If `F` is rigid on the disc of radius `ρ`, `‖a‖ < ρ` and `‖b‖ r ≤ ρ`, then `F (a + b x)` is
rigid on the disc of radius `r`. -/
theorem Rig.comp_affine {r ρ : ℝ} {F : K → K} (hF : Rig ρ F) (a b : K)
    (ha : ‖a‖ < ρ) (hb : ‖b‖ * r ≤ ρ) : Rig r fun x => F (a + b * x) := by
  have hρ : 0 < ρ := (norm_nonneg a).trans_lt ha
  refine hF.comp (t := fun j => if j = 0 then a else if j = 1 then b else 0) (fun s h0 hs => ?_)
    fun x _ => ?_
  · refine ⟨max (max ‖a‖ (‖b‖ * s)) (ρ / 2), lt_max_of_lt_right (by positivity),
      max_lt (max_lt ha ?_) (by linarith), fun j => ?_⟩
    · by_cases hb0 : ‖b‖ = 0
      · rw [hb0, zero_mul]; exact hρ
      · exact (mul_lt_mul_of_pos_left hs ((norm_nonneg b).lt_of_ne' hb0)).trans_le hb
    · refine le_trans ?_ (le_max_left _ _)
      rcases j with _ | _ | j
      · simp
      · simp
      · simp
  · have : HasSum (fun j : ℕ => (if j = 0 then a else if j = 1 then b else 0) * x ^ j)
        (∑ j ∈ range 2, (if j = 0 then a else if j = 1 then b else 0) * x ^ j) :=
      hasSum_sum_of_ne_finset_zero ?_
    · simpa [sum_range_succ] using this
    · intro j hj
      have : 2 ≤ j := by simp only [Finset.mem_range, not_lt] at hj; exact hj
      rw [if_neg (by omega), if_neg (by omega), zero_mul]

end MathlibExt.ColemanPolylog
