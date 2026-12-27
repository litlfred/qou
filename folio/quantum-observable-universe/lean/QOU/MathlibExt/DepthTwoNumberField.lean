import MathlibExt.DepthTwoPrimitive
import MathlibExt.MilnorSymbolQuotient
import QOU.MathlibExt.BorelRankTheorem

/-!
# Weight-two polylogarithms over a number field and the indecomposable `K₃`

For a number field `K` with `r₂` pairs of complex embeddings:

* `KTheory.finrank_rationalKInd_three`: `K₃^ind(K) ⊗ ℚ` has dimension `r₂`;
* `KTheory.depth_two_identification`: in every model of the weight-two polylogarithms with their coproduct, all dilogarithms together span a space of
  infinite dimension modulo products, so this space is not `K₃^ind(K) ⊗ ℚ`. In every model with only the five-term relations the combinations with
  zero cobracket are `K₃^ind(K) ⊗ ℚ`, of dimension `r₂`. Such a model exists.
-/

set_option autoImplicit false

namespace KTheory

open Module TensorProduct MathlibExt MathlibExt.BlochSuslinAndGoncharovB3 SuslinTheorem MilnorSymbol

/-- Milnor symbols of three units vanish rationally when `K₂` does, so the indecomposable `K₃` is all of `K₃`. -/
theorem finrank_rationalKInd_three {K : Type} [CommRing K] (h : BorelRankTheorem K) :
    Module.Finite ℚ (RationalKInd K 3) ∧ finrank ℚ (RationalKInd K 3) = ComplexHoms.pairCount K := by
  haveI : Subsingleton (RationalK K 2) := h.1 1 le_rfl
  have h1 : Submodule.span ℚ (Set.range (symbol (R := K) ℚ 2)) = ⊥ := Submodule.span_eq_bot.2 (by
    rintro _ ⟨a, rfl⟩
    rw [symbol, Subsingleton.elim (symbol ℚ 1 (Fin.init a)) 0, map_zero, LinearMap.zero_apply])
  let e : RationalK K 3 ≃ₗ[ℚ] RationalKInd K 3 := (Submodule.quotEquivOfEqBot _ h1).symm.trans (rationalKIndEquiv K 2)
  obtain ⟨h2, h3⟩ := h.2 2 le_rfl
  haveI : Module.Finite ℚ (RationalK K 3) := h2
  exact ⟨Module.Finite.equiv e, e.finrank_eq.symm.trans h3⟩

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

/-- **The depth-two identification.** Let `K` be the field of fractions of a domain `R` of characteristic zero that is finite over `ℤ`: a number field.

1. In every model of the weight-two polylogarithms with their coproduct, the space spanned by all dilogarithms modulo products has infinite dimension.
2. So it is not isomorphic to `K₃^ind(K) ⊗ ℚ`, which has dimension `r₂`.
3. In every model with only the five-term relations, the Bloch map identifies `K₃^ind(K) ⊗ ℚ` with the combinations of dilogarithms modulo products
   that have zero cobracket.
4. There is a model with only the five-term relations. -/
theorem depth_two_identification (R K : Type) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K] [IsFractionRing R K] [DecidableEq K] :
    haveI := manyUnits_fraction R K
    (∀ (A : Type) [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel K A),
      ¬ Module.Finite ℚ (Submodule.span ℚ (Set.range M.liClass)) ∧
      IsEmpty (Submodule.span ℚ (Set.range M.liClass) ≃ₗ[ℚ] RationalKInd K 3)) ∧
    finrank ℚ (RationalKInd K 3) = ComplexHoms.pairCount K ∧
    (∀ (A : Type) [AddCommGroup A] [Module ℚ A] (M : DepthTwoModel K A) (φ : ℚ ⊗[ℤ] PreBlochGroup₂ K →ₗ[ℚ] A ⧸ M.products), M.OnlyFiveTerm φ →
      (∃ e : RationalKInd K 3 ≃ₗ[ℚ] M.primitive, ∀ x, (e x : A ⧸ M.products) = φ (indBloch K x)) ∧
      finrank ℚ M.primitive = ComplexHoms.pairCount K) ∧
    ∃ (A : Type) (_ : AddCommGroup A) (_ : Module ℚ A) (M : DepthTwoModel K A) (φ : ℚ ⊗[ℤ] PreBlochGroup₂ K →ₗ[ℚ] A ⧸ M.products),
      M.OnlyFiveTerm φ := by
  haveI := manyUnits_fraction R K
  letI := ComplexHoms.field R K
  haveI := ComplexHoms.numberField R K
  obtain ⟨h1, h2⟩ := finrank_rationalKInd_three (borelRankTheorem_fraction R K)
  refine ⟨fun A _ _ M => ⟨M.not_finite_span_li, ⟨fun e => M.not_finite_span_li (Module.Finite.equiv e.symm)⟩⟩, h2, fun A _ _ M φ h => ?_, ?_⟩
  · obtain ⟨e, he⟩ := h.exists_primitive_equiv
    exact ⟨⟨e, he⟩, e.finrank_eq.symm.trans h2⟩
  · obtain ⟨M, φ, h⟩ := DepthTwoModel.exists_onlyFiveTerm K
    exact ⟨_, _, _, M, φ, h⟩

end KTheory
