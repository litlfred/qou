import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.HasDerivAtFundSol
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.Variation

/-!
# The endpoint of a fundamental solution is entire in the coupling

Archimedean step: T1 differentiable_fundSol_param
-/

set_option autoImplicit false

open Set Filter Topology
namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **The endpoint of the fundamental solution is complex differentiable in the coupling.** -/
theorem differentiable_fundSol_param [CompleteSpace A] {B : ℝ → A} (hB : ContinuousOn B (Icc 0 1))
    {U : ℂ → ℝ → A} (hU : ∀ κ, IsFundSol (fun t => κ • B t) (U κ)) :
    Differentiable ℂ (fun κ => U κ 1) := by
  intro κ
  obtain ⟨V, hV0, hV⟩ := exists_variation hB (hU κ)
  exact (hasDerivAt_fundSol_param hB hU hV0 hV).differentiableAt

end KZHolonomy
