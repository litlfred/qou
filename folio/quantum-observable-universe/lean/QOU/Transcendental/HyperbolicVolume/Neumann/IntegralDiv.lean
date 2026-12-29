import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts

/-!
# The integral of the divergence of a field with compact support is zero

Archimedean step: T3 integral_div_eq_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

/-- The divergence of a vector field. -/
noncomputable def div (W : (Fin 3 → ℝ) → Fin 3 → ℂ) (p : Fin 3 → ℝ) : ℂ := ∑ i, fderiv ℝ (fun q => W q i) p (Pi.single i 1)

/-- The integral of the divergence of a field with compact support is zero. -/
theorem integral_div_eq_zero {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ i, ContDiff ℝ 1 fun q => W q i)
    (hc : ∀ i, HasCompactSupport fun q => W q i) : Integrable (div W) ∧ ∫ p, div W p = 0 := by
  have h1 : ∀ i, Integrable fun p => fderiv ℝ (fun q => W q i) p (Pi.single i 1) := fun i =>
    (((hW i).continuous_fderiv (by simp)).clm_apply continuous_const).integrable_of_hasCompactSupport ((hc i).fderiv_apply ℝ _)
  refine ⟨integrable_finset_sum _ fun i _ => h1 i, (integral_finset_sum _ fun i _ => h1 i).trans (Finset.sum_eq_zero fun i _ => ?_)⟩
  have := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (μ := volume) (f := fun _ : Fin 3 → ℝ => (1 : ℂ)) (g := fun q => W q i)
    (v := Pi.single i 1) (by simp) (by simpa using h1 i) (by simpa using (hW i).continuous.integrable_of_hasCompactSupport (hc i))
    (fun x _ => differentiableAt_const _) (fun x _ => (hW i).differentiable (by simp) x)
  simpa using this

end QOU.HyperbolicVolume.Neumann
