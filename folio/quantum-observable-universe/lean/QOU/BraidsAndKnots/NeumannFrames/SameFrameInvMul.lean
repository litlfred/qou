import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleOfTurn
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection

/-!
# `SameFrame.inv_mul`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} (S S' : TurnSection Γ)

theorem SameFrame.inv_mul {g g' h h' : SL2C} (h1 : SameFrame g g') (h2 : SameFrame h h') : SameFrame (g⁻¹ * h) (g'⁻¹ * h') := by
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (mul_neg _ _)
  · exact Or.inr (by rw [sl_inv_neg, neg_mul])
  · exact Or.inl (by rw [sl_inv_neg, neg_mul_neg])

end QOU.HyperbolicVolume.Neumann
