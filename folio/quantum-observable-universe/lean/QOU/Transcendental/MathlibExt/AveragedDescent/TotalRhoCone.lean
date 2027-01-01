import QOU.Transcendental.MathlibExt.AveragedDescent.ConeConstTotal

/-!
# A limit of exact invariant forms is exact, step 5 of 15: `totalRho_cone`

The overview is in `QOU.Transcendental.MathlibExt.AveragedDescent`.

Archimedean step: T3 `SmoothForms.AveragedCones.totalRho_cone`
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

/-- The means of the cone operators are equivariant. -/
theorem totalRho_cone (g γ : Γ) (t : TotalForms F U) :
    A.totalRho σ g (B.cone (μ := μ) F γ t) = B.cone (μ := μ) F (g * γ) (A.totalRho σ g t) := by
  funext n
  refine ext fun x hx => ?_
  let T : (E [⋀^Fin n]→L[ℝ] F) →L[ℝ] E [⋀^Fin n]→L[ℝ] F :=
    (ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F (ι := Fin n) (σ g)).comp
      (ContinuousAlternatingMap.compContinuousLinearMapCLM (fderiv ℝ (A.act g⁻¹) x))
  have hT (η : smoothForms F U n) : (A.formsρ σ n g η).1 x = T (η.1 (A.act g⁻¹ x)) :=
    A.formsρ_apply σ g η hx
  have hx' := A.mapsTo g⁻¹ hx
  refine (hT _).trans ?_
  change T ((avgCone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ) (t (n + 1))).1 _) =
    (avgCone μ (B.v (g * γ)) B.convex B.isCompact (B.mapsTo (g * γ))
      (A.formsρ σ (n + 1) g (t (n + 1)))).1 x
  rw [avgCone_apply _ _ _ _ _ _ hx', avgCone_apply _ _ _ _ _ _ hx,
    ← T.integral_comp_comm (integrableOn_cone μ (B.v γ) B.convex B.isCompact (B.mapsTo γ) _ hx')]
  refine setIntegral_congr_fun B.isCompact.measurableSet fun p hp => ?_
  have h₁ := A.formsρ_coneOp σ B.convex B.L B.act_eq g ⟨_, B.mapsTo γ hp⟩ ⟨_, B.mapsTo (g * γ) hp⟩
    ((B.v_mul g γ p).trans (congrFun (B.act_eq g).symm _)) (t (n + 1))
  have h₂ := congrArg (fun η : smoothForms F U n => η.1 x) h₁
  try dsimp only at h₂
  rw [hT, coneOp_apply _ _ _ hx', coneOp_apply _ _ _ hx] at h₂
  exact h₂

end AveragedCones

end MathlibExt.SmoothForms
