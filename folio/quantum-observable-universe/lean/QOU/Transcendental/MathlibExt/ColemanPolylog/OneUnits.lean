/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOfSubLt

/-!
# The group of units congruent to one

A subgroup by the ultrametric inequality.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- The group `1 + 𝔪` of units congruent to `1`. -/
def oneUnits (K : Type*) [NontriviallyNormedField K] [IsUltrametricDist K] :
    Subgroup Kˣ where
  carrier := {u | ‖(u : K) - 1‖ < 1}
  one_mem' := by simp
  mul_mem' {a b} ha hb := by
    have ha' : ‖(a : K)‖ = 1 :=
        (norm_eq_of_sub_lt (y := 1) (by rw [norm_one]; exact ha)).trans norm_one
    have e : ((a * b : Kˣ) : K) - 1 = (a : K) * (b - 1) + (a - 1) := by push_cast; ring
    show ‖((a * b : Kˣ) : K) - 1‖ < 1
    rw [e]
    exact (IsUltrametricDist.norm_add_le_max _ _).trans_lt
      (max_lt (by rw [norm_mul, ha', one_mul]; exact hb) ha)
  inv_mem' {a} ha := by
    have ha' : ‖(a : K)‖ = 1 :=
        (norm_eq_of_sub_lt (y := 1) (by rw [norm_one]; exact ha)).trans norm_one
    have e : ((a⁻¹ : Kˣ) : K) - 1 = -((a : K)⁻¹ * (a - 1)) := by
      rw [Units.val_inv_eq_inv_val, mul_sub, inv_mul_cancel₀ a.ne_zero]; ring
    show ‖((a⁻¹ : Kˣ) : K) - 1‖ < 1
    rw [e, norm_neg, norm_mul, norm_inv, ha', inv_one, one_mul]; exact ha

end MathlibExt.ColemanPolylog
