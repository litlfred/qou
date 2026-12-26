import QOU.Transcendental.MathlibExt.BasicMapNaturality.TrivialMapBasicBijective

/-!
# Restriction maps and the classes of basic forms

Let `f : Γ → Aˣ`, `f' : Γ' → Aˣ` and `α : Γ' → Γ` be homomorphisms such that `f'` and `f ∘ α` are
conjugate in `Aˣ`.  The map in cohomology for `α` takes the class of an alternating form fixed by
the unitary group in the cohomology of `Γ` to its class in the cohomology of `Γ'`.  When the
comparison theorem holds for both groups, the map in cohomology is therefore bijective.

* `HermitianSquares.trivialMap`: the classes in cohomology with trivial coefficients.
* `HermitianSquares.map_trivialMap`: they are natural in the group.
* `HermitianSquares.map_bijective`: the consequence of the comparison theorem.

Archimedean step: T3 `HermitianSquares.map_bijective`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

variable {Γ Γ' A : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A]
  [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* Aˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A)‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) {α : Γ' →* Γ} {g : Aˣ}

include hf hf' hA in
/-- **The map in cohomology is bijective if the comparison theorem holds for both groups.** -/
theorem map_bijective {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [CompleteSpace F] {q : ℕ} (h : ∀ γ, g * f (α γ) = f' γ * g) (h₁ : FormsComparison F f q)
    (h₂ : FormsComparison F f' q) :
    Function.Bijective (groupCohomology.restrict ℝ α F (q + 1)) := by
  have h₃ := trivialMap_basic_bijective f hf hA h₁
  have h₄ := trivialMap_basic_bijective f' hf' hA h₂
  refine (Function.Bijective.of_comp_iff _ h₃).1 ?_
  convert h₄ using 1
  exact funext fun β => map_trivialMap f hf f' hf' hA h (q + 1) β.1

end MathlibExt.HermitianSquares
