import MathlibExt.MixedStar
import MathlibExt.PlaceNorm
import MathlibExt.DirichletApprox
import MathlibExt.LatticeCosetFinite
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

omit [NumberField K] in
theorem normAtPlace_sum_le {ι' : Type*} (w : InfinitePlace K) (s : Finset ι')
    (f : ι' → mixedSpace K) : normAtPlace w (∑ i ∈ s, f i) ≤ ∑ i ∈ s, normAtPlace w (f i) :=
  Finset.le_sum_of_subadditive (normAtPlace w) (map_zero _) (normAtPlace_add_le w) s f


theorem normAtPlace_pos_of_isUnit {e : mixedSpace K} (he : IsUnit e) (w : InfinitePlace K) :
    0 < normAtPlace w e := by
  obtain ⟨u, rfl⟩ := he
  refine (normAtPlace_nonneg w _).lt_of_ne fun h => ?_
  have := congrArg (normAtPlace w) u.mul_inv
  rw [map_mul, ← h, zero_mul, map_one] at this
  exact zero_ne_one this

theorem norm_pos_of_isUnit {e : mixedSpace K} (he : IsUnit e) : 0 < mixedEmbedding.norm e :=
  (mixedEmbedding.norm_nonneg e).lt_of_ne
    (mixedEmbedding.norm_ne_zero_iff.mpr fun w => (normAtPlace_pos_of_isUnit he w).ne').symm

/-- A bound at every place by `q` times another element gives the norm bound by `q ^ d`. -/
theorem norm_le_of_forall_le {q : ℝ} (hq : 0 ≤ q) {x y : mixedSpace K}
    (h : ∀ w, normAtPlace w x ≤ q * normAtPlace w y) :
    mixedEmbedding.norm x ≤ q ^ Module.finrank ℚ K * mixedEmbedding.norm y := by
  simp only [mixedEmbedding.norm_apply]
  calc ∏ w, normAtPlace w x ^ w.mult ≤ ∏ w, (q * normAtPlace w y) ^ w.mult :=
        Finset.prod_le_prod (fun w _ => pow_nonneg (normAtPlace_nonneg w x) _)
          fun w _ => pow_le_pow_left₀ (normAtPlace_nonneg w x) (h w) _
    _ = q ^ Module.finrank ℚ K * ∏ w, normAtPlace w y ^ w.mult := by
        simp only [mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, sum_mult_eq]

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

variable (K) in
/-- `e` is balanced up to `ρ`: at every place, `|e|_w ^ d` is within a factor `ρ` of `N(e)`,
with `d` the degree. -/
def Balanced (ρ : ℝ) (e : mixedSpace K) : Prop :=
  ∀ w : InfinitePlace K, normAtPlace w e ^ Module.finrank ℚ K ≤ ρ * mixedEmbedding.norm e ∧
    mixedEmbedding.norm e ≤ ρ * normAtPlace w e ^ Module.finrank ℚ K

variable (K) in
/-- Units balance squared lengths up to `ρ`: the multiplicative form of Dirichlet's unit
theorem used here, proved in `UnitBalance.lean`. -/
def UnitBalance (ρ : ℝ) : Prop :=
  ∀ e : mixedSpace K, mixedEmbedding.norm e ≠ 0 →
    ∃ u : (𝓞 K)ˣ, Balanced K ρ (star (mixedEmbedding K (u : K)) * mixedEmbedding K (u : K) * e)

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

/-- **Bounded representatives.** Off `W_k`, every `y` of height at most `B` has, up to a unit
and integral multiples of the first `k` vectors, a representative of the same height, balanced,
with every coordinate bounded at every place by a constant depending only on `B`. -/
theorem exists_bounded (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hb : UnitBalance K ρ) (B : ℝ) : ∃ r : ℝ, ∀ y : Fin N → 𝓞 K, kvec y ∉ wspan xs k → hgt g xs k y ≤ B →
      ∃ y' : Fin N → 𝓞 K, kvec y' ∉ wspan xs k ∧ hgt g xs k y' = hgt g xs k y ∧
        Balanced K ρ (hdot g xs k y') ∧
        ∀ l w, normAtPlace w (mixedEmbedding K (y' l : K)) ≤ r := by
  obtain ⟨c, hc, hround, -⟩ := exists_approx K
  set v := frame g xs
  set G : Fin N → Fin N → mixedSpace K := fun l m => g.symm (Pi.single m 1) l
  set Gs := ∑ l, ∑ m, ∑ w, normAtPlace w (G l m)
  set Vs := ∑ l ∈ Finset.range k, ∑ m, ∑ w, normAtPlace w (v l m)
  refine ⟨Gs * (max 1 (ρ * B) + c * Vs), fun y hy hB => ?_⟩
  have hn : mixedEmbedding.norm (hdot g xs k y) ≠ 0 :=
    ((isUnit_hdot g xs hli hy).map mixedEmbedding.norm).ne_zero
  obtain ⟨ε, hε⟩ := hb _ hn
  set Y1 := g (ivec ((ε : 𝓞 K) • y))
  obtain ⟨b, hbY⟩ := exists_sub_proj v k Y1
  choose cs hcs using fun l => hround (b l)
  set y' := (ε : 𝓞 K) • y - ∑ i ∈ Finset.range k, cs i • xs i
  have hε0 : (ε : 𝓞 K) ≠ 0 := ε.ne_zero
  have hy' : kvec y' ∉ wspan xs k := by rwa [comb_mem_wspan_iff xs k hε0]
  have hgt' : hgt g xs k y' = hgt g xs k y := hgt_comb_unit g xs hli ε y cs
  have hdot' : hdot g xs k y' =
      star (mixedEmbedding K ((ε : 𝓞 K) : K)) * mixedEmbedding K ((ε : 𝓞 K) : K) *
        hdot g xs k y := hdot_comb g xs hli _ y cs
  have hbal' : Balanced K ρ (hdot g xs k y') := by rw [hdot']; exact hε
  refine ⟨y', hy', hgt', hbal', fun l w => ?_⟩
  set M := max 1 (ρ * B)
  have hM1 : 1 ≤ M := le_max_left _ _
  -- the frame vector of `y'` is its projection plus a combination with small coefficients
  set P := proj v k (g (ivec y'))
  have hsmul : ivec ((ε : 𝓞 K) • y) = mixedEmbedding K ((ε : 𝓞 K) : K) • ivec y := by
    funext m
    simp [ivec]
  have hP : P = proj v k Y1 := by
    simp only [P, Y1, y', v]
    rw [proj_frame_comb g xs (isUnit_dot_gs_lt g xs hli), hsmul, map_smul, proj_smul]
  have hZ : g (ivec y') = P + ∑ l ∈ Finset.range k, (b l - mixedEmbedding K (cs l : K)) • v l := by
    have h1 : Y1 = proj v k Y1 + ∑ l ∈ Finset.range k, b l • v l := by
      rw [← hbY, add_sub_cancel]
    have hY : mixedEmbedding K ((ε : 𝓞 K) : K) • g (ivec y) = Y1 := by
      simp only [Y1]
      rw [hsmul, map_smul]
    have h2 : ∑ x ∈ Finset.range k, g (mixedEmbedding K (cs x : K) • ivec (xs x)) =
        ∑ x ∈ Finset.range k, mixedEmbedding K (cs x : K) • v x :=
      Finset.sum_congr rfl fun x _ => map_smul g _ _
    simp only [y']
    rw [ivec_comb, map_sub, map_sum, map_smul, hY, h2, h1, ← hP]
    simp only [sub_smul, Finset.sum_sub_distrib]
    abel
  -- the bound at a place for a projected coordinate
  have hPm (m : Fin N) : normAtPlace w (P m) ≤ M := by
    have ht : normAtPlace w (hdot g xs k y') ≤ M := by
      have h1 := (hbal' w).1
      rw [← hgt, hgt'] at h1
      have h2 : normAtPlace w (hdot g xs k y') ^ Module.finrank ℚ K ≤ ρ * B :=
        h1.trans (mul_le_mul_of_nonneg_left hB hρ)
      by_cases h3 : normAtPlace w (hdot g xs k y') ≤ 1
      · exact h3.trans hM1
      · push_neg at h3
        exact (le_self_pow₀ h3.le Module.finrank_pos.ne').trans (h2.trans (le_max_right _ _))
    have hs : normAtPlace w (P m) ^ 2 ≤ normAtPlace w (hdot g xs k y') := by
      rw [hdot, normAtPlace_dot_self]
      exact Finset.single_le_sum (f := fun m' => normAtPlace w (P m') ^ 2)
        (fun _ _ => sq_nonneg _) (Finset.mem_univ m)
    by_cases h4 : normAtPlace w (P m) ≤ 1
    · exact h4.trans hM1
    · push_neg at h4
      nlinarith
  have hcV (m : Fin N) : ∑ l ∈ Finset.range k, normAtPlace w (v l m) ≤ Vs :=
    Finset.sum_le_sum fun l _ => (Finset.single_le_sum (f := fun m' => ∑ w', normAtPlace w' (v l m'))
      (fun _ _ => Finset.sum_nonneg fun _ _ => normAtPlace_nonneg _ _) (Finset.mem_univ m)).trans'
      (Finset.single_le_sum (f := fun w' => normAtPlace w' (v l m))
        (fun _ _ => normAtPlace_nonneg _ _) (Finset.mem_univ w))
  have hZm (m : Fin N) : normAtPlace w (g (ivec y') m) ≤ M + c * Vs := by
    rw [hZ, Pi.add_apply, Finset.sum_apply]
    refine (normAtPlace_add_le w _ _).trans (add_le_add (hPm m) ?_)
    refine (normAtPlace_sum_le w _ _).trans ?_
    calc ∑ l ∈ Finset.range k, normAtPlace w (((b l - mixedEmbedding K (cs l : K)) • v l) m)
        ≤ ∑ l ∈ Finset.range k, c * normAtPlace w (v l m) := Finset.sum_le_sum fun l _ => by
          rw [Pi.smul_apply, smul_eq_mul, map_mul]
          exact mul_le_mul_of_nonneg_right (hcs l w) (normAtPlace_nonneg _ _)
      _ = c * ∑ l ∈ Finset.range k, normAtPlace w (v l m) := by rw [Finset.mul_sum]
      _ ≤ c * Vs := mul_le_mul_of_nonneg_left (hcV m) hc.le
  -- inverting `g`
  have hexp (z : Fin N → mixedSpace K) : g.symm z l = ∑ m, z m * G l m := by
    conv_lhs => rw [← Finset.univ_sum_single z]
    rw [map_sum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [show Pi.single m (z m) = z m • (Pi.single m 1 : Fin N → mixedSpace K) by
      funext j; by_cases h : j = m <;> simp [Pi.single_apply, h], map_smul, Pi.smul_apply,
      smul_eq_mul]
  have hGl : ∑ m, normAtPlace w (G l m) ≤ Gs :=
    (Finset.sum_le_sum fun m _ => Finset.single_le_sum (f := fun w' => normAtPlace w' (G l m))
      (fun _ _ => normAtPlace_nonneg _ _) (Finset.mem_univ w)).trans
      (Finset.single_le_sum (f := fun l' => ∑ m, ∑ w', normAtPlace w' (G l' m))
        (fun _ _ => Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
          normAtPlace_nonneg _ _) (Finset.mem_univ l))
  have hM' : 0 ≤ M + c * Vs := by
    have : 0 ≤ Vs := Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
      Finset.sum_nonneg fun _ _ => normAtPlace_nonneg _ _
    nlinarith
  change normAtPlace w (ivec y' l) ≤ _
  rw [← g.symm_apply_apply (ivec y'), hexp]
  calc normAtPlace w (∑ m, g (ivec y') m * G l m)
      ≤ ∑ m, normAtPlace w (g (ivec y') m) * normAtPlace w (G l m) :=
        (normAtPlace_sum_le w _ _).trans (le_of_eq (Finset.sum_congr rfl fun m _ => map_mul _ _ _))
    _ ≤ ∑ m, (M + c * Vs) * normAtPlace w (G l m) :=
        Finset.sum_le_sum fun m _ => mul_le_mul_of_nonneg_right (hZm m) (normAtPlace_nonneg _ _)
    _ = (M + c * Vs) * ∑ m, normAtPlace w (G l m) := (Finset.mul_sum _ _ _).symm
    _ ≤ (M + c * Vs) * Gs := mul_le_mul_of_nonneg_left hGl hM'
    _ = Gs * (M + c * Vs) := mul_comm _ _

/-- Below dimension `N`, some integral vector lies off `W_k`. -/
theorem exists_not_mem_wspan (xs : ℕ → Fin N → 𝓞 K) {k : ℕ} (hk : k < N) :
    ∃ y : Fin N → 𝓞 K, kvec y ∉ wspan xs k := by
  by_contra h
  push_neg at h
  have htop : (⊤ : Submodule K (Fin N → K)) ≤ wspan xs k := by
    rw [← (Pi.basisFun K (Fin N)).span_eq, Submodule.span_le]
    rintro _ ⟨m, rfl⟩
    have := h (Pi.single m 1)
    convert this using 1
    funext j
    by_cases hj : j = m <;> simp [kvec, Pi.single_apply, hj]
  have h1 := Submodule.finrank_mono htop
  rw [finrank_top, Module.finrank_fin_fun] at h1
  have h2 := finrank_range_le_card (R := K) fun i : Fin k => kvec (xs i)
  rw [Fintype.card_fin] at h2
  exact absurd (h1.trans h2) (not_le.mpr hk)

/-- **A vector of least height.** Off `W_k` the height attains its minimum, at a balanced
vector. -/
theorem exists_min (xs : ℕ → Fin N → 𝓞 K) {k : ℕ} (hk : k < N)
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hb : UnitBalance K ρ) :
    ∃ y : Fin N → 𝓞 K, kvec y ∉ wspan xs k ∧ Balanced K ρ (hdot g xs k y) ∧
      ∀ y' : Fin N → 𝓞 K, kvec y' ∉ wspan xs k → hgt g xs k y ≤ hgt g xs k y' := by
  obtain ⟨y₁, hy₁⟩ := exists_not_mem_wspan xs hk
  obtain ⟨r, hr⟩ := exists_bounded g xs hli hρ hb (hgt g xs k y₁)
  set T := {y : Fin N → 𝓞 K | ∀ l w, normAtPlace w (mixedEmbedding K (y l : K)) ≤ r} ∩
    {y | kvec y ∉ wspan xs k}
  have hT : T.Finite := (finite_vec_le N r).subset Set.inter_subset_left
  obtain ⟨z₁, hz₁W, hz₁h, -, hz₁r⟩ := hr y₁ hy₁ le_rfl
  obtain ⟨y₀, hy₀T, hy₀⟩ := Set.exists_min_image T (hgt g xs k) hT ⟨z₁, hz₁r, hz₁W⟩
  have hmin : ∀ y' : Fin N → 𝓞 K, kvec y' ∉ wspan xs k → hgt g xs k y₀ ≤ hgt g xs k y' := by
    intro y' hy'
    by_cases hB : hgt g xs k y' ≤ hgt g xs k y₁
    · obtain ⟨z, hzW, hzh, -, hzr⟩ := hr y' hy' hB
      exact (hy₀ z ⟨hzr, hzW⟩).trans hzh.le
    · exact (hy₀ z₁ ⟨hz₁r, hz₁W⟩).trans (hz₁h.le.trans (not_le.mp hB).le)
  have hB₀ : hgt g xs k y₀ ≤ hgt g xs k y₁ := (hy₀ z₁ ⟨hz₁r, hz₁W⟩).trans hz₁h.le
  obtain ⟨z₀, hz₀W, hz₀h, hz₀b, -⟩ := hr y₀ hy₀T.2 hB₀
  exact ⟨z₀, hz₀W, hz₀b, fun y' hy' => hz₀h.le.trans (hmin y' hy')⟩

/-- **Size reduction.** Subtracting integral multiples of the first `k` vectors makes every
Gram–Schmidt coefficient of `g y` along them at most `c` at every place, where `c` is a rounding
constant of `𝓞 K` in `E`. -/
theorem exists_size_reduced (xs : ℕ → Fin N → 𝓞 K) {k : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) {c : ℝ}
    (hround : ∀ μ : mixedSpace K, ∃ α : 𝓞 K, ∀ w, normAtPlace w (μ - mixedEmbedding K (α : K)) ≤ c)
    (y : Fin N → 𝓞 K) :
    ∃ cs : ℕ → 𝓞 K, ∀ i < k, ∀ w, normAtPlace w (coef (gs (frame g xs) i)
      (g (ivec ((1 : 𝓞 K) • y - ∑ l ∈ Finset.range k, cs l • xs l)))) ≤ c := by
  set v := frame g xs
  have hu := isUnit_dot_gs_lt g xs hli
  set Z : (ℕ → 𝓞 K) → Fin N → mixedSpace K :=
    fun cs => g (ivec ((1 : 𝓞 K) • y - ∑ l ∈ Finset.range k, cs l • xs l))
  have hcoef_sub (o a b : Fin N → mixedSpace K) : coef o (a - b) = coef o a - coef o b := by
    rw [coef, coef, coef, dot_sub_right, mul_sub]
  have key : ∀ t ≤ k, ∃ cs : ℕ → 𝓞 K, (∀ l, l < k - t → cs l = 0) ∧
      ∀ i, k - t ≤ i → i < k → ∀ w, normAtPlace w (coef (gs v i) (Z cs)) ≤ c := by
    intro t
    induction t with
    | zero => exact fun _ => ⟨0, fun _ _ => rfl, fun i hi hik => absurd hik (by omega)⟩
    | succ t ih =>
      intro ht
      obtain ⟨cs, hcs0, hcs⟩ := ih (Nat.le_of_succ_le ht)
      set m := k - (t + 1)
      have hm : m < k := by omega
      obtain ⟨α, hα⟩ := hround (coef (gs v m) (Z cs))
      set cs' : ℕ → 𝓞 K := fun l => if l = m then α else cs l
      have hsum : ∑ l ∈ Finset.range k, cs' l • xs l =
          ∑ l ∈ Finset.range k, cs l • xs l + α • xs m := by
        have : ∀ l ∈ Finset.range k, cs' l • xs l =
            cs l • xs l + (if l = m then α • xs m else 0) := by
          intro l _
          by_cases hl : l = m
          · rw [hl]
            simp [cs', hcs0 m (by omega)]
          · simp [cs', hl]
        rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_ite_eq',
          if_pos (Finset.mem_range.mpr hm)]
      have hZ : Z cs' = Z cs - mixedEmbedding K (α : K) • v m := by
        simp only [Z, v, frame]
        rw [hsum, sub_add_eq_sub_sub, ← map_smul, ← map_sub]
        congr 1
        funext j
        simp [ivec]
      refine ⟨cs', fun l hl => ?_, fun i hi hik w => ?_⟩
      · have hlm : l ≠ m := by omega
        simp only [cs', if_neg hlm]
        exact hcs0 l (by omega)
      · rw [hZ, hcoef_sub, coef_smul]
        rcases Nat.lt_or_ge i (m + 1) with h | h
        · have him : i = m := by omega
          rw [him, coef_gs_v_self v (fun l hl => hu l (by omega)), mul_one]
          exact hα w
        · rw [coef_gs_v_of_lt v (fun l hl => hu l (by omega)) (by omega : m < i), mul_zero,
            sub_zero]
          exact hcs i (by omega) hik w
  obtain ⟨cs, -, hcs⟩ := key k le_rfl
  exact ⟨cs, fun i hi w => hcs i (by omega) hi w⟩

theorem ins_of_lt (xs : ℕ → Fin N → 𝓞 K) {k : ℕ} (y : Fin N → 𝓞 K) {i : ℕ} (hi : i < k) :
    ins xs k y i = xs i := by
  simp [ins, hi.ne]

theorem wspan_ins (xs : ℕ → Fin N → 𝓞 K) {k j : ℕ} (hj : j ≤ k) (y : Fin N → 𝓞 K) :
    wspan (ins xs k y) j = wspan xs j := by
  simp only [wspan]
  congr 2
  funext i
  rw [ins_of_lt xs y (lt_of_lt_of_le i.2 hj)]

theorem proj_ins (xs : ℕ → Fin N → 𝓞 K) {k j : ℕ} (hj : j ≤ k) (y : Fin N → 𝓞 K) :
    proj (frame g (ins xs k y)) j = proj (frame g xs) j :=
  proj_congr fun i hi => frame_ins_of_lt g xs y (lt_of_lt_of_le hi hj)

theorem hdot_ins (xs : ℕ → Fin N → 𝓞 K) {k j : ℕ} (hj : j ≤ k) (y : Fin N → 𝓞 K) :
    hdot g (ins xs k y) j = hdot g xs j := by
  funext z
  simp only [hdot, proj_ins g xs hj y]

theorem hgt_ins (xs : ℕ → Fin N → 𝓞 K) {k j : ℕ} (hj : j ≤ k) (y : Fin N → 𝓞 K) :
    hgt g (ins xs k y) j = hgt g xs j := by
  funext z
  simp only [hgt, hdot_ins g xs hj y]

theorem gs_ins_of_lt (xs : ℕ → Fin N → 𝓞 K) {k : ℕ} (y : Fin N → 𝓞 K) {i : ℕ} (hi : i < k) :
    gs (frame g (ins xs k y)) i = gs (frame g xs) i :=
  gs_congr (fun l hl => frame_ins_of_lt g xs y hl) i hi

variable (ρ c : ℝ) in
/-- The invariants of the greedy choice of the first `k` vectors: independence, least height at
each level, balanced lengths, and size-reduced coefficients. -/
def Greedy (xs : ℕ → Fin N → 𝓞 K) (k : ℕ) : Prop :=
  (LinearIndependent K fun i : Fin k => kvec (xs i)) ∧
  (∀ j < k, ∀ y : Fin N → 𝓞 K, kvec y ∉ wspan xs j → hgt g xs j (xs j) ≤ hgt g xs j y) ∧
  (∀ j < k, Balanced K ρ (hdot g xs j (xs j))) ∧
  (∀ j < k, ∀ i < j, ∀ w, normAtPlace w (coef (gs (frame g xs) i) (frame g xs j)) ≤ c)

/-- **One greedy step.** -/
theorem greedy_succ {ρ c : ℝ} (hρ : 0 ≤ ρ) (hb : UnitBalance K ρ)
    (hround : ∀ μ : mixedSpace K, ∃ α : 𝓞 K, ∀ w, normAtPlace w (μ - mixedEmbedding K (α : K)) ≤ c)
    {xs : ℕ → Fin N → 𝓞 K} {k : ℕ} (hk : k < N) (hG : Greedy g ρ c xs k) :
    ∃ x : Fin N → 𝓞 K, Greedy g ρ c (ins xs k x) (k + 1) := by
  obtain ⟨hli, hmin, hbal, hsize⟩ := hG
  obtain ⟨x₀, hx₀W, hx₀b, hx₀m⟩ := exists_min g xs hk hli hρ hb
  obtain ⟨cs, hcs⟩ := exists_size_reduced g xs hli hround x₀
  set x := (1 : 𝓞 K) • x₀ - ∑ l ∈ Finset.range k, cs l • xs l
  have hxW : kvec x ∉ wspan xs k := by rwa [comb_mem_wspan_iff xs k one_ne_zero]
  have hxh : hgt g xs k x = hgt g xs k x₀ := by
    have := hgt_comb_unit g xs hli 1 x₀ cs
    rwa [Units.val_one] at this
  have hxd : hdot g xs k x = hdot g xs k x₀ := by
    rw [hdot_comb g xs hli]
    simp
  refine ⟨x, linearIndependent_ins xs hli hxW, fun j hj y hy => ?_, fun j hj => ?_,
    fun j hj i hi w => ?_⟩
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hgt_ins g xs hj.le, ins_of_lt xs x hj]
      rw [wspan_ins xs hj.le] at hy
      exact hmin j hj y hy
    · rw [hgt_ins g xs le_rfl]
      rw [wspan_ins xs le_rfl] at hy
      simp only [ins, if_true]
      rw [hxh]
      exact hx₀m y hy
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hdot_ins g xs hj.le, ins_of_lt xs x hj]
      exact hbal j hj
    · rw [hdot_ins g xs le_rfl]
      simp only [ins, if_true]
      rw [hxd]
      exact hx₀b
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [gs_ins_of_lt g xs x (hi.trans hj), frame_ins_of_lt g xs x hj]
      exact hsize j hj i hi w
    · rw [gs_ins_of_lt g xs x hi]
      simp only [frame, ins, if_true]
      exact hcs i hi w

/-- **The greedy frame.** There are `N` integral vectors satisfying all the greedy invariants. -/
theorem exists_greedy {ρ c : ℝ} (hρ : 0 ≤ ρ) (hb : UnitBalance K ρ)
    (hround : ∀ μ : mixedSpace K, ∃ α : 𝓞 K, ∀ w, normAtPlace w (μ - mixedEmbedding K (α : K)) ≤ c) :
    ∀ k ≤ N, ∃ xs : ℕ → Fin N → 𝓞 K, Greedy g ρ c xs k := by
  intro k
  induction k with
  | zero =>
    intro _
    refine ⟨fun _ => 0, linearIndependent_empty_type, fun j hj => absurd hj (Nat.not_lt_zero _),
      fun j hj => absurd hj (Nat.not_lt_zero _), fun j hj => absurd hj (Nat.not_lt_zero _)⟩
  | succ k ih =>
    intro hk
    obtain ⟨xs, hxs⟩ := ih (Nat.le_of_succ_le hk)
    obtain ⟨x, hx⟩ := greedy_succ g hρ hb hround hk hxs
    exact ⟨_, hx⟩

theorem wspan_mono (xs : ℕ → Fin N → 𝓞 K) {j k : ℕ} (h : j ≤ k) : wspan xs j ≤ wspan xs k :=
  Submodule.span_mono <| by
    rintro _ ⟨i, rfl⟩
    exact ⟨⟨i, lt_of_lt_of_le i.2 h⟩, rfl⟩

/-- The `j`-th vector of an independent family lies off `W_j`. -/
theorem kvec_not_mem_wspan (xs : ℕ → Fin N → 𝓞 K) {k j : ℕ}
    (hli : LinearIndependent K fun i : Fin k => kvec (xs i)) (hj : j < k) :
    kvec (xs j) ∉ wspan xs j := by
  have h := hli.notMem_span_image (s := {i : Fin k | i.val < j}) (x := ⟨j, hj⟩)
    (by simp)
  intro hmem
  refine h (Submodule.span_mono ?_ hmem)
  rintro _ ⟨i, rfl⟩
  exact ⟨⟨i, i.2.trans hj⟩, i.2, rfl⟩

/-- The `j`-th squared length of the frame. -/
theorem hdot_self (xs : ℕ → Fin N → 𝓞 K) (j : ℕ) :
    hdot g xs j (xs j) = dot (gs (frame g xs) j) (gs (frame g xs) j) := by
  rw [gs_eq_proj]
  rfl

/-- **The ratio bound.** For the greedy frame, the norms of consecutive squared lengths satisfy
`N(d_j) ≤ t N(d_{j+1})`, with `t` depending only on `K` and `ρ`. -/
theorem exists_ratio {ρ : ℝ} (hρ : 0 < ρ) : ∃ t : ℝ,
    ∀ (g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K))
    (xs : ℕ → Fin N → 𝓞 K) (k : ℕ),
    (LinearIndependent K fun i : Fin k => kvec (xs i)) → ∀ j, j + 1 < k →
    (∀ y : Fin N → 𝓞 K, kvec y ∉ wspan xs j → hgt g xs j (xs j) ≤ hgt g xs j y) →
    Balanced K ρ (hdot g xs j (xs j)) → Balanced K ρ (hdot g xs (j + 1) (xs (j + 1))) →
    mixedEmbedding.norm (hdot g xs j (xs j)) ≤
      t * mixedEmbedding.norm (hdot g xs (j + 1) (xs (j + 1))) := by
  obtain ⟨c, hc, -, happrox⟩ := exists_approx (K := K)
  obtain ⟨M, hM⟩ := exists_nat_gt (2 * c)
  have hM0 : (0 : ℝ) < M := by linarith
  have hM0' : 0 < M := by exact_mod_cast hM0
  set d := Module.finrank ℚ K
  have hd : d ≠ 0 := Module.finrank_pos.ne'
  set q := (M * c) ^ 2
  have hq : 0 ≤ q := sq_nonneg _
  refine ⟨ρ ^ 2 * (2 * q) ^ d, fun g xs k hli j hj hmin hbj hbj1 => ?_⟩
  set v := frame g xs
  have hu : ∀ i < j + 2, IsUnit (dot (gs v i) (gs v i)) :=
    fun i hi => isUnit_dot_gs_lt g xs hli i (by omega)
  set μ := coef (gs v j) (v (j + 1))
  obtain ⟨γ, α, hγ, hγα⟩ := happrox M hM0' μ
  set cs : ℕ → 𝓞 K := fun l => if l = j then α else 0
  set y := γ • xs (j + 1) - ∑ l ∈ Finset.range (j + 1), cs l • xs l
  have hsum : ∑ l ∈ Finset.range (j + 1), cs l • xs l = α • xs j := by
    simp [cs, ite_smul, Finset.sum_ite_eq']
  have hyW : kvec y ∉ wspan xs j := by
    intro h
    have h1 := wspan_mono xs (Nat.le_succ j) h
    rw [comb_mem_wspan_iff xs (j + 1) hγ] at h1
    exact kvec_not_mem_wspan xs hli hj h1
  set u := gs v (j + 1)
  set z := gs v j
  have hproj1 : proj v j (v (j + 1)) = u + μ • z := by
    calc proj v j (v (j + 1)) = (proj v j (v (j + 1)) - μ • z) + μ • z := by abel
      _ = u + μ • z := by rw [← proj_succ, ← gs_eq_proj]
  have hy : y = γ • xs (j + 1) - α • xs j := by simp only [y, hsum]
  have hgy : g (ivec y) = mixedEmbedding K (γ : K) • v (j + 1) -
      mixedEmbedding K (α : K) • v j := by
    have : ivec (γ • xs (j + 1) - α • xs j) =
        mixedEmbedding K (γ : K) • ivec (xs (j + 1)) - mixedEmbedding K (α : K) • ivec (xs j) := by
      funext i
      simp [ivec]
    rw [hy, this, map_sub, map_smul, map_smul]
    rfl
  set a := mixedEmbedding K (γ : K)
  set e := a * μ - mixedEmbedding K (α : K)
  have hp : proj v j (g (ivec y)) = a • u + e • z := by
    rw [hgy, proj_sub, proj_smul, proj_smul, hproj1, ← gs_eq_proj]
    simp only [e, smul_add, sub_smul, mul_smul]
    abel
  have huz : dot u z = 0 := dot_gs_gs v hu (by omega) (by omega) (by omega)
  have hzu : dot z u = 0 := dot_gs_gs v hu (by omega) (by omega) (by omega)
  have hdy : hdot g xs j y = star a * a * dot u u + star e * e * dot z z := by
    rw [hdot, hp, dot_add_left, dot_add_right, dot_add_right, dot_smul_left, dot_smul_left,
      dot_smul_left, dot_smul_left, dot_smul_right, dot_smul_right, dot_smul_right,
      dot_smul_right, huz, hzu]
    ring
  set B := dot z z
  set A := dot u u
  have hB : hdot g xs j (xs j) = B := hdot_self g xs j
  have hA : hdot g xs (j + 1) (xs (j + 1)) = A := hdot_self g xs (j + 1)
  rw [hB] at hbj
  rw [hA] at hbj1
  rw [hB, hA]
  have hBpos : 0 < mixedEmbedding.norm B := norm_pos_of_isUnit (hu j (by omega))
  by_contra hlt
  push_neg at hlt
  have hcM : c / M ≤ 1 / 2 := by
    rw [div_le_iff₀ hM0]
    linarith
  have hcM2 : (c / M) ^ 2 ≤ 1 / 4 := by
    have h0 : 0 ≤ c / M := div_nonneg hc.le hM0.le
    calc (c / M) ^ 2 ≤ (1 / 2) ^ 2 := pow_le_pow_left₀ h0 hcM 2
      _ = 1 / 4 := by norm_num
  have hplace : ∀ w, normAtPlace w (hdot g xs j y) ≤ (3 / 4) * normAtPlace w B := by
    intro w
    have hAw := normAtPlace_nonneg w A
    have hBw := normAtPlace_nonneg w B
    have h2 : 2 * q * normAtPlace w A ≤ normAtPlace w B := by
      rw [← pow_le_pow_iff_left₀ (by positivity) hBw hd]
      have h1 := (hbj1 w).1
      have h3 := (hbj w).2
      have h4 : ρ * (ρ * (2 * q) ^ d * mixedEmbedding.norm A) ≤ ρ * normAtPlace w B ^ d :=
        calc ρ * (ρ * (2 * q) ^ d * mixedEmbedding.norm A)
            = ρ ^ 2 * (2 * q) ^ d * mixedEmbedding.norm A := by ring
          _ ≤ mixedEmbedding.norm B := hlt.le
          _ ≤ _ := h3
      have h5 := le_of_mul_le_mul_left h4 hρ
      calc (2 * q * normAtPlace w A) ^ d = (2 * q) ^ d * normAtPlace w A ^ d := mul_pow _ _ _
        _ ≤ (2 * q) ^ d * (ρ * mixedEmbedding.norm A) :=
            mul_le_mul_of_nonneg_left h1 (by positivity)
        _ = ρ * (2 * q) ^ d * mixedEmbedding.norm A := by ring
        _ ≤ _ := h5
    have ha := (hγα w).1
    have he := (hγα w).2
    have ha2 : normAtPlace w a ^ 2 ≤ q :=
      pow_le_pow_left₀ (normAtPlace_nonneg w a) ha 2
    have he2 : normAtPlace w e ^ 2 ≤ (c / M) ^ 2 :=
      pow_le_pow_left₀ (normAtPlace_nonneg w e) he 2
    rw [hdy]
    calc normAtPlace w (star a * a * A + star e * e * B)
        ≤ normAtPlace w (star a * a * A) + normAtPlace w (star e * e * B) :=
          normAtPlace_add_le w _ _
      _ = normAtPlace w a ^ 2 * normAtPlace w A + normAtPlace w e ^ 2 * normAtPlace w B := by
          simp only [map_mul, normAtPlace_star]
          ring
      _ ≤ q * normAtPlace w A + (1 / 4) * normAtPlace w B :=
          add_le_add (mul_le_mul_of_nonneg_right ha2 hAw)
            (mul_le_mul_of_nonneg_right (he2.trans hcM2) hBw)
      _ ≤ (3 / 4) * normAtPlace w B := by linarith
  have hle := norm_le_of_forall_le (by norm_num) hplace
  have hm := hmin y hyW
  simp only [hgt] at hm
  rw [hB] at hm
  have hlt1 : ((3 : ℝ) / 4) ^ d < 1 := pow_lt_one₀ (by norm_num) (by norm_num) hd
  have : mixedEmbedding.norm B ≤ (3 / 4) ^ d * mixedEmbedding.norm B := hm.trans hle
  have := mul_lt_of_lt_one_left hBpos hlt1
  linarith

/-- Finitely many integers of `K` are at most `r` at every place. -/
theorem finite_int_le (r : ℝ) :
    {a : 𝓞 K | ∀ w : InfinitePlace K, normAtPlace w (mixedEmbedding K (a : K)) ≤ r}.Finite := by
  refine ((Embeddings.finite_of_norm_le K ℂ r).preimage
    (RingOfIntegers.coe_injective.injOn)).subset fun a ha => ⟨a.2, fun φ => ?_⟩
  have := ha (InfinitePlace.mk φ)
  rwa [normAtPlace_apply, InfinitePlace.apply] at this

theorem kvec_injective : Function.Injective (kvec (K := K) (N := N)) :=
  fun _ _ h => funext fun i => RingOfIntegers.coe_injective (congrFun h i)

theorem mem_wspan_iff (xs : ℕ → Fin N → 𝓞 K) (i : ℕ) (u : Fin N → K) :
    u ∈ wspan xs i ↔ ∃ b : ℕ → K, u = ∑ l ∈ Finset.range i, b l • kvec (xs l) := by
  constructor
  · intro h
    obtain ⟨b', hb'⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp h
    refine ⟨fun l => if hl : l < i then b' ⟨l, hl⟩ else 0, ?_⟩
    rw [← hb', ← Fin.sum_univ_eq_sum_range (fun l => (if hl : l < i then b' ⟨l, hl⟩ else 0) •
      kvec (xs l)) i]
    exact Finset.sum_congr rfl fun l _ => by simp [l.2]
  · rintro ⟨b, rfl⟩
    exact Submodule.sum_mem _ fun l hl => Submodule.smul_mem _ _
      (kvec_mem_wspan xs (Finset.mem_range.mp hl))

theorem ivec_of_kvec (xs : ℕ → Fin N → 𝓞 K) {y : Fin N → 𝓞 K} {s : Finset ℕ} {b : ℕ → K}
    (hy : kvec y = ∑ l ∈ s, b l • kvec (xs l)) :
    ivec y = ∑ l ∈ s, mixedEmbedding K (b l) • ivec (xs l) := by
  funext j
  have := congrFun hy j
  simp only [kvec, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
  simp only [ivec, this, map_sum, map_mul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

/-- For `y` in `W_{i+1}`, the `i`-th squared length of `y` is `|b_i|²` times that of `x_i`. -/
theorem hdot_of_kvec (xs : ℕ → Fin N → 𝓞 K) {i : ℕ}
    (hu : ∀ l < i, IsUnit (dot (gs (frame g xs) l) (gs (frame g xs) l)))
    {y : Fin N → 𝓞 K} {b : ℕ → K} (hy : kvec y = ∑ l ∈ Finset.range (i + 1), b l • kvec (xs l)) :
    hdot g xs i y = star (mixedEmbedding K (b i)) * mixedEmbedding K (b i) *
      dot (gs (frame g xs) i) (gs (frame g xs) i) := by
  have hg : g (ivec y) = ∑ l ∈ Finset.range (i + 1), mixedEmbedding K (b l) • frame g xs l := by
    rw [ivec_of_kvec xs hy, map_sum]
    exact Finset.sum_congr rfl fun l _ => map_smul g _ _
  rw [hdot, hg, Finset.sum_range_succ, proj_add, proj_sum_smul_v _ hu, zero_add, proj_smul,
    ← gs_eq_proj, dot_smul_left, dot_smul_right, mul_assoc]

/-- **Bounded denominators.** There is a nonzero `D` in `𝓞 K` such that, for the greedy frame,
`D ^ i y` is an integral combination of `x_0, …, x_{i-1}` for every integral `y` in `W_i`. -/
theorem exists_denom : ∃ D : 𝓞 K, D ≠ 0 ∧
    ∀ (g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K))
    (xs : ℕ → Fin N → 𝓞 K) (k : ℕ),
    (LinearIndependent K fun i : Fin k => kvec (xs i)) →
    (∀ j < k, ∀ y : Fin N → 𝓞 K, kvec y ∉ wspan xs j → hgt g xs j (xs j) ≤ hgt g xs j y) →
    ∀ i ≤ k, ∀ y : Fin N → 𝓞 K, kvec y ∈ wspan xs i →
      ∃ cs : ℕ → 𝓞 K, D ^ i • y = ∑ l ∈ Finset.range i, cs l • xs l := by
  obtain ⟨c, hc, -, happrox⟩ := exists_approx (K := K)
  obtain ⟨M, hM⟩ := exists_nat_gt c
  have hM0 : (0 : ℝ) < M := hc.trans hM
  have hM0' : 0 < M := by exact_mod_cast hM0
  have hS : {a : 𝓞 K | a ≠ 0 ∧ ∀ w : InfinitePlace K,
      normAtPlace w (mixedEmbedding K (a : K)) ≤ M * c}.Finite :=
    (finite_int_le (M * c)).subset fun a ha => ha.2
  set D := ∏ a ∈ hS.toFinset, a
  have hD : D ≠ 0 := Finset.prod_ne_zero_iff.mpr fun a ha => ((hS.mem_toFinset).mp ha).1
  set d := Module.finrank ℚ K
  have hd : d ≠ 0 := Module.finrank_pos.ne'
  refine ⟨D, hD, fun g xs k hli hmin => ?_⟩
  have hu := isUnit_dot_gs_lt g xs hli
  -- the top coefficient has denominator dividing `D`
  have htop : ∀ i < k, ∀ (y : Fin N → 𝓞 K) (b : ℕ → K),
      kvec y = ∑ l ∈ Finset.range (i + 1), b l • kvec (xs l) → ∃ β : 𝓞 K, (D : K) * b i = β := by
    intro i hi y b hy
    obtain ⟨γ, α, hγ, hγα⟩ := happrox M hM0' (mixedEmbedding K (b i))
    by_cases hb' : (γ : K) * b i - α = 0
    · have hmem : γ ∈ hS.toFinset := (hS.mem_toFinset).mpr ⟨hγ, fun w => (hγα w).1⟩
      obtain ⟨D', hD'⟩ := Finset.dvd_prod_of_mem (fun a => a) hmem
      refine ⟨D' * α, ?_⟩
      have h1 : (D : K) = (γ : K) * D' := by
        rw [show D = γ * D' from hD']
        push_cast
        ring
      rw [h1]
      push_cast
      linear_combination (D' : K) * hb'
    · exfalso
      set b'' : ℕ → K := fun l => (γ : K) * b l - if l = i then (α : K) else 0
      set y' := γ • y - α • xs i
      have hy' : kvec y' = ∑ l ∈ Finset.range (i + 1), b'' l • kvec (xs l) := by
        have : kvec y' = (γ : K) • kvec y - (α : K) • kvec (xs i) := by
          funext j
          simp [y', kvec, Algebra.smul_def]
        rw [this, hy, Finset.smul_sum]
        simp only [b'', sub_smul, Finset.sum_sub_distrib, ite_smul, zero_smul,
          Finset.sum_ite_eq', Finset.mem_range, Nat.lt_succ_self, if_true, smul_smul]
      have hb''i : b'' i = (γ : K) * b i - α := by simp [b'']
      have hy'W : kvec y' ∉ wspan xs i := by
        intro h
        apply kvec_not_mem_wspan xs hli hi
        rw [hy', Finset.sum_range_succ] at h
        have hs : ∑ l ∈ Finset.range i, b'' l • kvec (xs l) ∈ wspan xs i :=
          (mem_wspan_iff xs i _).mpr ⟨b'', rfl⟩
        rw [Submodule.add_mem_iff_right _ hs, hb''i,
          Submodule.smul_mem_iff _ hb'] at h
        exact h
      have hm := hmin i hi y' hy'W
      simp only [hgt] at hm
      rw [hdot_of_kvec g xs (fun l hl => hu l (by omega)) hy', hdot_self, map_mul,
        norm_star_mul, hb''i] at hm
      set e := mixedEmbedding K ((γ : K) * b i - α)
      have hBpos : 0 < mixedEmbedding.norm (dot (gs (frame g xs) i) (gs (frame g xs) i)) :=
        norm_pos_of_isUnit (hu i hi)
      have he : ∀ w, normAtPlace w e ≤ (c / M) * normAtPlace w 1 := by
        intro w
        rw [map_one, mul_one]
        have := (hγα w).2
        simpa [e, map_sub, map_mul] using this
      have hcM : c / M < 1 := (div_lt_one hM0).mpr hM
      have hcM0 : 0 ≤ c / M := div_nonneg hc.le hM0.le
      have hn := norm_le_of_forall_le hcM0 he
      rw [map_one, mul_one] at hn
      have hn1 : mixedEmbedding.norm e < 1 := hn.trans_lt (pow_lt_one₀ hcM0 hcM hd)
      have hn0 := mixedEmbedding.norm_nonneg e
      have h2 : mixedEmbedding.norm e ^ 2 < 1 := by nlinarith
      have := mul_lt_of_lt_one_left hBpos h2
      linarith
  -- downward induction on `i`
  intro i
  induction i with
  | zero =>
    intro _ y hy
    obtain ⟨b, hb⟩ := (mem_wspan_iff xs 0 _).mp hy
    rw [Finset.sum_range_zero] at hb
    have : y = 0 := kvec_injective (by rw [hb]; rfl)
    exact ⟨0, by simp [this]⟩
  | succ i ih =>
    intro hik y hy
    obtain ⟨b, hb⟩ := (mem_wspan_iff xs (i + 1) _).mp hy
    obtain ⟨β, hβ⟩ := htop i (by omega) y b hb
    set y₁ := D • y - β • xs i
    have hy₁ : kvec y₁ ∈ wspan xs i := by
      refine (mem_wspan_iff xs i _).mpr ⟨fun l => (D : K) * b l, ?_⟩
      have : kvec y₁ = (D : K) • kvec y - (β : K) • kvec (xs i) := by
        funext j
        simp [y₁, kvec, Algebra.smul_def]
      rw [this, hb, Finset.sum_range_succ, smul_add, ← hβ, Finset.smul_sum, smul_smul]
      simp only [smul_smul, add_sub_cancel_right]
    obtain ⟨cs, hcs⟩ := ih (by omega) y₁ hy₁
    refine ⟨fun l => if l = i then D ^ i * β else cs l, ?_⟩
    have hsum : ∑ l ∈ Finset.range i, (if l = i then D ^ i * β else cs l) • xs l =
        ∑ l ∈ Finset.range i, cs l • xs l :=
      Finset.sum_congr rfl fun l hl => by rw [if_neg (Finset.mem_range.mp hl).ne]
    rw [Finset.sum_range_succ]
    simp only [if_true]
    rw [hsum, ← hcs]
    rw [smul_sub, smul_smul, smul_smul, pow_succ]
    abel

end Frame

/-- A frame `v` of `N` vectors of `E^N` is **Siegel** with constants `ρ, t, c`: its Gram–Schmidt
squared lengths `d_j` are units balanced up to `ρ` at every place, consecutive norms satisfy
`N(d_j) ≤ t N(d_{j+1})`, and its Gram–Schmidt coefficients are at most `c` at every place. These
are the torus coordinates `d_j` and the unipotent coordinates `coef (gs v i) (v j)`. -/
def SiegelFrame (N : ℕ) (ρ t c : ℝ) (v : ℕ → Fin N → mixedSpace K) : Prop :=
  (∀ j < N, IsUnit (dot (gs v j) (gs v j)) ∧ Balanced K ρ (dot (gs v j) (gs v j))) ∧
  (∀ j, j + 1 < N → mixedEmbedding.norm (dot (gs v j) (gs v j)) ≤
      t * mixedEmbedding.norm (dot (gs v (j + 1)) (gs v (j + 1)))) ∧
  ∀ j < N, ∀ i < j, ∀ w, normAtPlace w (coef (gs v i) (v j)) ≤ c

/-- A Siegel frame over `K` is a Siegel frame for the infinite places of `K`. -/
theorem siegelFrame_iff {N : ℕ} {ρ t c : ℝ} {v : ℕ → Fin N → mixedSpace K} :
    SiegelFrame N ρ t c v ↔ (mixedPlaceNorm K).SiegelFrame N ρ t c v := Iff.rfl

theorem siegelFrame_congr {N : ℕ} {ρ t c : ℝ} {v v' : ℕ → Fin N → mixedSpace K}
    (h : ∀ i < N, v i = v' i) (hv : SiegelFrame N ρ t c v) : SiegelFrame N ρ t c v' := by
  obtain ⟨h1, h2, h3⟩ := hv
  have hg := gs_congr h
  refine ⟨fun j hj => ?_, fun j hj => ?_, fun j hj i hi w => ?_⟩
  · rw [← hg j hj]
    exact h1 j hj
  · rw [← hg j (by omega), ← hg (j + 1) hj]
    exact h2 j hj
  · rw [← hg i (hi.trans hj), ← h j hj]
    exact h3 j hj i hi w

/-- `kvec` as an `𝓞 K`-linear map. -/
noncomputable def kvecₗ (N : ℕ) : (Fin N → 𝓞 K) →ₗ[𝓞 K] (Fin N → K) where
  toFun := kvec
  map_add' x y := by
    funext i
    simp [kvec]
  map_smul' r x := by
    funext i
    simp [kvec, Algebra.smul_def]

variable (K) in
/-- The lattice `𝓞^N` in `K^N`. -/
noncomputable def intLattice (N : ℕ) : Submodule (𝓞 K) (Fin N → K) := LinearMap.range (kvecₗ N)

theorem kvec_sum_smul {N : ℕ} (y : Fin N → 𝓞 K) (xs : ℕ → Fin N → 𝓞 K) :
    kvec (∑ j : Fin N, y j • xs j) = ∑ j : Fin N, (y j : K) • kvec (xs j) := by
  funext i
  simp [kvec, Finset.sum_apply, Algebra.smul_def]

/-- `𝓞^N / m 𝓞^N` is finite for `m ≠ 0`: every class has a representative bounded at every
place, by rounding. -/
theorem finite_quot (N : ℕ) {m : 𝓞 K} (hm : m ≠ 0) :
    Finite (intLattice K N ⧸ LinearMap.range (LinearMap.lsmul (𝓞 K) (intLattice K N) m)) := by
  obtain ⟨c, hc, hround, -⟩ := exists_approx (K := K)
  set r := c * ∑ w, normAtPlace w (mixedEmbedding K (m : K))
  have hS := finite_vec_le (K := K) N r
  haveI := hS.to_subtype
  have hm' : (m : K) ≠ 0 := by exact_mod_cast hm
  refine Finite.of_surjective (fun y : {y : Fin N → 𝓞 K | ∀ i w,
      normAtPlace w (mixedEmbedding K (y i : K)) ≤ r} =>
    Submodule.Quotient.mk (⟨kvec y.1, y.1, rfl⟩ : intLattice K N)) ?_
  intro q
  obtain ⟨⟨u, y, rfl⟩, rfl⟩ := Submodule.Quotient.mk_surjective _ q
  choose α hα using fun i => hround (mixedEmbedding K ((y i : K) / m))
  set y' := y - m • α
  have hy' : ∀ i, ((y' i : 𝓞 K) : K) = m * ((y i : K) / m - α i) := by
    intro i
    simp only [y', Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    push_cast
    rw [mul_sub, mul_div_cancel₀ _ hm']
  refine ⟨⟨y', fun i w => ?_⟩, ?_⟩
  · rw [hy', map_mul, map_mul, map_sub]
    calc normAtPlace w (mixedEmbedding K (m : K)) *
          normAtPlace w (mixedEmbedding K ((y i : K) / m) - mixedEmbedding K (α i : K))
        ≤ normAtPlace w (mixedEmbedding K (m : K)) * c :=
          mul_le_mul_of_nonneg_left (hα i w) (normAtPlace_nonneg _ _)
      _ ≤ (∑ w, normAtPlace w (mixedEmbedding K (m : K))) * c :=
          mul_le_mul_of_nonneg_right (Finset.single_le_sum
            (fun w _ => normAtPlace_nonneg w _) (Finset.mem_univ w)) hc.le
      _ = r := mul_comm _ _
  · rw [Submodule.Quotient.eq]
    refine ⟨-⟨kvec α, α, rfl⟩, ?_⟩
    ext i
    simp [y', kvec, kvecₗ, Algebra.smul_def]

/-- **Reduction theory for `GL_N` over a number field.** With `E = K ⊗ ℝ`, there are constants
`t, c` and a finite set `F` of `𝓞 K`-linear automorphisms of `K^N` such that every
`g ∈ GL_N(E)` becomes Siegel after composing with some `X' ∈ F` and some `γ ∈ GL_N(𝓞 K)`:
`g ∈ S · F⁻¹ · GL_N(𝓞 K)`. Unit balancing enters as the hypothesis `UnitBalance K ρ`. -/
theorem exists_siegel_cover {N : ℕ} {ρ : ℝ} (hρ : 0 < ρ) (hb : UnitBalance K ρ) :
    ∃ t c : ℝ, ∃ F : Set ((Fin N → K) ≃ₗ[𝓞 K] (Fin N → K)), F.Finite ∧
      ∀ g : (Fin N → mixedSpace K) ≃ₗ[mixedSpace K] (Fin N → mixedSpace K),
      ∃ X' ∈ F, ∃ γ : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K),
        (intLattice K N).map (γ : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) = intLattice K N ∧
        SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => mixedEmbedding K (γ (X' (Pi.single ⟨j, h⟩ 1)) i)) else 0) := by
  obtain ⟨c, hc, hround, -⟩ := exists_approx (K := K)
  obtain ⟨t, ht⟩ := exists_ratio (K := K) (N := N) hρ
  obtain ⟨D, hD, hden⟩ := exists_denom (K := K) (N := N)
  set m := D ^ N
  have hm0 : m ≠ 0 := pow_ne_zero _ hD
  have hm0' : (m : K) ≠ 0 := by exact_mod_cast hm0
  have hminj : Function.Injective fun v : Fin N → K => m • v := by
    intro a b hab
    funext i
    have := congrFun hab i
    simp only [Pi.smul_apply, Algebra.smul_def] at this
    exact mul_left_cancel₀ hm0' this
  obtain ⟨F, hF, hFX⟩ := Submodule.exists_finite_cosets (intLattice K N) m hminj
    (finite_quot N hm0)
  refine ⟨t, c, F, hF, fun g => ?_⟩
  obtain ⟨xs, hli, hmin, hbal, hsize⟩ := exists_greedy g hρ.le hb hround N le_rfl
  have hspan : wspan xs N = ⊤ :=
    hli.span_eq_top_of_card_eq_finrank' (by simp)
  set b := Module.Basis.mk hli (by rw [← wspan, hspan])
  set XK : (Fin N → K) ≃ₗ[K] (Fin N → K) := (Pi.basisFun K (Fin N)).equiv b (Equiv.refl _)
  have hXK : ∀ j : Fin N, XK (Pi.single j 1) = kvec (xs j) := by
    intro j
    rw [← Pi.basisFun_apply K, Module.Basis.equiv_apply, Equiv.refl_apply, Module.Basis.mk_apply]
  set X : (Fin N → K) ≃ₗ[𝓞 K] (Fin N → K) := XK.restrictScalars (𝓞 K)
  have hXv : ∀ y : Fin N → 𝓞 K, X (kvec y) = kvec (∑ j : Fin N, y j • xs j) := by
    intro y
    have : kvec y = ∑ j : Fin N, (y j : K) • (Pi.single j (1 : K) : Fin N → K) := by
      funext i
      simp [kvec, Finset.sum_apply, Pi.single_apply, Algebra.smul_def]
    rw [kvec_sum_smul, this]
    show XK _ = _
    simp only [map_sum, map_smul, hXK]
  have h1 : (intLattice K N).map (X : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) ≤ intLattice K N := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    exact ⟨∑ j : Fin N, y j • xs j, (hXv y).symm⟩
  have h2 : (intLattice K N).map (LinearMap.lsmul (𝓞 K) (Fin N → K) m) ≤
      (intLattice K N).map (X : (Fin N → K) →ₗ[𝓞 K] (Fin N → K)) := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    obtain ⟨cs, hcs⟩ := hden g xs N hli hmin N le_rfl y (hspan ▸ Submodule.mem_top)
    refine ⟨kvec (fun j : Fin N => cs j), ⟨_, rfl⟩, ?_⟩
    show X (kvec _) = _
    rw [hXv]
    rw [← Fin.sum_univ_eq_sum_range (fun l => cs l • xs l)] at hcs
    rw [← hcs]
    funext i
    simp [kvec, kvecₗ, m, Algebra.smul_def]
  obtain ⟨X', hX'F, γ, hγL, hXeq⟩ := hFX X h1 h2
  refine ⟨X', hX'F, γ, hγL, ?_⟩
  have hSF : SiegelFrame N ρ t c (frame g xs) := by
    refine ⟨fun j hj => ⟨isUnit_dot_gs_lt g xs hli j hj, ?_⟩, fun j hj => ?_,
      fun j hj i hi w => hsize j hj i hi w⟩
    · rw [← hdot_self]
      exact hbal j hj
    · rw [← hdot_self, ← hdot_self]
      exact ht g xs N hli j hj (hmin j (by omega)) (hbal j (by omega)) (hbal (j + 1) hj)
  refine siegelFrame_congr (fun j hj => ?_) hSF
  rw [dif_pos hj]
  have h3 : X (Pi.single ⟨j, hj⟩ 1) = kvec (xs j) := hXK ⟨j, hj⟩
  rw [hXeq, LinearEquiv.trans_apply] at h3
  rw [h3]
  rfl

end NumberField.mixedEmbedding
