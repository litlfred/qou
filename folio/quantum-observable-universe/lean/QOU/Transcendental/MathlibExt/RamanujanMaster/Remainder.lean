/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.LineIntegral
import MathlibExt.ShiftedIntegerProducts
import Mathlib.Topology.Algebra.Order.Floor

/-!
# The remainder tends to zero

On `Re s = c - n` the product of the distances to the poles is at least `(1 - c)(n - 1)!`, which beats every
geometric growth.

Archimedean step: T3 `Admissible.tendsto_remainder`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- The remainder after `n` poles tends to zero. -/
theorem Admissible.tendsto_remainder (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) {c : ℝ}
    (hc0 : 0 < c) (hc1 : c < 1) (hcδ : c < δ) :
    Tendsto (fun n : ℕ => ∫ y : ℝ, R φ x n n ((c - n : ℝ) + y * I)) atTop (𝓝 0) := by
  rw [← tendsto_add_atTop_iff_nat 1]
  set L := ∫ y : ℝ, Real.exp (-((angle A - A) * |y|))
  have hL : 0 ≤ L := integral_nonneg fun _ => (Real.exp_pos _).le
  set W := cG A c * (C * Real.exp (-(P * c))) * x ^ (-c) / (1 - c) * (Real.exp P * x) * L
  have hlim : Tendsto (fun m : ℕ => W * ((Real.exp P * x) ^ m / m.factorial)) atTop (𝓝 0) := by
    simpa using (FloorSemiring.tendsto_pow_div_factorial_atTop (Real.exp P * x)).const_mul W
  refine squeeze_zero_norm (fun m => ?_) hlim
  have hm : (0 : ℝ) ≤ m := m.cast_nonneg
  have hpr := Finset.one_sub_mul_factorial_le_prod_abs hc1 m
  have hfac : (0 : ℝ) < m.factorial := by exact_mod_cast m.factorial_pos
  have hpos : 0 < (1 - c) * m.factorial := mul_pos (by linarith) hfac
  refine ((H.line_integrable hx (n := m + 1) (σ := c - (m + 1 : ℕ)) (by linarith)
    (by push_cast; linarith) fun j hj h => ?_).2).trans ?_
  · have := Finset.prod_eq_zero (f := fun j : ℕ => |c - (m + 1 : ℕ) + (j : ℝ)|)
      (Finset.mem_range.2 hj) (abs_eq_zero.2 h)
    linarith
  · have hC := H.basic.1
    have hcos := H.basic.2.2.2.2
    have hG : 0 < Real.Gamma c := Real.Gamma_pos_of_pos hc0
    have e1 : Real.exp (-(P * (c - (m + 1 : ℕ)))) = Real.exp (-(P * c)) * Real.exp P ^ (m + 1) := by
      rw [← Real.exp_nat_mul, ← Real.exp_add]; congr 1; ring
    have e2 : x ^ (-(c - ((m + 1 : ℕ) : ℝ))) = x ^ (-c) * x ^ (m + 1) := by
      rw [← Real.rpow_natCast, ← Real.rpow_add hx]; congr 1; ring
    have hM : M A P C (c - (m + 1 : ℕ)) (m + 1) x
        ≤ (cG A c * (C * (Real.exp (-(P * c)) * Real.exp P ^ (m + 1))) * (x ^ (-c) * x ^ (m + 1)))
          / ((1 - c) * m.factorial) := by
      unfold M
      rw [sub_add_cancel, e1, e2]
      unfold cG
      gcongr
    refine (mul_le_mul_of_nonneg_right hM hL).trans (le_of_eq ?_)
    have h1c : (1 - c) ≠ 0 := by linarith
    simp only [W]
    field_simp
    ring

end Complex.RamanujanMaster
