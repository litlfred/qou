import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap

/-!
# `TurnSection.lift_smul`

The translate of a lift.

Archimedean step: T1 TurnSection.lift_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The translate of a lift. -/
theorem TurnSection.lift_smul [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S : TurnSection Γ) (γ : Γ)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) {β : (Fin 3 → ℝ) → SL2C} (hβ : IsLift S.s p β) :
    IsLift S.s (γ • p) fun q => (γ : SL2C) * β (γ⁻¹ • q) := by
  have hpU : γ • p ∈ upperHalfSpace := (smul_mem_upperHalfSpace γ).2 hp.1
  have h0 : γ⁻¹ • (γ • p) = p := inv_smul_smul γ p
  have hc := contDiffAt_smul γ⁻¹ hpU
  have h1 : ∀ a b, ContDiffAt ℝ 2 (fun q => β (γ⁻¹ • q) a b) (γ • p) := fun a b =>
    ContDiffAt.comp (g := fun q => β q a b) (γ • p) (by rw [h0]; exact hβ.contDiffAt a b) hc
  have h2 : Tendsto (fun q => γ⁻¹ • q) (𝓝 (γ • p)) (𝓝 p) := by have := hc.continuousAt.tendsto; rwa [h0] at this
  refine ⟨fun a b => ?_, ?_⟩
  · simp only [mul_entry]
    exact (contDiffAt_const.mul (h1 0 b)).add (contDiffAt_const.mul (h1 1 b))
  · filter_upwards [h2.eventually hβ.same, h2.eventually ((S.isOpen_compl_link h).mem_nhds hp)] with q h3 h4
    have h5 := S.equivariant γ γ.2 _ h4
    rw [show (γ : SL2C) • (γ⁻¹ • q) = q from smul_inv_smul γ q] at h5
    exact h5.trans (h3.mul_left _)

end QOU.HyperbolicVolume.Neumann
