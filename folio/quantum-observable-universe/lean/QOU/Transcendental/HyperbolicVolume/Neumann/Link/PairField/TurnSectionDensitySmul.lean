import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairField.TurnSectionLiftSmul

/-!
# `TurnSection.density_smul`

The density of a section is invariant.

Archimedean step: T1 TurnSection.density_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The density of a section is invariant. -/
theorem TurnSection.density_smul [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S : TurnSection Γ) (γ : Γ)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace \ S.link) {β β' : (Fin 3 → ℝ) → SL2C} (hβ : IsLift S.s p β) (hβ' : IsLift S.s (γ • p) β') :
    ((γ • p) 2 : ℂ) ^ 3 * density β' (γ • p) = (p 2 : ℂ) ^ 3 * density β p := by
  rw [← density_mul_left (γ : SL2C) hβ]
  refine density_smul_of_lift hp.1 (hβ.mul_left γ) hβ' ?_
  filter_upwards [(S.isOpen_compl_link h).mem_nhds hp] with q hq using S.equivariant γ γ.2 q hq

end QOU.HyperbolicVolume.Neumann
