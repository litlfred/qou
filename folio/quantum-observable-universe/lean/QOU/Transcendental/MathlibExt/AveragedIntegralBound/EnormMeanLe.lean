import QOU.Transcendental.MathlibExt.AveragedIntegralBound.LintegralAvgConeLe

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 5 of 8: `enorm_mean_le`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.AveragedCones.enorm_mean_le`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology ENNReal NNReal

variable {Γ E F P : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E} [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]

namespace AveragedCones

variable {A : SmoothAction Γ U} {μ : Measure P} [IsFiniteMeasureOnCompacts μ]
  (B : AveragedCones A μ) {ν : Measure E} {C : Set E}

/-- The mean over the vertices is bounded for the integral norm. -/
theorem enorm_mean_le (γ : Γ) (hC : IsCompact C) (hCU : C ⊆ U) (hKC : MapsTo (B.v γ) B.K C)
    {c : ℝ≥0} (hc : μ.map (B.v γ) ≤ c • ν) (η : smoothForms F U 0) :
    ‖B.mean (μ := μ) γ η‖ₑ ≤ c * ∫⁻ x in C, ‖η.1 x‖ₑ ∂ν := by
  have h : ‖(∫ p in B.K, η.1 (B.v γ p) ∂μ) ![]‖ ≤ ‖∫ p in B.K, η.1 (B.v γ p) ∂μ‖ := by
    refine (ContinuousAlternatingMap.le_opNorm _ _).trans_eq ?_
    rw [Fin.prod_univ_zero, mul_one]
  refine (enorm_le_iff_norm_le.2 h).trans ((enorm_integral_le_lintegral_enorm _).trans ?_)
  exact setLIntegral_comp_le (f := fun x => ‖η.1 x‖ₑ) hC.measurableSet hKC hc
    ((η.2.1.continuousOn.mono hCU).enorm.aemeasurable hC.measurableSet)

end AveragedCones

end MathlibExt.SmoothForms
