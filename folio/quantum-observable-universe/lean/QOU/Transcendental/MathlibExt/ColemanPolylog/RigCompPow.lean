/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Ring.Ultra
import QOU.Transcendental.MathlibExt.ColemanPolylog.RigComp

/-!
# The `p`-th power map between residue discs

Archimedean step: T3 `Rig.comp_pow`

The inner function is a polynomial with integral coefficients and a small constant term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- If `F` is rigid on the open unit disc and `a^p` is in the residue disc of `b`, then `F ((a +
x)^p - b)` is rigid on the open unit disc. -/
theorem Rig.comp_pow {F : K → K} (hF : Rig 1 F) {a b : K} (ha : ‖a‖ ≤ 1) (p : ℕ)
    (hb : ‖a ^ p - b‖ < 1) : Rig 1 fun x => F ((a + x) ^ p - b) := by
  refine hF.comp (t := fun j => if j = 0 then a ^ p - b else (p.choose j : K) * a ^ (p - j))
    (fun s h0 hs => ⟨max ‖a ^ p - b‖ s, lt_max_of_lt_right h0, max_lt hb hs, fun j => ?_⟩)
    fun x _ => ?_
  · by_cases h : j = 0
    · simp [h]
    · simp only [if_neg h]
      refine le_trans ?_ (le_max_right _ _)
      have h1 : ‖(p.choose j : K) * a ^ (p - j)‖ ≤ 1 := by
        rw [norm_mul, norm_pow]
        exact mul_le_one₀ (IsUltrametricDist.norm_natCast_le_one K _) (by positivity)
          (pow_le_one₀ (norm_nonneg _) ha)
      calc _ ≤ 1 * s ^ j := by gcongr
        _ ≤ s := by rw [one_mul]; exact pow_le_of_le_one h0.le hs.le h
  · have h1 : HasSum (fun j : ℕ => (if j = 0 then a ^ p - b else (p.choose j : K) * a ^ (p - j)) *
        x ^ j) (∑ j ∈ range (p + 1), (if j = 0 then a ^ p - b else
          (p.choose j : K) * a ^ (p - j)) * x ^ j) := by
      refine hasSum_sum_of_ne_finset_zero fun j hj => ?_
      have hj : p < j := by simpa using hj
      rw [if_neg (by omega), Nat.choose_eq_zero_of_lt hj]; simp
    convert h1 using 1
    rw [add_comm a x, add_pow, sum_range_succ', sum_range_succ']
    simp only [pow_zero, one_mul, Nat.sub_zero, Nat.choose_zero_right, Nat.cast_one, mul_one,
        if_pos,
      Nat.add_eq_zero, one_ne_zero, and_false, if_false]
    rw [add_sub_assoc]
    congr 1
    exact sum_congr rfl fun j _ => by ring

end MathlibExt.ColemanPolylog
