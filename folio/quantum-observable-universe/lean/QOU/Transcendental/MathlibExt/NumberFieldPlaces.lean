import QOU.Transcendental.MathlibExt.NumberFieldPlaces.NormComponent

/-!
# The archimedean places of a number field and their completions

The archimedean places of a number field `K`, as the disjoint sum of the real and of the complex
ones, with the completion `ℝ` or `ℂ` at each of them.

* `GeneralLinear.Places`, `GeneralLinear.PlaceField`: the places and the completions.
* `GeneralLinear.placeEmbedding`: the embedding of `K` at a place.
* `GeneralLinear.integerGroup`: the group `GL_n(𝓞)` in `GL_n(K)`.
* `GeneralLinear.prod_norm_placeEmbedding`: the product formula for the norm.

Archimedean step: T1 `GeneralLinear.prod_norm_placeEmbedding`
-/

namespace MathlibExt.GeneralLinear

open Module NumberField NumberField.InfinitePlace

variable {K : Type} [Field K] [NumberField K]

/-- The product of the normalised absolute values at the archimedean places is the absolute norm. -/
theorem prod_norm_placeEmbedding (x : K) :
    ∏ w : Places K, ‖placeEmbedding K w x‖ ^ finrank ℝ (PlaceField w) =
      |(Algebra.norm ℚ x : ℝ)| := by
  let _ : Fintype {w : InfinitePlace K // w.IsReal} := Fintype.ofFinite _
  let _ : Fintype {w : InfinitePlace K // w.IsComplex} := Fintype.ofFinite _
  have h : (∏ w : {w : InfinitePlace K // w.IsReal}, w.1 x ^ w.1.mult) *
      ∏ w : {w : InfinitePlace K // w.IsComplex}, w.1 x ^ w.1.mult = |Algebra.norm ℚ x| := by
    convert (prod_eq_prod_mul_prod fun w : InfinitePlace K => w x ^ w.mult).symm.trans
      (prod_eq_abs_norm x)
  rw [← Rat.cast_abs, ← h]
  refine Eq.trans ?_ (Fintype.prod_sum_type fun w : Places K => (Sum.elim (·.1) (·.1) w :
    InfinitePlace K) x ^ (Sum.elim (·.1) (·.1) w : InfinitePlace K).mult)
  refine Finset.prod_bijective id Function.bijective_id (fun _ => by simp) fun w _ => ?_
  match w with
  | .inl w =>
    have h₁ : finrank ℝ (PlaceField (.inl w : Places K)) = 1 := Module.finrank_self ℝ
    rw [h₁]
    exact congrArg₂ _ (norm_embedding_of_isReal w.2 x) (mult_isReal w).symm
  | .inr w =>
    have h₁ : finrank ℝ (PlaceField (.inr w : Places K)) = 2 := Complex.finrank_real_complex
    rw [h₁]
    exact congrArg₂ _ (norm_embedding_eq w.1 x) (mult_isComplex w).symm

end MathlibExt.GeneralLinear
