import QOU.Transcendental.MathlibExt.AveragedDescent.TotalDHomog

/-!
# A limit of exact invariant forms is exact, step 12 of 15: `fill_totalAvg_smul`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.fill_totalAvg_smul`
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
/-- The averages of an equivariant cochain of forms are equivariant. -/
theorem fill_totalAvg_smul (c : Cutoff A) (k : ℕ) (w : (Fin (k + 1) → Γ) → TotalForms F U)
    (hw : ∀ g γ, w (fun i => g * γ i) = A.totalRho σ g (w γ)) (g : Γ) (γ : Fin k → Γ) :
    fill (c.totalAvg σ) k w (fun i => g * γ i) =
      A.totalRho σ g (fill (c.totalAvg σ) k w γ) := by
  funext n
  refine Eq.trans ?_ ((c.averaging σ n).avg_smul g fun γ₀ => w (Fin.cons γ₀ γ) n).symm
  refine congrArg (c.averaging σ n).avg (funext fun γ₀ => ?_)
  refine Eq.trans ?_ (congrFun (hw g (Fin.cons (g⁻¹ * γ₀) γ)) n)
  refine congrArg (fun y => w y n) (funext fun i => ?_)
  refine Fin.cases ?_ (fun i => ?_) i
  · exact (mul_inv_cancel_left g γ₀).symm
  · rfl

end AveragedCones

end MathlibExt.SmoothForms
