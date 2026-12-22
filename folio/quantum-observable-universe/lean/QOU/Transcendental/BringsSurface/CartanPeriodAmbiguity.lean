/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The Cartan holonomy does not determine the size of the period

By `tendsto_orderedProd_circle` the multiplicative integral of a Cartan-valued connection around a
circle is `exp ((2πi c) H)`, with `c` the sum of the enclosed residues. The residues `0` and `1`
give the same matrix, the identity, while the periods `0` and `2πi` have different absolute
values. So no function of the multiplicative integral returns the absolute value of the period
(`no_period_norm_of_holonomy`). The norm in `eq:mi-sw-abelianisation` has to be taken of a chosen
logarithm, on which the Killing form is `8 c²` (`QOU.CartanTraceForm.trace_ad_cartan_sq`).

Archimedean step: T3 no_period_norm_of_holonomy

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Matrix Complex

namespace QOU.Transcendental.BringsSurface

/-- **No norm of the holonomy equals the absolute value of the period.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem no_period_norm_of_holonomy :
    ¬ ∃ N : Matrix (Fin 2) (Fin 2) ℂ → ℝ, ∀ c : ℂ,
      N (NormedSpace.exp ℂ ((2 * Real.pi * I * c) • !![(1 : ℂ), 0; 0, -1])) =
        ‖2 * Real.pi * I * c‖ := by
  rintro ⟨N, hN⟩
  have h : (2 * Real.pi * I * 1) • !![(1 : ℂ), 0; 0, -1] =
      Matrix.diagonal ![2 * Real.pi * I, -(2 * Real.pi * I)] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp
  have h1 : NormedSpace.exp ℂ ((2 * Real.pi * I * 1) • !![(1 : ℂ), 0; 0, -1]) = 1 := by
    rw [h, Matrix.exp_diagonal, ← Matrix.diagonal_one]
    congr 1; ext i
    rw [Pi.coe_exp ℂ, ← Complex.exp_eq_exp_ℂ]
    fin_cases i <;> simp [Complex.exp_neg, Complex.exp_two_pi_mul_I]
  have e1 := hN 1
  have e0 := hN 0
  rw [h1] at e1
  rw [mul_zero, zero_smul, NormedSpace.exp_zero, e1] at e0
  simp [Real.pi_ne_zero] at e0

end QOU.Transcendental.BringsSurface
