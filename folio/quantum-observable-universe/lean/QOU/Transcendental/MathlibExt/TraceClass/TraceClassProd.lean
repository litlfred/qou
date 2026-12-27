import QOU.Transcendental.MathlibExt.TraceClass.TracesCompProd

/-!
# Cohomology classes of traces, step 9 of 10: `traceClass_prod`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.traceClass_prod`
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

include hσ hA hB in
/-- **The linear forms are additive for block sums.** -/
theorem traceClass_prod {α : Γ₁ × Γ₂ →* Γ}
    (h : ∀ γ, (f (α γ) : C) = θ (g γ.1, g' γ.2)) (p : ℕ)
    (x : groupHomology (Rep.trivial ℚ (Γ₁ × Γ₂) ℚ) p) :
    traceClass f hf hC p σ (KTheory.homologyMap ℚ α p x) =
      traceClass g hg hA p τ (KTheory.homologyMap ℚ (MonoidHom.fst Γ₁ Γ₂) p x) +
        traceClass g' hg' hB p τ' (KTheory.homologyMap ℚ (MonoidHom.snd Γ₁ Γ₂) p x) := by
  let j : Γ₁ × Γ₂ →* (A × B)ˣ := MulEquiv.prodUnits.symm.toMonoidHom.comp (g.prodMap g')
  have hj (R : ℝ) : {γ : Γ₁ × Γ₂ | ‖(j γ : A × B)‖ ≤ R}.Finite :=
    ((hg R).prod (hg' R)).subset fun γ hγ => ⟨(norm_fst_le _).trans hγ, (norm_snd_le _).trans hγ⟩
  have hAB := starConvex_squares_prod hA hB
  rw [← traceClass_comp f hf j hj hC hAB θ (fun γ => Units.ext (h γ)), traces_comp_prod θ hσ,
    ← traceClass_comp g hg j hj hA hAB (StarAlgHom.fst ℝ A B) (fun γ => Units.ext rfl),
    ← traceClass_comp g' hg' j hj hB hAB (StarAlgHom.snd ℝ A B) (fun γ => Units.ext rfl), map_add]
  rfl

end Prod

end MathlibExt.HermitianSquares
