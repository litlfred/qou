import MathlibExt.ComplexHoms
import MathlibExt.DepthTwoPrimitive
import MathlibExt.MilnorSymbolQuotient

/-!
# Weight-two polylogarithms and the indecomposable `K₃`

Let `K` be a commutative ring with `K₂(K) ⊗ ℚ = 0` and `K₃(K) ⊗ ℚ` of finite dimension, for example a number field.

* `KTheory.finrank_rationalKInd_three`: `K₃^ind(K) ⊗ ℚ` has the dimension of `K₃(K) ⊗ ℚ`;
* `KTheory.manyUnits_fraction`: a number field has many units;
* `KTheory.depth_two_identification`: for a nontrivial `ℚ`-algebra with many units, all dilogarithms together span a space of infinite dimension
  modulo products in every model of the weight-two polylogarithms with their coproduct, so this space is not `K₃^ind(K) ⊗ ℚ`. In every model with only
  the five-term relations the combinations with zero cobracket are `K₃^ind(K) ⊗ ℚ`. Such a model exists.
-/

set_option autoImplicit false

namespace KTheory

open Module TensorProduct MathlibExt MathlibExt.BlochSuslinAndGoncharovB3 SuslinTheorem MilnorSymbol

/-- Milnor symbols of three units vanish rationally when `K₂` does, so the indecomposable `K₃` is all of `K₃`. -/
theorem finrank_rationalKInd_three (K : Type) [CommRing K] [Subsingleton (RationalK K 2)] [Module.Finite ℚ (RationalK K 3)] :
    Module.Finite ℚ (RationalKInd K 3) ∧ finrank ℚ (RationalKInd K 3) = finrank ℚ (RationalK K 3) := by
  have h1 : Submodule.span ℚ (Set.range (symbol (R := K) ℚ 2)) = ⊥ := Submodule.span_eq_bot.2 (by
    rintro _ ⟨a, rfl⟩
    rw [symbol, Subsingleton.elim (symbol ℚ 1 (Fin.init a)) 0, map_zero, LinearMap.zero_apply])
  let e : RationalK K 3 ≃ₗ[ℚ] RationalKInd K 3 := (Submodule.quotEquivOfEqBot _ h1).symm.trans (rationalKIndEquiv K 2)
  exact ⟨Module.Finite.equiv e, e.finrank_eq.symm⟩

/-- A number field has many units. -/
theorem manyUnits_fraction (R K : Type) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K] [IsFractionRing R K] : ManyUnits K := by
  letI := ComplexHoms.field R K
  haveI := ComplexHoms.numberField R K
  have h : ∀ m : MaximalSpectrum K, m.asIdeal = ⊥ := fun m => (Ideal.eq_bot_or_top m.asIdeal).resolve_right m.isMaximal.ne_top
  haveI : Subsingleton (MaximalSpectrum K) := ⟨fun m n => MaximalSpectrum.ext ((h m).trans (h n).symm)⟩
  haveI : ∀ m : MaximalSpectrum K, Infinite (K ⧸ m.asIdeal) := fun m => by
    refine Infinite.of_injective (Ideal.Quotient.mk m.asIdeal) ((injective_iff_map_eq_zero _).2 fun x hx => ?_)
    rw [Ideal.Quotient.eq_zero_iff_mem, h m] at hx
    exact hx
  infer_instance

/-- **The depth-two identification.** Let `K` be a nontrivial `ℚ`-algebra with many units, with `K₂(K) ⊗ ℚ = 0` and `K₃(K) ⊗ ℚ` of finite dimension.

1. In every model of the weight-two polylogarithms with their coproduct, the space spanned by all dilogarithms modulo products has infinite dimension,
   so it is not isomorphic to `K₃^ind(K) ⊗ ℚ`.
2. In every model with only the five-term relations, the Bloch map identifies `K₃^ind(K) ⊗ ℚ` with the combinations of dilogarithms modulo products
   that have zero cobracket, a space of the dimension of `K₃(K) ⊗ ℚ`.
3. There is a model with only the five-term relations. -/
theorem depth_two_identification (K : Type) [CommRing K] [Algebra ℚ K] [Nontrivial K] [ManyUnits K] [DecidableEq K] [Subsingleton (RationalK K 2)]
    [Module.Finite ℚ (RationalK K 3)] :
    (∀ (A : Type) [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel K A),
      ¬ Module.Finite ℚ (Submodule.span ℚ (Set.range M.liClass)) ∧
      IsEmpty (Submodule.span ℚ (Set.range M.liClass) ≃ₗ[ℚ] RationalKInd K 3)) ∧
    (∀ (A : Type) [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel K A) (φ : ℚ ⊗[ℤ] PreBlochGroup₂ K →ₗ[ℚ] A ⧸ M.products), M.OnlyFiveTerm φ →
      (∃ e : RationalKInd K 3 ≃ₗ[ℚ] M.primitive, ∀ x, (e x : A ⧸ M.products) = φ (indBloch K x)) ∧
      finrank ℚ M.primitive = finrank ℚ (RationalK K 3)) ∧
    ∃ (A : Type) (_ : AddCommGroup A) (_ : Module ℚ A) (M : DepthTwoModel K A) (φ : ℚ ⊗[ℤ] PreBlochGroup₂ K →ₗ[ℚ] A ⧸ M.products),
      M.OnlyFiveTerm φ := by
  obtain ⟨h1, h2⟩ := finrank_rationalKInd_three K
  refine ⟨fun A _ _ M => ⟨M.not_finite_span_li, ⟨fun e => M.not_finite_span_li (Module.Finite.equiv e.symm)⟩⟩, fun A _ _ M φ h => ?_, ?_⟩
  · obtain ⟨e, he⟩ := h.exists_primitive_equiv
    exact ⟨⟨e, he⟩, e.finrank_eq.symm.trans h2⟩
  · obtain ⟨M, φ, h⟩ := DepthTwoModel.exists_onlyFiveTerm K
    exact ⟨_, _, _, M, φ, h⟩

end KTheory
