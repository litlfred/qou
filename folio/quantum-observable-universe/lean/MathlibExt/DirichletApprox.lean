import MathlibExt.PlaceReduction
import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic

/-!
# The ring of integers as a lattice ring, and simultaneous approximation

Let `K` be a number field with ring of integers `𝓞 K`. The infinite places of `K` are places on
the mixed space `E = K ⊗ ℝ` in the sense of `MathlibExt/PlaceNorm.lean` (`mixedPlaceNorm`), and
`𝓞 K` is a lattice ring in `E` with `K` as its fraction ring (`intPlaceLattice`). Reduction theory
for `GL_N` names a number field only here and in the files that specialize it to `R = 𝓞 K`;
everything else is proved for a lattice ring over a commutative star ring.

* `normAtPlace_dot_self`: at a place `w`, `|⟪y, y⟫|_w = ∑ |y_i|_w ^ 2`;
* `finite_int_le`: finitely many integers of `K` are bounded at every place;
* `one_le_norm_int`: a nonzero integer of `K` has norm at least one;
* `exists_approx`: for every point `μ` of `E` and every positive integer `M` there are integers
  `γ ≠ 0` and `α` of `K` such that, at every infinite place `w`, `|γ|_w ≤ M c` and
  `|γ μ - α|_w ≤ c / M`, with a constant `c` depending only on `K`. This is Dirichlet's
  approximation theorem over `K`, the general one for a lattice ring (`PlaceNorm.exists_approx`)
  with the integral basis of `𝓞 K` and its image, the lattice basis of `E`.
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

/-- Finitely many integers of `K` are at most `r` at every place. -/
theorem finite_int_le (r : ℝ) :
    {a : 𝓞 K | ∀ w : InfinitePlace K, normAtPlace w (mixedEmbedding K (a : K)) ≤ r}.Finite := by
  refine ((Embeddings.finite_of_norm_le K ℂ r).preimage
    (RingOfIntegers.coe_injective.injOn)).subset fun a ha => ⟨a.2, fun φ => ?_⟩
  have := ha (InfinitePlace.mk φ)
  rwa [normAtPlace_apply, InfinitePlace.apply] at this


variable (K) in
/-- The infinite places of a number field, as places on its mixed space. -/
noncomputable def mixedPlaceNorm : PlaceNorm (mixedSpace K) (InfinitePlace K) where
  nap := normAtPlace
  nap_nonneg := normAtPlace_nonneg
  nap_add_le := normAtPlace_add_le
  nap_neg := normAtPlace_neg
  nap_star := normAtPlace_star
  nap_dot_self w _ _ y := normAtPlace_dot_self w y
  mult w := w.mult
  deg := Module.finrank ℚ K
  sum_mult := sum_mult_eq
  deg_pos := Module.finrank_pos
  norm := mixedEmbedding.norm
  norm_apply := mixedEmbedding.norm_apply

/-- A nonzero integer of `K` has norm at least one. -/
theorem one_le_norm_int {z : 𝓞 K} (hz : z ≠ 0) :
    1 ≤ mixedEmbedding.norm (mixedEmbedding K (z : K)) := by
  rw [norm_eq_norm, ← Algebra.coe_norm_int]
  have := Int.one_le_abs (Algebra.norm_ne_zero_iff.mpr hz)
  have h2 : (1 : ℚ) ≤ |((Algebra.norm ℤ z : ℤ) : ℚ)| := by exact_mod_cast this
  exact_mod_cast h2

variable (K) in
/-- The ring of integers of `K` is a lattice ring in the mixed space. -/
noncomputable def intPlaceLattice : PlaceLattice (mixedPlaceNorm K) (𝓞 K) where
  σ := (mixedEmbedding K).comp (algebraMap (𝓞 K) K)
  one_le_norm _ hz := one_le_norm_int hz
  finite_le r := finite_int_le r

/-- The image of a nonzero integer is a unit of `E`. -/
theorem isUnit_of_ne {m : 𝓞 K} (hm : m ≠ 0) : IsUnit (mixedEmbedding K (m : K)) :=
  (isUnit_iff_ne_zero.mpr (by exact_mod_cast hm : (m : K) ≠ 0)).map (mixedEmbedding K)

noncomputable instance : PlaceNorm.PlaceFrac (intPlaceLattice K) K := ⟨mixedEmbedding K, fun _ => rfl⟩

open Module

/-- The index type of an integral basis of `K`. -/
local notation "ι" => Free.ChooseBasisIndex ℤ (𝓞 K)

variable (K) in
/-- **Rounding and Dirichlet approximation in the mixed space.** There is a constant `c > 0`
such that every `μ` lies within `c` of an integer at every infinite place, and for every `μ` and
every positive integer `M` some nonzero integer `γ` and some integer `α` have `|γ|_w ≤ M c` and
`|γ μ - α|_w ≤ c / M` at every infinite place `w`. -/
theorem exists_approx : ∃ c : ℝ, 0 < c ∧
    (∀ μ : mixedSpace K, ∃ α : 𝓞 K, ∀ w : InfinitePlace K,
      normAtPlace w (μ - mixedEmbedding K (α : K)) ≤ c) ∧ ∀ M : ℕ, 0 < M → ∀ μ : mixedSpace K,
    ∃ γ α : 𝓞 K, γ ≠ 0 ∧ ∀ w : InfinitePlace K,
      normAtPlace w (mixedEmbedding K (γ : K)) ≤ M * c ∧
      normAtPlace w (mixedEmbedding K (γ : K) * μ - mixedEmbedding K (α : K)) ≤ c / M := by
  haveI : Nonempty ι := by
    rw [← Fintype.card_pos_iff, ← Module.finrank_eq_card_chooseBasisIndex, RingOfIntegers.rank]
    exact Module.finrank_pos
  exact PlaceNorm.exists_approx (intPlaceLattice K) (fun w r x => by
      rw [show (mixedPlaceNorm K).nap w (r • x) = normAtPlace w (r • x) from rfl, normAtPlace_smul]; rfl)
    (RingOfIntegers.basis K) (latticeBasis K) fun i => by
      rw [latticeBasis_apply, integralBasis_apply]; rfl

end NumberField.mixedEmbedding
