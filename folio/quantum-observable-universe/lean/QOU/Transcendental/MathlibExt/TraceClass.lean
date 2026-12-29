import QOU.Transcendental.MathlibExt.TraceClass.TraceClassProd

/-!
# Cohomology classes of traces

Let `A` be a finite-dimensional C*-algebra and let `τ : A → ℝ` be a linear map with `τ(a b) = τ(b a)`.
The alternating form `τ(∑ sgn(σ) v_{σ 0} ⋯ v_{σ (p-1)})` on the self-adjoint elements is unitarily
invariant. For a discrete group `Γ` in the units of `A` it gives a class in `H^p(Γ; ℝ)`, that is, a linear
form on `H_p(Γ; ℚ)`.

* `HermitianSquares.traceClass`: this linear form.
* `HermitianSquares.traceClass_comp`: it is natural for homomorphisms of algebras.
* `HermitianSquares.traceClass_prod`: it is additive for block sums.
* `HermitianSquares.traceClass_stable`: it does not change when a commutative block with trivial group is
  added.

Archimedean step: T3 `HermitianSquares.traceClass_stable`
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
/-- **The linear forms are stable**: a block sum with the unit of a commutative algebra. -/
theorem traceClass_stable (hcomm : ∀ a b : B, a * b = b * a) {α : Γ₁ →* Γ}
    (h : ∀ γ, (f (α γ) : C) = θ (g γ, 1)) {p : ℕ} (hp : 2 ≤ p)
    (x : groupHomology (Rep.trivial ℚ Γ₁ ℚ) p) :
    traceClass f hf hC p σ (KTheory.homologyMap ℚ α p x) = traceClass g hg hA p τ x := by
  let j : Γ₁ →* (A × B)ˣ := MulEquiv.prodUnits.symm.toMonoidHom.comp (g.prod 1)
  have hj (R : ℝ) : {γ : Γ₁ | ‖(j γ : A × B)‖ ≤ R}.Finite :=
    (hg R).subset fun γ hγ => (norm_fst_le _).trans hγ
  have hAB := starConvex_squares_prod hA hB
  have h₀ : traceInvariants p (traces.comp (StarAlgHom.snd ℝ A B) τ') = 0 := by
    obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le' hp
    refine Subtype.ext (ContinuousAlternatingMap.ext fun v => ?_)
    refine (congrArg τ'.1 ((map_standardForm ℝ (StarAlgHom.snd ℝ A B : A × B →ₐ[ℝ] B) _).trans
      (standardForm_eq_zero_of_commute p _ fun i j => hcomm _ _))).trans (map_zero _)
  have h₁ : traceClass j hj hAB p (traces.comp (StarAlgHom.snd ℝ A B) τ') = 0 := by
    refine (congrArg (fun β => KTheory.classForm ℚ ℝ ℝ Γ₁ p (trivialMap j hj hAB p β)) h₀).trans ?_
    rw [map_zero, map_zero]
  have h₂ := traceClass_comp g hg j hj hA hAB (StarAlgHom.fst ℝ A B) (α := MonoidHom.id _)
    (fun γ => Units.ext rfl) p τ x
  rw [← traceClass_comp f hf j hj hC hAB θ (fun γ => Units.ext (h γ)), traces_comp_prod θ hσ,
    map_add, h₁, add_zero, h₂]
  exact congrArg _ (congrArg (fun φ => φ.hom x)
    (groupHomology.map_id (A := Rep.trivial ℚ Γ₁ ℚ) (n := p)))

end Prod

end MathlibExt.HermitianSquares
