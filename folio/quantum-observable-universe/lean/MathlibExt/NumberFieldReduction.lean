import MathlibExt.MixedStar
import MathlibExt.DirichletApprox
import MathlibExt.PiExtendScalars
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings

/-!
# Reduction theory over a number field: places, heights and finiteness

Let `K` be a number field and `E = K ⊗ ℝ` its mixed space, a product of copies of `ℝ` and `ℂ`
over the infinite places. Vectors of `E^N` carry the `E`-valued form `⟪x, y⟫` of `StarDot`, and
the Gram–Schmidt process runs over `E` at all places at once. This file collects the facts about
places that reduction theory over `K` uses:

* `normAtPlace_dot_self`: at a place `w`, `|⟪y, y⟫|_w = ∑ |y_i|_w ^ 2`;
* `normAtPlace_star_mul`, `norm_star_mul`: `|ā a|_w = |a|_w ^ 2` and `N(ā a) = N(a) ^ 2`;
* `finite_vec_le`: only finitely many vectors of `𝓞^N` have all coordinates bounded at every
  place.
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace StarDot Finset

variable {K : Type*} [Field K] [NumberField K]

omit [NumberField K] in
theorem normAtPlace_star (w : InfinitePlace K) (a : mixedSpace K) :
    normAtPlace w (star a) = normAtPlace w a := by
  rcases isReal_or_isComplex w with hw | hw
  · rw [normAtPlace_apply_of_isReal hw, normAtPlace_apply_of_isReal hw]
    rfl
  · rw [normAtPlace_apply_of_isComplex hw, normAtPlace_apply_of_isComplex hw]
    exact Complex.norm_conj _

omit [NumberField K] in
theorem normAtPlace_star_mul (w : InfinitePlace K) (a : mixedSpace K) :
    normAtPlace w (star a * a) = normAtPlace w a ^ 2 := by
  rw [map_mul, normAtPlace_star, sq]

theorem norm_star_mul (a : mixedSpace K) :
    mixedEmbedding.norm (star a * a) = mixedEmbedding.norm a ^ 2 := by
  simp only [mixedEmbedding.norm_apply, normAtPlace_star_mul, ← Finset.prod_pow, ← pow_mul]
  exact Finset.prod_congr rfl fun w _ => by ring

omit [NumberField K] in
/-- At a place, the squared length of a vector is the sum of the squares of the absolute values
of its coordinates. -/
theorem normAtPlace_dot_self {n : Type*} [Fintype n] (w : InfinitePlace K)
    (y : n → mixedSpace K) : normAtPlace w (dot y y) = ∑ i, normAtPlace w (y i) ^ 2 := by
  rcases isReal_or_isComplex w with hw | hw
  · simp only [normAtPlace_apply_of_isReal hw, dot, Prod.fst_sum, Finset.sum_apply, Prod.fst_mul,
      Pi.mul_apply, Prod.fst_star, star_trivial, Real.norm_eq_abs, sq_abs]
    rw [abs_of_nonneg (Finset.sum_nonneg fun i _ => mul_self_nonneg _)]
    exact Finset.sum_congr rfl fun i _ => (sq _).symm
  · simp only [normAtPlace_apply_of_isComplex hw, dot, Prod.snd_sum, Finset.sum_apply,
      Prod.snd_mul, Pi.mul_apply, Prod.snd_star, Pi.star_apply, Complex.star_def,
      Complex.conj_mul']
    rw [show (∑ i, ((‖(y i).2 ⟨w, hw⟩‖ : ℂ)) ^ 2) = ((∑ i, ‖(y i).2 ⟨w, hw⟩‖ ^ 2 : ℝ) : ℂ) by
      push_cast; rfl, Complex.norm_real,
      Real.norm_of_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _)]

/-- Finitely many vectors of `𝓞^N` have every coordinate at most `r` at every place. -/
theorem finite_vec_le (N : ℕ) (r : ℝ) :
    {x : Fin N → 𝓞 K | ∀ i w, normAtPlace w (mixedEmbedding K (x i : K)) ≤ r}.Finite := by
  have h1 : {a : 𝓞 K | ∀ w : InfinitePlace K,
      normAtPlace w (mixedEmbedding K (a : K)) ≤ r}.Finite := by
    refine ((Embeddings.finite_of_norm_le K ℂ r).preimage
      (RingOfIntegers.coe_injective.injOn)).subset fun a ha => ⟨a.2, fun φ => ?_⟩
    have := ha (InfinitePlace.mk φ)
    rwa [normAtPlace_apply, InfinitePlace.apply] at this
  refine (Set.Finite.pi (t := fun _ : Fin N => _) fun _ => h1).subset fun x hx => ?_
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_setOf_eq]
  exact fun i w => hx i w

section Frame

variable {N : ℕ} (g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K))

/-- An integral vector as a vector of `K^N`. -/
def kvec (x : Fin N → 𝓞 K) : Fin N → K := fun i => (x i : K)

/-- An integral vector as a vector of `E^N`, with `E = K ⊗ ℝ`. -/
noncomputable def ivec (x : Fin N → 𝓞 K) : Fin N → mixedSpace K := fun i => mixedEmbedding K (x i : K)

/-- The frame vectors `g x_j` of a sequence of integral vectors. -/
noncomputable def frame (xs : ℕ → Fin N → 𝓞 K) : ℕ → Fin N → mixedSpace K := fun j => g (ivec (xs j))

/-- For `K`-independent integral vectors, the Gram–Schmidt lengths of the frame are units of
`E`: the vectors stay independent over `E` (base change), and over `E` a vector with a
non-unit length would give an `E`-relation. -/
theorem isUnit_dot_gs_frame {xs : ℕ → Fin N → 𝓞 K} {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) {j : ℕ} (hj : j < k) :
    IsUnit (dot (gs (frame g xs) j) (gs (frame g xs) j)) := by
  letI : Algebra K (mixedSpace K) := (mixedEmbedding K).toAlgebra
  have hE : LinearIndependent (mixedSpace K) fun i : Fin k => ivec (xs i) :=
    LinearMap.linearIndependent_algebraMap (mixedSpace K) hli
  have hg : LinearIndependent (mixedSpace K) fun i : Fin k => frame g xs i :=
    hE.map' g.toLinearMap g.ker
  refine isUnit_dot_gs _ (fun y => dot_self_eq_zero) (fun e => exists_mul_eq_zero)
    fun a ha => hg.eq_zero_of_smul_mem_span ⟨j, hj⟩ a (Submodule.span_mono ?_ ha)
  rintro _ ⟨i, hi, rfl⟩
  refine ⟨⟨i, (Set.mem_Iio.mp hi).trans hj⟩, ⟨Set.mem_univ _, fun h => ?_⟩, rfl⟩
  have := congrArg Fin.val (Set.mem_singleton_iff.mp h)
  exact absurd this (ne_of_lt (Set.mem_Iio.mp hi))

end Frame

end NumberField.mixedEmbedding
