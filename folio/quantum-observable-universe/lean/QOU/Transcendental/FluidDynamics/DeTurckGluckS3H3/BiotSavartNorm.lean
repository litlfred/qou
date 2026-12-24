/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.PointsNull

/-!
# DeTurck–Gluck on `S³` and `H³`: the size of the Biot–Savart integral

Archimedean step: T3 `enorm_biotSavartM_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

/-- `|BS(V)(y)| ≤ ∫_Ω |V(x)| |φ'(d(x, y))| dx`. -/
theorem enorm_biotSavartM_le (Ω : Set X.M) (V : X.M → E3) (y : X.M) :
    ‖biotSavartM X Ω V y‖ₑ
      ≤ ∫⁻ x in Ω, ‖V x‖ₑ * ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol := by
  have hcross : ∀ u v : E3, ‖cross u v‖ ≤ ‖u‖ * ‖v‖ := by
    intro u v
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq]
    simp only [cross, Fin.sum_univ_three, cross_apply]
    simp
    nlinarith [sq_nonneg (u 0 * v 0 + u 1 * v 1 + u 2 * v 2)]
  refine (enorm_integral_le_lintegral_enorm _).trans (lintegral_mono_ae (ae_restrict_of_ae ?_))
  filter_upwards [compl_mem_ae_iff.mpr (X.vol_singleton y)] with x hx
  rw [← ofReal_norm, ← ofReal_norm, ← ENNReal.ofReal_mul (norm_nonneg _)]
  refine ENNReal.ofReal_le_ofReal ((hcross _ _).trans (le_of_eq ?_))
  rw [LinearIsometryEquiv.norm_map, norm_smul, X.gradDist_norm x y hx, mul_one, Real.norm_eq_abs]

end QOU.FluidDynamics.DeTurckGluck
