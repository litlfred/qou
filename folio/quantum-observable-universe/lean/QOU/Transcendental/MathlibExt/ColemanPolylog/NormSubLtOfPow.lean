/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Normed.Ring.Ultra
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormSubLeMaxUltra

/-!
# The Frobenius of the residue field is injective

Archimedean step: T3 `norm_sub_lt_of_pow`

`(a - b)^p` and `a^p - b^p` differ by a multiple of `p`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {F : Type*} [NormedField F] [IsUltrametricDist F]

/-- If `a` and `b` are integral, `‖p‖ < 1` and `‖a^p - b^p‖ < 1`, then `‖a - b‖ < 1`. -/
theorem norm_sub_lt_of_pow (hpF : ‖(p : F)‖ < 1) {a b : F} (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1)
    (h : ‖a ^ p - b ^ p‖ < 1) : ‖a - b‖ < 1 := by
  have e := (Commute.all (a - b) b).add_pow_prime_eq hp.out
  rw [sub_add_cancel] at e
  set s := ∑ k ∈ Ioo 0 p, (a - b) ^ (k - 1) * b ^ (p - k - 1) * ((p.choose k / p : ℕ) : F)
  have hab : ‖a - b‖ ≤ 1 := (norm_sub_le_max_norm a b).trans (max_le ha hb)
  have hs1 : ‖s‖ ≤ 1 := by
    refine IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg zero_le_one fun k _ => ?_
    rw [norm_mul, norm_mul, norm_pow, norm_pow]
    exact mul_le_one₀ (mul_le_one₀ (pow_le_one₀ (norm_nonneg _) hab) (by positivity)
      (pow_le_one₀ (norm_nonneg _) hb)) (norm_nonneg _)
      (IsUltrametricDist.norm_natCast_le_one F _)
  have hr1 : ‖(a - b) * b * s‖ ≤ 1 := by
    rw [norm_mul, norm_mul]
    exact mul_le_one₀ (mul_le_one₀ hab (norm_nonneg _) hb) (norm_nonneg _) hs1
  have h2 : ‖(a - b) ^ p‖ < 1 := by
    have e2 : (a - b) ^ p = (a ^ p - b ^ p) - p * ((a - b) * b * s) := by rw [e]; ring
    rw [e2]
    refine (norm_sub_le_max_norm _ _).trans_lt (max_lt h ?_)
    rw [norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) hr1).trans_lt hpF
  rw [norm_pow] at h2
  by_contra h3
  exact absurd h2 (not_lt.2 (one_le_pow₀ (not_lt.1 h3)))

end MathlibExt.ColemanPolylog
