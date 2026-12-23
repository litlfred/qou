import QOU.Transcendental.MathlibExt.AveragedDescent.MeanFormsRho

/-!
# A limit of exact invariant forms is exact, step 7 of 15: `totalRho_prod`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.totalRho_prod`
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

variable (F) in
/-- The products of the means of the cone operators. -/
noncomputable def coneProd (k : ℕ) (γ : Fin k → Γ) : TotalForms F U →ₗ[ℝ] TotalForms F U :=
  prod (B.cone (μ := μ) F) k γ

/-- The mean over the vertices of the integrals over straight simplices. -/
noncomputable def cochain (k : ℕ) (t : TotalForms F U) (γ : Fin (k + 1) → Γ) : F :=
  B.mean (μ := μ) (γ (Fin.last k)) (B.coneProd (μ := μ) F k (Fin.init γ) t 0)

theorem totalRho_prod (k : ℕ) (g : Γ) (γ : Fin k → Γ) (t : TotalForms F U) :
    A.totalRho σ g (B.coneProd (μ := μ) F k γ t) =
      B.coneProd (μ := μ) F k (fun i => g * γ i) (A.totalRho σ g t) := by
  induction k generalizing t with
  | zero => rfl
  | succ k ih =>
    refine (ih (Fin.tail γ) (B.cone (μ := μ) F (γ 0) t)).trans ?_
    exact congrArg (B.coneProd (μ := μ) F k fun i => g * Fin.tail γ i)
      (B.totalRho_cone σ g (γ 0) t)

end AveragedCones

end MathlibExt.SmoothForms
