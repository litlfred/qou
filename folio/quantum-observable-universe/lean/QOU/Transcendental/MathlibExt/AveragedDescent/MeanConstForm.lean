import QOU.Transcendental.MathlibExt.AveragedDescent.IntegrableOnEval

/-!
# A limit of exact invariant forms is exact, step 2 of 15: `mean_constForm`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.mean_constForm`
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

/-- The mean value of a function on the vertices. -/
noncomputable def mean (γ : Γ) : smoothForms F U 0 →ₗ[ℝ] F where
  toFun η := (∫ p in B.K, η.1 (B.v γ p) ∂μ) ![]
  map_add' η ζ := by
    have h := integral_add (B.integrableOn_eval γ η) (B.integrableOn_eval γ ζ)
    exact (congrArg (fun f : E [⋀^Fin 0]→L[ℝ] F => f ![]) h)
  map_smul' c η := by
    have h := integral_smul (μ := μ.restrict B.K) c fun p => η.1 (B.v γ p)
    exact (congrArg (fun f : E [⋀^Fin 0]→L[ℝ] F => f ![]) h)

theorem mean_constForm (γ : Γ) (y : F) : B.mean (μ := μ) γ (constForm y : smoothForms F U 0) = y := by
  let z : E [⋀^Fin 0]→L[ℝ] F := ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) y
  have h : ∫ p in B.K, (constForm y : smoothForms F U 0).1 (B.v γ p) ∂μ = ∫ _ in B.K, z ∂μ :=
    setIntegral_congr_fun B.isCompact.measurableSet fun p hp =>
      ofFun_apply contDiffOn_const (B.mapsTo γ hp)
  change (∫ p in B.K, (constForm y : smoothForms F U 0).1 (B.v γ p) ∂μ) ![] = y
  rw [h, setIntegral_const, B.measure_eq_one, one_smul]
  rfl

end AveragedCones

end MathlibExt.SmoothForms
