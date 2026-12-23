import QOU.Transcendental.MathlibExt.AveragedDescent.MeanConstForm

/-!
# A limit of exact invariant forms is exact, step 3 of 15: `totalD_cone`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.totalD_cone`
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

/-- The homotopy formula. -/
theorem totalD_cone (γ : Γ) (t : TotalForms F U) :
    totalD (B.cone (μ := μ) F γ t) = t - B.cone (μ := μ) F γ (totalD t) -
      constTotal U (B.mean (μ := μ) γ (t 0)) := by
  funext n
  match n with
  | 0 =>
    refine ext fun x hx => ?_
    change (0 : E [⋀^Fin 0]→L[ℝ] F) = (t 0).1 x -
      (avgCone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ) (d (t 0))).1 x -
        (constForm (B.mean (μ := μ) γ (t 0))).1 x
    rw [avgCone_d_zero μ (B.v γ) B.measure_eq_one _ _ _ _ hx, sub_sub_cancel, eq_comm, sub_eq_zero]
    refine Eq.trans ?_ (ofFun_apply contDiffOn_const hx).symm
    ext w
    exact congrArg (fun y => (∫ p in B.K, (t 0).1 (B.v γ p) ∂μ) y) (Subsingleton.elim w ![])
  | n + 1 =>
    have h := d_avgCone_add μ (B.v γ) B.measure_eq_one B.convex B.isCompact (B.mapsTo γ) (t (n + 1))
    change d (avgCone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ) (t (n + 1))) = t (n + 1) -
      avgCone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ) (d (t (n + 1))) - 0
    rw [sub_zero]
    exact eq_sub_of_add_eq h

end AveragedCones

end MathlibExt.SmoothForms
