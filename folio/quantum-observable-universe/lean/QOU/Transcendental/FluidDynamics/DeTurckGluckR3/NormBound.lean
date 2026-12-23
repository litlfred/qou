/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.SquareIntegral

/-!
# DeTurck–Gluck, Theorem 7 on `ℝ³`, proved

The Biot–Savart operator on a compact `Ω ⊂ ℝ³` has norm at most `R` on `L²(Ω)`, where `R` is the
radius of a ball of the volume of `Ω`. The size of the operator is at most that of the integral
operator with kernel `1 / (4π|y - x|²)` (`enorm_biotSavart_le`), the integral of this kernel over
`Ω` is at most `R` for every pole (`lintegral_kernel_le`), and Schur's test gives the bound.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `deTurckGluckR3`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

/-- **DeTurck–Gluck Thm 7, the `ℝ³` clause**: `|BS(V)|_{L²(Ω)} ≤ R |V|_{L²(Ω)}`.

Cited result: 0406276v1#theorem:7 (part; missing:
that S^3 and H^3 satisfy the axioms assumed here) -/
theorem deTurckGluckR3 : DeTurckGluckR3 := by
  intro Ω hΩ _ R hR hvol V hV
  have hV0 : 0 ≤ l2sq volume Ω V := integral_nonneg fun x => by positivity
  rw [← ENNReal.ofReal_le_ofReal_iff (by positivity)]
  refine le_trans ?_ (lintegral_sq_biotSavart_le hΩ hR hvol hV)
  by_cases hi : IntegrableOn (fun y => ‖biotSavart Ω V y‖ ^ 2) Ω
  · rw [l2sq, ofReal_integral_eq_lintegral_ofReal hi
      (Filter.Eventually.of_forall fun x => by positivity)]
    refine le_of_eq (lintegral_congr fun x => ?_)
    rw [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
  · rw [l2sq, integral_undef hi, ENNReal.ofReal_zero]; exact zero_le _

end QOU.FluidDynamics.DeTurckGluck
