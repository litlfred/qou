/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.NormTaylorRemLe

/-!
# The error at one diagram

Archimedean step: T3 `norm_term_le`
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (cellContent)

/-- The error at one diagram. -/
theorem norm_term_le (q : ℕ) (s : ℝ) {ε : ℝ} (hε : 0 < ε) (μ : PartitionIndex q) :
    ‖(dimS μ.1 : ℂ) * (Complex.exp ((s * contentSum μ.1 : ℝ) * Complex.I) *
        ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℂ) *
          taylorRem (s * cellContent c.1))‖ ≤
      ε * s ^ 2 / 12 * (q * (q + 1)) * (dimS μ.1 : ℝ) ^ 2 + s ^ 4 / ε / 12 * ((dimS μ.1 : ℝ) *
        ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℝ) *
          (cellContent c.1 : ℝ) ^ 4) := by
  have h2 : (∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℝ) *
      (cellContent c.1 : ℝ) ^ 2) = q * ((q + 1) * dimS μ.1) := by
    exact_mod_cast sum_dim_content_sq q μ
  rw [norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, Complex.norm_natCast]
  calc _ ≤ (dimS μ.1 : ℝ) * ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c},
        (dimS (addCell μ.1 c.1 c.2) : ℝ) *
          ((ε * s ^ 2 * cellContent c.1 ^ 2 + s ^ 4 / ε * cellContent c.1 ^ 4) / 12) := by
        refine mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
          (sum_le_sum fun c _ => ?_)) (Nat.cast_nonneg _)
        rw [norm_mul, Complex.norm_natCast]
        exact mul_le_mul_of_nonneg_left (norm_taylorRem_le hε s _) (Nat.cast_nonneg _)
    _ = (dimS μ.1 : ℝ) * (ε * s ^ 2 / 12 * (∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c},
        (dimS (addCell μ.1 c.1 c.2) : ℝ) * (cellContent c.1 : ℝ) ^ 2) + s ^ 4 / ε / 12 *
        ∑ c : {c : ℕ × ℕ // IsAddableCell μ.1 c}, (dimS (addCell μ.1 c.1 c.2) : ℝ) *
          (cellContent c.1 : ℝ) ^ 4) := by
        congr 1
        rw [mul_sum, mul_sum, ← sum_add_distrib]
        exact sum_congr rfl fun c _ => by ring
    _ = _ := by rw [h2]; ring

end QOU.BraidKnot.PlancherelContentMoments
