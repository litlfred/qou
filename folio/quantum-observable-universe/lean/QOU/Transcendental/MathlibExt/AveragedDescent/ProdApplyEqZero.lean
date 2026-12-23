import QOU.Transcendental.MathlibExt.AveragedDescent.CochainTotalD

/-!
# A limit of exact invariant forms is exact, step 10 of 15: `prod_apply_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.prod_apply_eq_zero`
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

omit [CompleteSpace F] in
theorem prod_apply_eq_zero (k : ℕ) (γ : Fin k → Γ) (n : ℕ) (t : TotalForms F U)
    (ht : t (n + k) = 0) : B.coneProd (μ := μ) F k γ t n = 0 := by
  induction k generalizing t with
  | zero => exact ht
  | succ k ih =>
    exact ih (Fin.tail γ) _ ((congrArg
      (avgCone μ (B.v (γ 0)) B.convex B.isCompact (B.mapsTo (γ 0))) ht).trans (map_zero _))

end AveragedCones

end MathlibExt.SmoothForms
