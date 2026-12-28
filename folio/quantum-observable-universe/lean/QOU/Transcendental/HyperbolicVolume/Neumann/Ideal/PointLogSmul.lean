import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.NearLog
import QOU.Core.SlTwoEntries

/-!
# The logarithm at a point is natural for the group

Archimedean step: T1 pointLog_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Naturality.** If a frame is invariant up to sign on an invariant set `W` and the row `y` satisfies `y γ = x`, then the logarithms for `x` at `p₀` and for
`y` at `γ p₀` correspond to each other, and `y` is good at `γ p₀` if `x` is good at `p₀`. -/
theorem pointLog_smul {u : (Fin 3 → ℝ) → SL2C} {W : Set (Fin 3 → ℝ)} {γ : SL2C} (hW : ∀ p ∈ W, γ • p ∈ W ∧ SameFrame (u (γ • p)) (γ * u p))
    {x y : Fin 2 → ℂ} (hxy : ∀ j, y 0 * γ 0 j + y 1 * γ 1 j = x j) {p₀ : Fin 3 → ℝ} (h0 : p₀ ∈ W) :
    (GoodForm x (u p₀) → GoodForm y (u (γ • p₀))) ∧
      ∀ p ∈ pointNbhd u W x p₀, γ • p ∈ pointNbhd u W y (γ • p₀) ∧ pointLog u y (γ • p₀) (γ • p) = pointLog u x p₀ p := by
  have key : ∀ p ∈ W, ∀ j, y 0 * u (γ • p) 0 j + y 1 * u (γ • p) 1 j = x 0 * u p 0 j + x 1 * u p 1 j ∨
      y 0 * u (γ • p) 0 j + y 1 * u (γ • p) 1 j = -(x 0 * u p 0 j + x 1 * u p 1 j) := fun p hp j => by
    have e : y 0 * (γ * u p) 0 j + y 1 * (γ * u p) 1 j = x 0 * u p 0 j + x 1 * u p 1 j := by
      rw [mul_entry, mul_entry, ← hxy, ← hxy]; ring
    rcases (hW p hp).2 with h | h
    · left; rw [h, e]
    · right
      have hn : ∀ i, (-(γ * u p)) i j = -(γ * u p) i j := fun i => rfl
      rw [h, hn, hn, ← e]; ring
  have hsq : ∀ p ∈ W, formSq u y (γ • p) = formSq u x p := fun p hp => by
    unfold formSq columnForm
    rcases key p hp 1 with h | h
    · rw [h]
    · rw [h]; ring
  refine ⟨fun hg => ?_, fun p hp => ⟨⟨(hW p hp.1).1, ?_⟩, ?_⟩⟩
  · unfold GoodForm at hg ⊢
    have h1 : ∀ j, ‖y 0 * u (γ • p₀) 0 j + y 1 * u (γ • p₀) 1 j‖ = ‖x 0 * u p₀ 0 j + x 1 * u p₀ 1 j‖ := fun j => by
      rcases key p₀ h0 j with h | h
      · rw [h]
      · rw [h, norm_neg]
    rwa [h1, h1]
  · rw [hsq p hp.1, hsq p₀ h0]; exact hp.2
  · unfold pointLog
    rw [hsq p hp.1, hsq p₀ h0]

end QOU.HyperbolicVolume.Neumann
