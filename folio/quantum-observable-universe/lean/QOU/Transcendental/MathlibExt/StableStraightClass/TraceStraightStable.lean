import QOU.Transcendental.MathlibExt.StraightBlochWigner
import QOU.Transcendental.MathlibExt.StableTraceForm
import MathlibExt.SuslinTheorem
import QOU.Transcendental.MathlibExt.NumberOrderRegulator

/-!
# Straight classes on the stable general linear group, step 1 of 10: `traceStraight_stable`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.traceStraight_stable`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open StandardForm CategoryTheory

variable {Γ Γ' : Type} [Group Γ] [Group Γ']

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A'] [CStarRing A'] [FiniteDimensional ℝ A']
  [CompleteSpace A']

variable {C : Type} [NormedRing C] [NormedAlgebra ℝ C] [StarRing C] [StarModule ℝ C] [CStarRing C] [FiniteDimensional ℝ C] [CompleteSpace C]

/-- **A block with commuting values does not change the forms.** -/
theorem traceStraight_stable (hC : Convex ℝ (squares C)) (hA : Convex ℝ (squares A))
    (hA' : Convex ℝ (squares A')) (f : Γ →* Cˣ) (g : Γ' →* Aˣ) (θ : A × A' →⋆ₐ[ℝ] C) {σ : traces C}
    {τ : traces A} {τ' : traces A'} (hσ : ∀ a b, σ.1 (θ (a, b)) = τ.1 a + τ'.1 b) (hc : ∀ a b : A', a * b = b * a) {α : Γ' →* Γ}
    (h : ∀ γ, (f (α γ) : C) = θ (g γ, 1)) {p : ℕ} (hp : 2 ≤ p) (x) :
    traceStraight hC f p σ (KTheory.homologyMap ℚ α p x) = traceStraight hA g p τ x := by
  have k := traceStraight_prod hC hA hA' f g (1 : Γ' →* A'ˣ) θ hσ (α := α.comp (MonoidHom.fst Γ' Γ')) (fun γ => h γ.1) p
    (KTheory.homologyMap ℚ (MonoidHom.inl _ _) p x)
  rw [← KTheory.homologyMap_comp, ← KTheory.homologyMap_comp, traceStraight_eq_zero_of_commute hA' 1 hc hp, add_zero,
    MonoidHom.fst_comp_inl, KTheory.homologyMap_id', MonoidHom.comp_assoc, MonoidHom.fst_comp_inl, MonoidHom.comp_id] at k
  exact k

end MathlibExt.HermitianSquares
