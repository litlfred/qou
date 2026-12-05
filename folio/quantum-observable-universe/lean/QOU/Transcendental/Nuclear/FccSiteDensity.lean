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
side `a √2`. -/
noncomputable def siteDensity (a : ℝ) : ℝ := 4 / (a * Real.sqrt 2) ^ 3

theorem siteDensity_eq {a : ℝ} (ha : 0 < a) : siteDensity a = Real.sqrt 2 / a ^ 3 := by
  have h2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  have hs : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  unfold siteDensity
  field_simp
  nlinarith [h2]

theorem siteDensity_mul_cube {a : ℝ} (ha : 0 < a) : siteDensity a * a ^ 3 = Real.sqrt 2 := by
  rw [siteDensity_eq ha]; field_simp

theorem siteDensity_pos {a : ℝ} (ha : 0 < a) : 0 < siteDensity a := by
  rw [siteDensity_eq ha]
  have : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  positivity

theorem siteDensity_strictAnti {a b : ℝ} (ha : 0 < a) (hab : a < b) :
    siteDensity b < siteDensity a := by
  have hb : 0 < b := ha.trans hab
  rw [siteDensity_eq ha, siteDensity_eq hb]
  have hs : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have : a ^ 3 < b ^ 3 := pow_lt_pow_left₀ hab ha.le (by norm_num)
  exact div_lt_div_of_pos_left hs (by positivity) this

/-- Inverse: the spacing giving density `ρ` satisfies `a³ = √2 / ρ`. -/
theorem cube_spacing_eq {a ρ : ℝ} (ha : 0 < a) (hρ : siteDensity a = ρ) :
    a ^ 3 = Real.sqrt 2 / ρ := by
  have hp := siteDensity_pos ha
  rw [hρ] at hp
  have := siteDensity_mul_cube ha
  rw [hρ] at this
  field_simp
  linarith

end Real

end QOU.Nuclear.FccSiteDensity
