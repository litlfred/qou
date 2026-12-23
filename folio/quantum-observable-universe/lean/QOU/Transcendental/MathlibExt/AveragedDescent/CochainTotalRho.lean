import QOU.Transcendental.MathlibExt.AveragedDescent.TotalRhoProd

/-!
# A limit of exact invariant forms is exact, step 8 of 15: `cochain_totalRho`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.cochain_totalRho`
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

theorem cochain_totalRho (k : ℕ) (g : Γ) (γ : Fin (k + 1) → Γ) (t : TotalForms F U) :
    B.cochain (μ := μ) k (A.totalRho σ g t) (fun i => g * γ i) = σ g (B.cochain (μ := μ) k t γ) := by
  refine Eq.trans ?_ (B.mean_formsρ σ g (γ (Fin.last k)) _)
  exact congrArg (fun s : TotalForms F U => B.mean (μ := μ) (g * γ (Fin.last k)) (s 0))
    (B.totalRho_prod σ k g (Fin.init γ) t).symm

end AveragedCones

end MathlibExt.SmoothForms
