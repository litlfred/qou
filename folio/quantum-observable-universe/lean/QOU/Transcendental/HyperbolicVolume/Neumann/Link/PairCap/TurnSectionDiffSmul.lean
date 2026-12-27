import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap.TurnSectionUnitaryDiff

/-!
# `TurnSection.diff_smul`

Archimedean step: T1 TurnSection.diff_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}
variable (S S' : TurnSection Γ)
variable {S S'}

theorem TurnSection.diff_smul (γ : Γ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) (h : p ∉ S.link) (h' : p ∉ S'.link) :
    SameFrame ((S'.s (γ • p))⁻¹ * S.s (γ • p)) ((S'.s p)⁻¹ * S.s p) := by
  have h3 := (S'.equivariant γ γ.2 p ⟨hp, h'⟩).inv_mul (S.equivariant γ γ.2 p ⟨hp, h⟩)
  rwa [mul_inv_rev, mul_assoc, inv_mul_cancel_left] at h3

end QOU.HyperbolicVolume.Neumann
