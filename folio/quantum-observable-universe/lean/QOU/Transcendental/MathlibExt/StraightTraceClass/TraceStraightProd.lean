import QOU.Transcendental.MathlibExt.StraightTraceClass.TraceStraightEqZeroOfCommute

/-!
# The straight classes of the standard trace forms, step 7 of 9: `traceStraight_prod`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.traceStraight_prod`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

section Traces

variable {C : Type} [NormedRing C] [NormedAlgebra ℝ C] [StarRing C] [StarModule ℝ C]
  [CStarRing C] [FiniteDimensional ℝ C] [CompleteSpace C]

/-- **The linear forms are additive for block sums.** -/
theorem traceStraight_prod {Γ₁ Γ₂ : Type} [Group Γ₁] [Group Γ₂] (hC : Convex ℝ (squares C)) (hA : Convex ℝ (squares A))
    (hA' : Convex ℝ (squares A')) (f : Γ →* Cˣ) (g : Γ₁ →* Aˣ) (g' : Γ₂ →* A'ˣ) (θ : A × A' →⋆ₐ[ℝ] C) {σ : traces C}
    {τ : traces A} {τ' : traces A'} (hσ : ∀ a b, σ.1 (θ (a, b)) = τ.1 a + τ'.1 b) {α : Γ₁ × Γ₂ →* Γ}
    (h : ∀ γ, (f (α γ) : C) = θ (g γ.1, g' γ.2)) (p : ℕ) (z) :
    traceStraight hC f p σ (KTheory.homologyMap ℚ α p z) =
      traceStraight hA g p τ (KTheory.homologyMap ℚ (MonoidHom.fst Γ₁ Γ₂) p z) +
        traceStraight hA' g' p τ' (KTheory.homologyMap ℚ (MonoidHom.snd Γ₁ Γ₂) p z) := by
  let j : Γ₁ × Γ₂ →* (A × A')ˣ := MulEquiv.prodUnits.symm.toMonoidHom.comp (g.prodMap g')
  have hAB : Convex ℝ (squares (A × A')) := convex_squares_of_starConvex
    (starConvex_squares_prod (hA.starConvex one_mem_squares) (hA'.starConvex one_mem_squares))
  rw [traceStraight_comp hC hAB θ f j (fun γ => Units.ext (h γ)), traces_comp_prod θ hσ,
    traceStraight_comp hA hAB (StarAlgHom.fst ℝ A A') g j (fun γ => Units.ext rfl),
    traceStraight_comp hA' hAB (StarAlgHom.snd ℝ A A') g' j (fun γ => Units.ext rfl),
    traceStraight, map_add, straightClass_add]

end Traces

end MathlibExt.HermitianSquares
