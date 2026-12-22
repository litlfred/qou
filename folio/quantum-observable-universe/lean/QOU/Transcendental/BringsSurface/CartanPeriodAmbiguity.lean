/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The Cartan holonomy does not determine the size of the period

By `tendsto_orderedProd_circle` the multiplicative integral of a Cartan-valued connection around a
circle is `exp ((2πi c) H)`, with `c` the sum of the enclosed residues. The Cartan subalgebra of
`𝔰𝔩₂(ℂ)` sits in the algebra of diagonal matrices, written here as `Fin 2 → ℂ` with
`H = (1, -1)`. The residues `0` and `1` give the same element, the identity, while the periods `0`
and `2πi` have different absolute values. So no function of the multiplicative integral returns
the absolute value of the period (`no_period_norm_of_holonomy`), and
`conj:mi-sw-abelianisation` compares group elements.

Archimedean step: T3 no_period_norm_of_holonomy

## References
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Complex

namespace QOU.Transcendental.BringsSurface

/-- **No function of the holonomy returns the absolute value of the period.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem no_period_norm_of_holonomy :
    ¬ ∃ N : (Fin 2 → ℂ) → ℝ, ∀ c : ℂ,
      N (NormedSpace.exp ℂ ((2 * Real.pi * I * c) • ![(1 : ℂ), -1])) =
        ‖2 * Real.pi * I * c‖ := by
  rintro ⟨N, hN⟩
  have h1 : NormedSpace.exp ℂ ((2 * Real.pi * I * 1) • ![(1 : ℂ), -1]) = 1 := by
    ext i
    rw [Pi.coe_exp ℂ, ← Complex.exp_eq_exp_ℂ]
    fin_cases i <;> simp [Complex.exp_neg, Complex.exp_two_pi_mul_I]
  have e1 := hN 1
  have e0 := hN 0
  rw [h1] at e1
  rw [mul_zero, zero_smul, NormedSpace.exp_zero, e1] at e0
  simp [Real.pi_ne_zero] at e0

end QOU.Transcendental.BringsSurface
