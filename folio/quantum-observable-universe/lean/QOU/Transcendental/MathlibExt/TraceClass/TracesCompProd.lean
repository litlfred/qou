import QOU.Transcendental.MathlibExt.TraceClass.StarConvexSquaresProd

/-!
# Cohomology classes of traces, step 8 of 10: `traces_comp_prod`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.traces_comp_prod`
-/

namespace MathlibExt.HermitianSquares

open StandardForm SmoothForms

attribute [local instance] Module.injective_of_isSemisimpleRing

section Prod

variable {A B C : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [NormedRing B] [NormedAlgebra ℝ B] [StarRing B] [StarModule ℝ B]
  [CStarRing B] [FiniteDimensional ℝ B] [CompleteSpace B]
  [NormedRing C] [NormedAlgebra ℝ C] [StarRing C] [StarModule ℝ C]
  [CStarRing C] [FiniteDimensional ℝ C] [CompleteSpace C]

variable {Γ Γ₁ Γ₂ : Type} [Group Γ] [Group Γ₁] [Group Γ₂]
  (f : Γ →* Cˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : C)‖ ≤ R}.Finite)
  (g : Γ₁ →* Aˣ) (hg : ∀ R : ℝ, {γ : Γ₁ | ‖(g γ : A)‖ ≤ R}.Finite)
  (g' : Γ₂ →* Bˣ) (hg' : ∀ R : ℝ, {γ : Γ₂ | ‖(g' γ : B)‖ ≤ R}.Finite)
  (hC : StarConvex ℝ 1 (squares C)) (hA : StarConvex ℝ 1 (squares A))
  (hB : StarConvex ℝ 1 (squares B)) (θ : A × B →⋆ₐ[ℝ] C) {σ : traces C} {τ : traces A} {τ' : traces B}
  (hσ : ∀ a b, σ.1 (θ (a, b)) = τ.1 a + τ'.1 b)

omit [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarModule ℝ B] [CStarRing B] [FiniteDimensional ℝ B] [CompleteSpace B]
  [StarModule ℝ C] [CStarRing C] [FiniteDimensional ℝ C] [CompleteSpace C] in
include hσ in
theorem traces_comp_prod : traces.comp θ σ = traces.comp (StarAlgHom.fst ℝ A B) τ +
    traces.comp (StarAlgHom.snd ℝ A B) τ' :=
  Subtype.ext (LinearMap.ext fun x => hσ x.1 x.2)

end Prod

end MathlibExt.HermitianSquares
