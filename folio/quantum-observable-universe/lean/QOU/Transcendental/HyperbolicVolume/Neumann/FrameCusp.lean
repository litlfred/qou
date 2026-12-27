import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# Two frame fields differ by a constant in each cusp

Archimedean step: T1 FrameField.exists_cusp_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Both frame fields are linear in the cusp.** -/
theorem FrameField.exists_cusp_const {Γ : Subgroup SL2C} (S S' : FrameField Γ) (g : SL2C)
    (hg : ∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) : ∃ (T : ℝ) (e : SL2C),
      ∀ x y t : ℝ, 0 < t → T < t → SameFrame ((S'.s (g • ![x, y, t]))⁻¹ * S.s (g • ![x, y, t])) e := by
  obtain ⟨b, hb, γ, hγ, e⟩ := hg
  obtain ⟨T, u, hT⟩ := S.cusp g ⟨b, hb, γ, hγ, .inl e⟩
  obtain ⟨T', u', hT'⟩ := S'.cusp g ⟨b, hb, γ, hγ, .inl e⟩
  refine ⟨max T T', (rotation u')⁻¹ * rotation u, fun x y t ht hlt => ?_⟩
  have a := (hT x y t ht ((le_max_left _ _).trans_lt hlt)).2
  have a' := (hT' x y t ht ((le_max_right _ _).trans_lt hlt)).2
  have hn : ∀ g : SL2C, (-g)⁻¹ = -g⁻¹ := fun g => inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])
  have key : (g * linearFrame x y t ht * rotation u')⁻¹ * (g * linearFrame x y t ht * rotation u) = (rotation u')⁻¹ * rotation u := by group
  rcases a with e | e <;> rcases a' with e' | e' <;> rw [e, e']
  · exact .inl key
  · exact .inr (by rw [hn, neg_mul, key])
  · exact .inr (by rw [mul_neg, key])
  · exact .inl (by rw [hn, neg_mul_neg, key])

end QOU.HyperbolicVolume.Neumann
