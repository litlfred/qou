import MathlibExt.FiveTwoCubicRational
import MathlibExt.SquarefreeDiscriminant
import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic

/-!
# The cubic field of discriminant `−23` has one real and one complex place

`f = X³ − 2X² + 3X − 1` is strictly increasing on `ℝ`: for real `x, y`,
`x² + xy + y² − 2(x + y) + 3 > 0`. So `ℚ[X]/(f)` has at most one real embedding, and since the
degree `3` is odd it has exactly one.

Archimedean step: T1 fiveTwo_signature
-/

set_option autoImplicit false

open Polynomial NumberField MathlibExt FiveTwoCubicRational

namespace QOU.FiveTwoCubicField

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
    refine (@Fintype.card_le_one_iff _ (_)).mpr fun φ ψ => Subtype.ext ?_
    have hroot : ∀ χ : {χ : SquarefreeDiscriminant.Fld f →+* ℂ // ComplexEmbedding.IsReal χ},
        ∃ x : ℝ, (x : ℂ) = χ.1 (AdjoinRoot.root _) ∧ x ^ 3 - 2 * x ^ 2 + 3 * x - 1 = 0 := by
      intro χ
      obtain ⟨x, hx⟩ := Complex.conj_eq_iff_real.mp
        (show (starRingEnd ℂ) (χ.1 (AdjoinRoot.root _)) = _ from RingHom.congr_fun χ.2 _)
      refine ⟨x, hx.symm, ?_⟩
      have h0 := AdjoinRoot.eval₂_root (f.map (Int.castRingHom ℚ))
      have h1 := (congrArg (eval₂ (AdjoinRoot.of (f.map (Int.castRingHom ℚ)))
        (AdjoinRoot.root _)) hf).symm.trans h0
      simp only [fiveTwoCubic, eval₂_sub, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_one,
        eval₂_ofNat] at h1
      have h2 := congrArg χ.1 h1
      simp only [map_sub, map_add, map_mul, map_pow, map_ofNat, map_one, map_zero, hx] at h2
      exact_mod_cast h2
    obtain ⟨x, hx, hx0⟩ := hroot φ
    obtain ⟨y, hy, hy0⟩ := hroot ψ
    have hxy : x = y := by
      have h : (x - y) * (x ^ 2 + x * y + y ^ 2 - 2 * (x + y) + 3) = 0 := by
        linear_combination hx0 - hy0
      refine sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (ne_of_gt ?_))
      nlinarith [sq_nonneg (x + y - 4 / 3), sq_nonneg (x - y)]
    have hgen : φ.1 (AdjoinRoot.root _) = ψ.1 (AdjoinRoot.root _) := by rw [← hx, ← hy, hxy]
    have h := AdjoinRoot.algHom_ext (g₁ := φ.1.toRatAlgHom) (g₂ := ψ.1.toRatAlgHom) hgen
    exact RingHom.ext fun z => DFunLike.congr_fun h z
  omega

end QOU.FiveTwoCubicField
