import MathlibExt.FiveTwoCubicRational
import MathlibExt.SquarefreeDiscriminant
import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic

/-!
# The cubic field of discriminant `−23` has one real and one complex place

`f = X³ − 2X² + 3X − 1` has at most one root in every linearly ordered commutative ring, because
`x² + xy + y² − 2(x + y) + 3 > 0`. So `ℚ[X]/(f)` has at most one ring homomorphism to such a ring,
in particular at most one real embedding. Since the degree `3` is odd it has exactly one.
-/

set_option autoImplicit false

open Polynomial NumberField MathlibExt FiveTwoCubicRational

namespace MathlibExt.FiveTwoCubicField

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `x³ − 2x² + 3x − 1` has at most one root in a linearly ordered commutative ring. -/
theorem root_unique {x y : F} (hx : x ^ 3 - 2 * x ^ 2 + 3 * x - 1 = 0)
    (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) : x = y := by
  have h : (x - y) * (x ^ 2 + x * y + y ^ 2 - 2 * (x + y) + 3) = 0 := by
    linear_combination hx - hy
  refine sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (ne_of_gt ?_))
  nlinarith [sq_nonneg (3 * x + 3 * y - 4), sq_nonneg (x - y)]

/-- `ℚ[X]/(f)` has at most one ring homomorphism to a linearly ordered commutative ring. -/
theorem ringHom_unique (f : ℤ[X]) (hf : f.map (Int.castRingHom ℚ) = fiveTwoCubic)
    [Fact (Irreducible (f.map (Int.castRingHom ℚ)))]
    (φ ψ : SquarefreeDiscriminant.Fld f →+* F) : φ = ψ := by
  have hroot : ∀ χ : SquarefreeDiscriminant.Fld f →+* F, χ (AdjoinRoot.root _) ^ 3
      - 2 * χ (AdjoinRoot.root _) ^ 2 + 3 * χ (AdjoinRoot.root _) - 1 = 0 := by
    intro χ
    have h0 := AdjoinRoot.eval₂_root (f.map (Int.castRingHom ℚ))
    have h1 := (congrArg (eval₂ (AdjoinRoot.of (f.map (Int.castRingHom ℚ)))
      (AdjoinRoot.root _)) hf).symm.trans h0
    simp only [fiveTwoCubic, eval₂_sub, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_one,
      eval₂_ofNat] at h1
    have h2 := congrArg χ h1
    simpa only [map_sub, map_add, map_mul, map_pow, map_ofNat, map_one, map_zero] using h2
  refine Ideal.Quotient.ringHom_ext (Polynomial.ringHom_ext' (RingHom.ext_rat _ _) ?_)
  exact root_unique (hroot φ) (hroot ψ)

/-- For an irreducible `f = X³ − 2X² + 3X − 1` over `ℤ`, `ℚ[X]/(f)` has one real and one complex
place. -/
theorem fiveTwo_signature (f : ℤ[X]) (hf : f.map (Int.castRingHom ℚ) = fiveTwoCubic)
    [Fact (Irreducible (f.map (Int.castRingHom ℚ)))] :
    InfinitePlace.nrRealPlaces (SquarefreeDiscriminant.Fld f) = 1 ∧
      InfinitePlace.nrComplexPlaces (SquarefreeDiscriminant.Fld f) = 1 := by
  have h3 : Module.finrank ℚ (SquarefreeDiscriminant.Fld f) = 3 := by
    rw [(SquarefreeDiscriminant.pb f).finrank, AdjoinRoot.powerBasis_dim, hf,
      natDegree_fiveTwoCubic]
  have hr := InfinitePlace.card_add_two_mul_card_eq_rank (SquarefreeDiscriminant.Fld f)
  rw [h3] at hr
  have hle : InfinitePlace.nrRealPlaces (SquarefreeDiscriminant.Fld f) ≤ 1 := by
    rw [← InfinitePlace.card_real_embeddings]
    refine (@Fintype.card_le_one_iff _ (_)).mpr fun φ ψ => Subtype.ext (RingHom.ext fun z => ?_)
    rw [← ComplexEmbedding.IsReal.coe_embedding_apply φ.2 z,
      ← ComplexEmbedding.IsReal.coe_embedding_apply ψ.2 z,
      ringHom_unique f hf (ComplexEmbedding.IsReal.embedding φ.2)
        (ComplexEmbedding.IsReal.embedding ψ.2)]
  omega

end MathlibExt.FiveTwoCubicField
