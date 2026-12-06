import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import QOU.Core.FccSiteDensity

/-!
# FCC site density: the archimedean instance

The generic algebra lives in `QOU.Core.FccSiteDensity` (same namespace). This file keeps the instance over `ℝ`, where `√2` is `Real.sqrt 2`.

Archimedean step: `siteDensity` over `ℝ`.
-/

namespace QOU.Nuclear.FccSiteDensity

section Real

/-- Site density of the FCC lattice with nearest-neighbour spacing `a`: 4 sites per cube of
side `a √2`. The ordered-field consequences (`siteDensityWith_mul_cube`, `_pos`, `_strictAnti`,
`cube_spacing_eq_of`) are in `QOU.Core.FccSiteDensity`. -/
noncomputable def siteDensity (a : ℝ) : ℝ := siteDensityWith (Real.sqrt 2) a

/-- The archimedean step: `√2` is a positive real square root of `2`. -/
theorem siteDensity_eq {a : ℝ} (ha : 0 < a) : siteDensity a = Real.sqrt 2 / a ^ 3 :=
  siteDensityWith_eq (Real.mul_self_sqrt (by norm_num)) (Real.sqrt_pos.mpr (by norm_num)) ha

end Real

end QOU.Nuclear.FccSiteDensity
