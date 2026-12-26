/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CentralBinomialCoefficients
import Mathlib.Analysis.Real.Pi.Wallis
import Mathlib.Analysis.Normed.Field.Basic

set_option autoImplicit false

/-!
# The coefficients of `(1 - x) ^ (-1/2)`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- `4` is invertible in the real numbers -/
instance : Invertible (4 : ℝ) := invertibleOfNonzero four_ne_zero

theorem tendsto_gc_sqrt : Tendsto (fun n : ℕ => √(2 * n + 1) * gc n) atTop (𝓝 √(2 / Real.pi)) := by
  have gc_wallis : ∀ n : ℕ, (2 * n + 1) * gc n ^ 2 * Real.Wallis.W n = 1 := fun n => by
    induction n with
    | zero => simp [gc_zero, Real.Wallis.W]
    | succ n ih =>
      have s : gc (n + 1) = gc n * ((2 * (n : ℝ) + 1) / (2 * n + 2)) := by
        have := gc_rec (R := ℝ) n
        field_simp; linarith
      rw [Real.Wallis.W_succ, s]
      push_cast
      refine Eq.trans ?_ ih
      field_simp
      ring
  have e : ∀ n : ℕ, √(2 * n + 1) * gc n = √((Real.Wallis.W n)⁻¹) := fun n => by
    have w := Real.Wallis.W_pos n
    rw [show (Real.Wallis.W n)⁻¹ = (2 * n + 1) * gc n ^ 2 by
      rw [inv_eq_iff_eq_inv, eq_comm, inv_eq_iff_eq_inv]; exact eq_inv_of_mul_eq_one_left (gc_wallis n),
      Real.sqrt_mul (by positivity), Real.sqrt_sq (gc_pos n).le]
  simp only [e]
  have := (Real.Wallis.tendsto_W_nhds_pi_div_two.inv₀ (by positivity)).sqrt
  rwa [inv_div] at this

end

end MathlibExt.LegendreSum
