import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap.EventuallyNormLt

/-!
# `TurnSection.unitary_diff`

Archimedean step: T1 TurnSection.unitary_diff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}
variable (S S' : TurnSection Γ)

/-- The path of the curve `j` that compares it with the other section. -/
structure TurnSection.IsPath (j : Fin S.r) (G : ℝ → SL2C) : Prop where
  smooth : ∀ a b, ContDiff ℝ 2 fun x => G x a b
  same : ∀ x, SameFrame (G x) ((S'.s (S.E j x • origin))⁻¹ * S.E j x)
  unitary : ∀ x, IsUnitary (G x)
  periodic : ∀ x, SameFrame (G (x + 1)) (G x)

variable {S S'}

theorem TurnSection.unitary_diff {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : IsUnitary ((S'.s p)⁻¹ * S.s p) :=
  isUnitary_inv_mul (S'.base p hp) (S.base p hp)

end QOU.HyperbolicVolume.Neumann
