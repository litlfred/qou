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

theorem ivec_comb (a : 𝓞 K) (y : Fin N → 𝓞 K) (s : Finset ℕ) (cs : ℕ → 𝓞 K)
    (xs : ℕ → Fin N → 𝓞 K) :
    ivec (a • y - ∑ i ∈ s, cs i • xs i) =
      mixedEmbedding K (a : K) • ivec y - ∑ i ∈ s, mixedEmbedding K (cs i : K) • ivec (xs i) := by
  funext l
  simp [ivec, Finset.sum_apply, map_sum]

theorem kvec_comb (a : 𝓞 K) (y : Fin N → 𝓞 K) (s : Finset ℕ) (cs : ℕ → 𝓞 K)
    (xs : ℕ → Fin N → 𝓞 K) :
    kvec (a • y - ∑ i ∈ s, cs i • xs i) = (a : K) • kvec y - ∑ i ∈ s, (cs i : K) • kvec (xs i) := by
  funext l
  simp [kvec, Finset.sum_apply, Algebra.smul_def]

/-- The span `W_k` of the first `k` vectors, in `K^N`. -/
def wspan (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) : Submodule K (Fin N → K) :=
  Submodule.span K (Set.range fun i : Fin k => kvec (xs i))

theorem kvec_mem_wspan (xs : ℕ → Fin N → 𝓞 K) {k i : ℕ} (hi : i < k) : kvec (xs i) ∈ wspan xs k :=
  Submodule.subset_span ⟨⟨i, hi⟩, rfl⟩

/-- Changing `y` to `a y` minus integral multiples of the first `k` vectors, with `a ≠ 0`, does
not change whether `y` lies in `W_k`. -/
theorem comb_mem_wspan_iff (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) {a : 𝓞 K} (ha : a ≠ 0)
    (y : Fin N → 𝓞 K) (cs : ℕ → 𝓞 K) :
    kvec (a • y - ∑ i ∈ Finset.range k, cs i • xs i) ∈ wspan xs k ↔ kvec y ∈ wspan xs k := by
  have hs : ∑ i ∈ Finset.range k, (cs i : K) • kvec (xs i) ∈ wspan xs k :=
    Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _
      (kvec_mem_wspan xs (Finset.mem_range.mp hi))
  have ha' : (a : K) ≠ 0 := by exact_mod_cast ha
  rw [kvec_comb, Submodule.sub_mem_iff_left _ hs, Submodule.smul_mem_iff _ ha']

/-- The projection below `k` of the frame vector of `a y` minus integral multiples of the first
`k` vectors is `a` times that of `y`. -/
theorem proj_frame_comb (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hu : ∀ i < k, IsUnit (dot (gs (frame g xs) i) (gs (frame g xs) i))) (a : 𝓞 K)
    (y : Fin N → 𝓞 K) (cs : ℕ → 𝓞 K) :
    proj (frame g xs) k (g (ivec (a • y - ∑ i ∈ Finset.range k, cs i • xs i))) =
      mixedEmbedding K (a : K) • proj (frame g xs) k (g (ivec y)) := by
  rw [ivec_comb, map_sub, map_smul, map_sum, proj_sub, proj_smul]
  have : ∑ i ∈ Finset.range k, g (mixedEmbedding K (cs i : K) • ivec (xs i)) =
      ∑ i ∈ Finset.range k, mixedEmbedding K (cs i : K) • frame g xs i :=
    Finset.sum_congr rfl fun i _ => map_smul g _ _
  rw [this, proj_sum_smul_v _ hu, sub_zero]

/-- The squared length, in `E`, of the projection below `k` of the frame vector of `y`. -/
noncomputable def hdot (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) (y : Fin N → 𝓞 K) : mixedSpace K :=
  dot (proj (frame g xs) k (g (ivec y))) (proj (frame g xs) k (g (ivec y)))

/-- The height of `y` at level `k`: the norm of `hdot`. -/
noncomputable def hgt (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) (y : Fin N → 𝓞 K) : ℝ :=
  mixedEmbedding.norm (hdot g xs k y)

/-- The sequence `xs` with its `k`-th vector replaced by `y`. -/
def ins (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) (y : Fin N → 𝓞 K) : ℕ → Fin N → 𝓞 K :=
  fun j => if j = k then y else xs j

theorem frame_ins_of_lt (xs : ℕ → Fin N → 𝓞 K) {k : ℕ} (y : Fin N → 𝓞 K) {i : ℕ} (hi : i < k) :
    frame g (ins xs k y) i = frame g xs i := by
  simp [frame, ins, hi.ne]

theorem linearIndependent_ins (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) {y : Fin N → 𝓞 K}
    (hy : kvec y ∉ wspan xs k) :
    LinearIndependent K fun i : Fin (k + 1) => kvec (ins xs k y i) := by
  have : (fun i : Fin (k + 1) => kvec (ins xs k y i)) =
      Fin.snoc (fun i : Fin k => kvec (xs i)) (kvec y) := by
    funext i
    refine Fin.lastCases ?_ (fun i => ?_) i
    · simp [ins]
    · simp [ins, Fin.snoc_castSucc, (Fin.is_lt i).ne]
  rw [this, linearIndependent_fin_snoc]
  exact ⟨hli, hy⟩

/-- The `k`-th Gram–Schmidt vector after inserting `y` is the projection of `g y`. -/
theorem gs_ins (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) (y : Fin N → 𝓞 K) :
    gs (frame g (ins xs k y)) k = proj (frame g xs) k (g (ivec y)) := by
  rw [gs_eq_proj, proj_congr (fun i hi => frame_ins_of_lt g xs y hi)]
  simp only [frame, ins, if_true]
  rfl

/-- Off `W_k` the squared length is a unit. -/
theorem isUnit_hdot (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) {y : Fin N → 𝓞 K}
    (hy : kvec y ∉ wspan xs k) : IsUnit (hdot g xs k y) := by
  have := isUnit_dot_gs_frame g (linearIndependent_ins xs hli hy) (Nat.lt_succ_self k)
  rwa [gs_ins] at this

theorem isUnit_dot_gs_lt (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) :
    ∀ i < k, IsUnit (dot (gs (frame g xs) i) (gs (frame g xs) i)) :=
  fun _ hi => isUnit_dot_gs_frame g hli hi

/-- `hdot` of an integral combination. -/
theorem hdot_comb (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) (a : 𝓞 K) (y : Fin N → 𝓞 K)
    (cs : ℕ → 𝓞 K) :
    hdot g xs k (a • y - ∑ i ∈ Finset.range k, cs i • xs i) =
      star (mixedEmbedding K (a : K)) * mixedEmbedding K (a : K) * hdot g xs k y := by
  rw [hdot, proj_frame_comb g xs (isUnit_dot_gs_lt g xs hli), dot_smul_left, dot_smul_right,
    ← mul_assoc, hdot]

/-- The height of `ε y` minus integral multiples of the first `k` vectors, for a unit `ε`, is the
height of `y`. -/
theorem hgt_comb_unit (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) (ε : (𝓞 K)ˣ) (y : Fin N → 𝓞 K)
    (cs : ℕ → 𝓞 K) :
    hgt g xs k ((ε : 𝓞 K) • y - ∑ i ∈ Finset.range k, cs i • xs i) = hgt g xs k y := by
  rw [hgt, hdot_comb g xs hli, map_mul, norm_star_mul, norm_unit, one_pow, one_mul, hgt]

end Frame

end NumberField.mixedEmbedding
