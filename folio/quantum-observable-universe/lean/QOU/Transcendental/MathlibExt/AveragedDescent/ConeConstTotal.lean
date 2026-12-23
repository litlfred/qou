import QOU.Transcendental.MathlibExt.AveragedDescent.TotalDCone

/-!
# A limit of exact invariant forms is exact, step 4 of 15: `cone_constTotal`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.cone_constTotal`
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
theorem cone_constTotal (γ : Γ) (y : F) : B.cone (μ := μ) F γ (constTotal U y) = 0 :=
  funext fun _ => map_zero (avgCone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ))

end AveragedCones

end MathlibExt.SmoothForms
