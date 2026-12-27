import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionPointAddOne

/-!
# `TurnSection.exists_smul_point`

Each point of a curve is a translate of a point with the parameter in `[0, 1]`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

/-- Each point of a curve is a translate of a point with the parameter in `[0, 1]`. -/
theorem exists_smul_point (j : Fin S.r) (x : ℝ) : ∃ γ : Γ, ∃ y ∈ Icc (0 : ℝ) 1, γ • (S.E j x • origin) = S.E j y • origin := by
  have h1 : ∀ (n : ℕ) (x : ℝ), ∃ γ : Γ, γ • (S.E j x • origin) = S.E j (x + n) • origin := fun n => by
    induction n with
    | zero => exact fun x => ⟨1, by rw [one_smul, Nat.cast_zero, add_zero]⟩
    | succ n ih =>
      intro x
      obtain ⟨γ, h⟩ := ih x
      refine ⟨⟨S.deck j, S.deck_mem j⟩ * γ, ?_⟩
      rw [mul_smul, h, ← S.point_add_one]; push_cast; rw [add_assoc]
  have h2 : ∀ (n : ℤ) (x : ℝ), ∃ γ : Γ, γ • (S.E j x • origin) = S.E j (x + n) • origin := fun n x => by
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · simpa using h1 m x
    · obtain ⟨γ, h⟩ := h1 m (x + ((-(m : ℤ) : ℤ) : ℝ))
      refine ⟨γ⁻¹, ?_⟩
      rw [inv_smul_eq_iff, h]; push_cast; rw [neg_add_cancel_right]
  obtain ⟨γ, h⟩ := h2 (-⌊x⌋) x
  refine ⟨γ, _, ⟨?_, ?_⟩, h⟩ <;> push_cast <;> linarith [Int.floor_le x, Int.lt_floor_add_one x]

end TurnSection

end QOU.HyperbolicVolume.Neumann
