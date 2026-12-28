/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SquareIntegral

/-!
# DeTurck–Gluck, Theorem 7 on `S³` and `H³`, proved

The Biot–Savart operator on a compact `Ω` has norm at most `N(R)` on `L²(Ω)`, where `R` is the
radius of a ball of the volume of `Ω`. The estimate is `lintegral_sq_biotSavartM_le`; here it is
written with the `L²` norms.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `deTurckGluckS3H3`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

/-- **DeTurck–Gluck Thm 7, the `S³` and `H³` clauses**: `|BS(V)|_{L²(Ω)} ≤ N(R) |V|_{L²(Ω)}`.

The spaces themselves are `sphereSpace` (`Sphere3/DeTurckGluck.lean`, `deTurckGluckS3`) and
`hyperbolicSpace` (`HyperbolicSpace3/DeTurckGluck.lean`, `deTurckGluckH3`).

Cited result: 0406276v1#theorem:7 -/
theorem deTurckGluckS3H3 : DeTurckGluckS3H3 X := by
  intro Ω hΩ _ R hR hRπ hvol V hV
  have hV0 : 0 ≤ l2sq X.vol Ω V := integral_nonneg fun x => by positivity
  rw [← ENNReal.ofReal_le_ofReal_iff (by positivity)]
  refine le_trans ?_ (lintegral_sq_biotSavartM_le X hΩ hR hRπ hvol hV)
  by_cases hi : IntegrableOn (fun y => ‖biotSavartM X Ω V y‖ ^ 2) Ω X.vol
  · rw [l2sq, ofReal_integral_eq_lintegral_ofReal hi
      (Eventually.of_forall fun x => by positivity)]
    refine le_of_eq (lintegral_congr fun x => ?_)
    rw [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
  · rw [l2sq, integral_undef hi, ENNReal.ofReal_zero]; exact zero_le _

end QOU.FluidDynamics.DeTurckGluck
