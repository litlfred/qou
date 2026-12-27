/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Measurability
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.NormBound
import Mathlib.MeasureTheory.Function.L2Space

/-!
# DeTurck–Gluck, Theorem 7 on `S³` and `H³`: the bound for the helicity

`|H(V)| ≤ N(R) |V|²` on a compact `Ω` with the volume of a ball of radius `R`. The norm bound for the
Biot–Savart operator (`deTurckGluckS3H3`) gives this by the Cauchy–Schwarz inequality. The
Biot–Savart field is shown to be square integrable, so that the integral `H(V)` converges.

The bounds on the 3-sphere and on hyperbolic 3-space themselves are `abs_helicity_le_S3`
(`Sphere3/HelicityBound.lean`) and `abs_helicity_le_H3` (`HyperbolicSpace3/HelicityBound.lean`).

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `abs_helicityM_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

variable {g : Geometry} {X : ConstCurvature3Space g}

/-- **The helicity bound of DeTurck–Gluck, Theorem 7**: `BS(V)` is square integrable on `Ω`, and
`|H(V)| ≤ N(R) |V|²_{L²(Ω)}`. -/
theorem abs_helicityM_le [SecondCountableTopology X.M] [X.IsMeasurable] {Ω : Set X.M}
    (hΩ : IsCompact Ω) {R : ℝ} (hR : 0 < R) (hRπ : g = .sphere → R ≤ π)
    (hvol : X.vol Ω = ENNReal.ofReal (ballVolume g R)) {V : X.M → E3} (hV : ContinuousOn V Ω) :
    MemLp (biotSavartM X Ω V) 2 (X.vol.restrict Ω) ∧
      |helicity X.vol Ω (biotSavartM X Ω V) V| ≤ normBound g R * l2sq X.vol Ω V := by
  have hm : MeasurableSet Ω := hΩ.measurableSet
  have hVm : AEStronglyMeasurable V (X.vol.restrict Ω) := hV.aestronglyMeasurable hm
  haveI : IsFiniteMeasure (X.vol.restrict Ω) :=
    ⟨by rw [Measure.restrict_apply_univ, hvol]; exact ENNReal.ofReal_lt_top⟩
  have hVL : MemLp V 2 (X.vol.restrict Ω) := by
    obtain ⟨C, hC⟩ := hΩ.exists_bound_of_continuousOn hV
    exact MemLp.of_bound hVm C ((ae_restrict_iff' hm).mpr (Filter.Eventually.of_forall hC))
  have hsq := lintegral_sq_biotSavartM_le X hΩ hR hRπ hvol hV
  have hBL : MemLp (biotSavartM X Ω V) 2 (X.vol.restrict Ω) := by
    refine memLp_iff.mpr ?_
    rw [eLpNorm_lt_top_iff_lintegral_rpow_enorm_lt_top (by norm_num) (by norm_num)]
    refine lt_of_le_of_lt ?_ (lt_of_le_of_lt hsq ENNReal.ofReal_lt_top)
    refine le_of_eq (lintegral_congr fun x => ?_)
    simp
    all_goals exact aestronglyMeasurable_biotSavartM hVm
  refine ⟨hBL, ?_⟩
  by_cases hΩ0 : 0 < X.vol Ω
  · exact helicity_bound_of_norm_bound (normBound_nonneg hR hRπ) hBL hVL
      (deTurckGluckS3H3 X Ω hΩ hΩ0 R hR hRπ hvol V hV)
  · have h0 : X.vol.restrict Ω = 0 := Measure.restrict_eq_zero.mpr (le_antisymm (not_lt.mp hΩ0) zero_le')
    simp [helicity, l2sq, h0]

end QOU.FluidDynamics.DeTurckGluck
