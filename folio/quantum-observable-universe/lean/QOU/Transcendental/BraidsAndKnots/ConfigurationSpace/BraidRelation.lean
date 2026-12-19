import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.BraidTurn
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic

/-!
# The braid relation holds for the half-twists in `π₁(Conf_n(ℂ)/S_n)`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`halfTwist_braid`: `σᵢ₊₁ ⬝ (σᵢ ⬝ σᵢ₊₁) ≃ σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` rel end points, the braid relation of
the Artin presentation. With `halfTwist_far_comm`, the half-twists satisfy every relation of
`B_n`, so `σᵢ ↦ [halfTwist]` defines a homomorphism `B_n → π₁(UConf n ℂ)`.

Why. In the fundamental groupoid, `σᵢ σᵢ₊₁ σᵢ = Δ` (`halfTwist_braid_turn`) and
`Δ σᵢ₊₁ = σᵢ Δ` (`blockTurn_conj`). Hence `σᵢ (σᵢ₊₁ σᵢ σᵢ₊₁) = Δ σᵢ₊₁ = σᵢ Δ = σᵢ (σᵢ σᵢ₊₁ σᵢ)`,
and `σᵢ` cancels because every morphism of a groupoid is invertible.

Archimedean step: T3 halfTwist_braid (groupoid algebra on the two homotopies above).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open CategoryTheory

/-- `⟦P₀ ⬝ P₁⟧ = ⟦P₀⟧ ⬝ ⟦P₁⟧` (the Lean v4.35 port: Mathlib's `comp_lift'` is now
`Path.Homotopic.Quotient.mk_trans`, stated with `Quotient.mk` rather than `⟦⟧`). -/
theorem comp_lift' {X : Type*} [TopologicalSpace X] {x₀ x₁ x₂ : X} (P₀ : Path x₀ x₁)
    (P₁ : Path x₁ x₂) :
    (⟦P₀.trans P₁⟧ : Path.Homotopic.Quotient x₀ x₂) = Path.Homotopic.Quotient.trans ⟦P₀⟧ ⟦P₁⟧ :=
  rfl

variable {n : ℕ} (i i' i'' : Fin n)

/-- **The braid relation.** `σᵢ₊₁ σᵢ σᵢ₊₁ ≃ σᵢ σᵢ₊₁ σᵢ` rel end points. -/
theorem halfTwist_braid (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) :
    ((halfTwist i' i'' hi').trans ((halfTwist i i' hi).trans (halfTwist i' i'' hi'))).Homotopic
      ((halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi))) := by
  let x : FundamentalGroupoid (UConf n ℂ) := ⟨UConf.mk (stdConf n)⟩
  let f : x ⟶ x := ⟦halfTwist i i' hi⟧
  let g : x ⟶ x := ⟦halfTwist i' i'' hi'⟧
  let d : x ⟶ x := ⟦blockTurn i i' i'' hi hi'⟧
  have hB : f ≫ (g ≫ f) = d := by
    have : (⟦(halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi))⟧ :
        Path.Homotopic.Quotient _ _) = ⟦blockTurn i i' i'' hi hi'⟧ :=
      Quotient.sound (halfTwist_braid_turn i i' i'' hi hi')
    rwa [comp_lift', comp_lift'] at this
  have hC : d ≫ g = f ≫ d := by
    have : (⟦(blockTurn i i' i'' hi hi').trans (halfTwist i' i'' hi')⟧ :
        Path.Homotopic.Quotient _ _) = ⟦(halfTwist i i' hi).trans (blockTurn i i' i'' hi hi')⟧ :=
      Quotient.sound (blockTurn_conj i i' i'' hi hi')
    rwa [comp_lift', comp_lift'] at this
  have key : g ≫ (f ≫ g) = f ≫ (g ≫ f) := by
    rw [← cancel_epi f]
    calc f ≫ g ≫ f ≫ g = (f ≫ g ≫ f) ≫ g := by simp only [Category.assoc]
      _ = d ≫ g := by rw [hB]
      _ = f ≫ d := hC
      _ = f ≫ f ≫ g ≫ f := by rw [hB]
  suffices h : (⟦(halfTwist i' i'' hi').trans ((halfTwist i i' hi).trans (halfTwist i' i'' hi'))⟧ :
      Path.Homotopic.Quotient _ _) =
      ⟦(halfTwist i i' hi).trans ((halfTwist i' i'' hi').trans (halfTwist i i' hi))⟧ from
    Quotient.exact h
  rw [comp_lift', comp_lift', comp_lift',
    comp_lift']
  exact key

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
