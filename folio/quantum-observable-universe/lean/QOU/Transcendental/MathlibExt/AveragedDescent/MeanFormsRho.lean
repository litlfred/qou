import QOU.Transcendental.MathlibExt.AveragedDescent.TotalRhoCone

/-!
# A limit of exact invariant forms is exact, step 6 of 15: `mean_formsρ`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.mean_formsρ`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology

variable {Γ E F P : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]

namespace AveragedCones

variable {A : SmoothAction Γ U} {μ : Measure P} [IsFiniteMeasureOnCompacts μ]
  (B : AveragedCones A μ) (σ : Γ →* (F →L[ℝ] F))

/-- The mean values are equivariant. -/
theorem mean_formsρ (g γ : Γ) (η : smoothForms F U 0) :
    B.mean (μ := μ) (g * γ) (A.formsρ σ 0 g η) = σ g (B.mean (μ := μ) γ η) := by
  let T : (E [⋀^Fin 0]→L[ℝ] F) →L[ℝ] E [⋀^Fin 0]→L[ℝ] F :=
    ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F (ι := Fin 0) (σ g)
  have h : ∫ p in B.K, (A.formsρ σ 0 g η).1 (B.v (g * γ) p) ∂μ =
      T (∫ p in B.K, η.1 (B.v γ p) ∂μ) := by
    rw [← T.integral_comp_comm (B.integrableOn_eval γ η)]
    refine setIntegral_congr_fun B.isCompact.measurableSet fun p hp => ?_
    refine (A.formsρ_apply σ g η (B.mapsTo (g * γ) hp)).trans ?_
    have hq : A.act g⁻¹ (B.v (g * γ) p) = B.v γ p := by
      rw [B.v_mul, ← B.act_eq, A.act_inv_act g (B.mapsTo γ hp)]
    rw [hq]
    ext w
    exact congrArg (fun y => σ g (η.1 (B.v γ p) y)) (Subsingleton.elim _ _)
  exact congrArg (fun f : E [⋀^Fin 0]→L[ℝ] F => f ![]) h

end AveragedCones

end MathlibExt.SmoothForms
