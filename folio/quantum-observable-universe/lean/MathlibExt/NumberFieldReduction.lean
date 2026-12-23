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

omit [NumberField K] in
theorem normAtPlace_sum_le {ι' : Type*} (w : InfinitePlace K) (s : Finset ι')
    (f : ι' → mixedSpace K) : normAtPlace w (∑ i ∈ s, f i) ≤ ∑ i ∈ s, normAtPlace w (f i) :=
  Finset.le_sum_of_subadditive (normAtPlace w) (map_zero _) (normAtPlace_add_le w) s f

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

end Frame

end NumberField.mixedEmbedding
