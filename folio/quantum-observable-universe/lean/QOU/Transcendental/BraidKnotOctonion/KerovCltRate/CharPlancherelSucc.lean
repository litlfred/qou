/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.SumTaylorRem

/-!
# The error of one step as a sum

Archimedean step: T3 `charPlancherel_succ`
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (cellContent)

/-- The error of one step, as a sum over the diagrams. -/
theorem charPlancherel_succ (q : ℕ) (s : ℝ) :
    charPlancherel (q + 1) s - ((1 - s ^ 2 * q / 2 : ℝ) : ℂ) * charPlancherel q s =
      ((q + 1).factorial : ℂ)⁻¹ * ∑ μ : PartitionIndex q, (dimS μ.1 : ℂ) *
        (Complex.exp ((s * contentSum μ.1 : ℝ) * Complex.I) *
          ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
            taylorRem (s * cellContent c.1)) := by
  have hfac : ((q + 1).factorial : ℂ)⁻¹ * (q + 1) = (q.factorial : ℂ)⁻¹ := by
    have hfq : (q.factorial : ℂ) ≠ 0 := by exact_mod_cast q.factorial_ne_zero
    have hq1 : ((q : ℂ) + 1) ≠ 0 := by exact_mod_cast q.succ_ne_zero
    rw [Nat.factorial_succ]; push_cast; field_simp
  rw [charPlancherel, sum_dim_sq_step q fun Λ =>
    Complex.exp ((s * contentSum Λ : ℝ) * Complex.I), charPlancherel, ← hfac]
  rw [mul_assoc, mul_left_comm, ← mul_sub]
  congr 1
  rw [mul_sum, mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun μ _ => ?_
  rw [sum_taylorRem]
  have h : ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
      Complex.exp ((s * contentSum (addCell μ.1 c.1 c.2) : ℝ) * Complex.I) =
      Complex.exp ((s * contentSum μ.1 : ℝ) * Complex.I) *
        ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
          Complex.exp ((s * cellContent c.1 : ℝ) * Complex.I) := by
    rw [mul_sum]
    refine sum_congr rfl fun c _ => ?_
    rw [contentSum_addCell]
    have : Complex.exp ((s * ((contentSum μ.1 + cellContent c.1 : ℤ) : ℝ) : ℝ) * Complex.I) =
        Complex.exp ((s * contentSum μ.1 : ℝ) * Complex.I) *
          Complex.exp ((s * cellContent c.1 : ℝ) * Complex.I) := by
      rw [← Complex.exp_add]; congr 1; push_cast; ring
    rw [this]; ring
  rw [h]
  generalize ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
    Complex.exp ((s * cellContent c.1 : ℝ) * Complex.I) = S
  ring

end QOU.BraidKnot.PlancherelContentMoments
