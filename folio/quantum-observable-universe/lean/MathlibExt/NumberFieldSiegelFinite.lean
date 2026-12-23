import MathlibExt.NumberFieldReduction

/-!
# The finiteness property of Siegel sets over a number field

Let `K` be a number field of degree `d`, `E = K ⊗ ℝ` its mixed space, and let frames `v` of
`E^N` be Siegel as in `SiegelFrame` (`MathlibExt/NumberFieldReduction.lean`). Only finitely many
integral matrices `γ` carry a Siegel frame `v` to a Siegel frame `v γ` spanning the same
`𝓞 K`-lattice: `finite_siegel_coords`. This is the number-field form of
`LatticeReduction.finite_coeff_isSiegel`.

The proof works at each infinite place `w` and compares through the norm. At `w` the squared
length of a vector splits as a sum over the Gram–Schmidt directions (`normAtPlace_dot_self_eq`),
so it bounds every projection. If `⟪gs'_k, gs_j⟫ ≠ 0`, some `v_p` with `p ≤ j` has an integral
coordinate `z ≠ 0` along some `v'_l` with `l ≥ k`; then `N(d'_k) ≲ N(d'_l) ≤ N(z)² N(d'_l)`
is at most the norm of the squared length of `v_p`, which is `≲ N(d_j)`. Balance turns this
into `|d'_k|_w ≲ |d_j|_w`, Cauchy–Schwarz at `w` bounds `⟪gs'_k, gs_j⟫` by `|d_j|_w`, and the
coordinates of `v'` in `v` follow by solving a triangular system. Every entry of `γ` is then
bounded at every place, and there are finitely many such integers.

Reference: A. Borel, *Introduction aux groupes arithmétiques*, §4 and §15.
-/

namespace NumberField.mixedEmbedding

open NumberField NumberField.InfinitePlace StarDot Finset

variable {K : Type*} [Field K] [NumberField K]

/-! ## Places -/

omit [NumberField K] in
theorem normAtPlace_dot_le {n : Type*} [Fintype n] (w : InfinitePlace K)
    (x y : n → mixedSpace K) :
    normAtPlace w (dot x y) ≤ ∑ i, normAtPlace w (x i) * normAtPlace w (y i) := by
  refine (normAtPlace_sum_le w _ _).trans (le_of_eq ?_)
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_mul, normAtPlace_star]

omit [NumberField K] in
/-- Cauchy–Schwarz at a place. -/
theorem normAtPlace_dot_sq_le {n : Type*} [Fintype n] (w : InfinitePlace K)
    (x y : n → mixedSpace K) :
    normAtPlace w (dot x y) ^ 2 ≤ normAtPlace w (dot x x) * normAtPlace w (dot y y) := by
  rw [normAtPlace_dot_self, normAtPlace_dot_self]
  calc normAtPlace w (dot x y) ^ 2 ≤ (∑ i, normAtPlace w (x i) * normAtPlace w (y i)) ^ 2 :=
        pow_le_pow_left₀ (normAtPlace_nonneg _ _) (normAtPlace_dot_le w x y) 2
    _ ≤ _ := Finset.sum_mul_sq_le_sq_mul_sq _ _ _

omit [NumberField K] in
/-- Squared lengths add at a place. -/
theorem normAtPlace_dot_self_add {n m : Type*} [Fintype n] [Fintype m] (w : InfinitePlace K)
    (x : n → mixedSpace K) (y : m → mixedSpace K) :
    normAtPlace w (dot x x + dot y y) = normAtPlace w (dot x x) + normAtPlace w (dot y y) := by
  have : dot x x + dot y y = dot (Sum.elim x y) (Sum.elim x y) := by
    simp [dot, Fintype.sum_sum_type]
  rw [this, normAtPlace_dot_self, normAtPlace_dot_self, normAtPlace_dot_self,
    Fintype.sum_sum_type]
  simp

omit [NumberField K] in
theorem sum_dot_self_eq {n : Type*} [Fintype n] (s : Finset ℕ) (z : ℕ → n → mixedSpace K) :
    ∑ i ∈ s, dot (z i) (z i) =
      dot (fun p : s × n => z p.1 p.2) (fun p : s × n => z p.1 p.2) := by
  simp only [dot, Fintype.sum_prod_type]
  exact (Finset.sum_coe_sort s fun i => ∑ j, star (z i j) * z i j).symm

omit [NumberField K] in
theorem normAtPlace_sum_dot_self {n : Type*} [Fintype n] (w : InfinitePlace K) (s : Finset ℕ)
    (z : ℕ → n → mixedSpace K) :
    normAtPlace w (∑ i ∈ s, dot (z i) (z i)) = ∑ i ∈ s, normAtPlace w (dot (z i) (z i)) := by
  rw [sum_dot_self_eq, normAtPlace_dot_self, Fintype.sum_prod_type]
  simp only [← normAtPlace_dot_self]
  exact Finset.sum_coe_sort s fun i => normAtPlace w (dot (z i) (z i))

/-! ## Frames -/

section Frame

variable {n : Type*} [Fintype n] (v : ℕ → n → mixedSpace K)

/-- The squared length splits over the Gram–Schmidt directions below `k`. -/
theorem dot_self_eq_proj_add {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i)))
    (y : n → mixedSpace K) :
    dot y y = dot (proj v k y) (proj v k y) +
      ∑ i ∈ range k, dot (coef (gs v i) y • gs v i) (coef (gs v i) y • gs v i) := by
  induction k with
  | zero => simp [proj]
  | succ k ih =>
    rw [ih fun i hi => hu i (by omega), dot_proj_proj_succ v hu, Finset.sum_range_succ,
      dot_smul_left, dot_smul_right, ← mul_assoc]
    abel

theorem normAtPlace_dot_self_eq {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i)))
    (w : InfinitePlace K) (y : n → mixedSpace K) :
    normAtPlace w (dot y y) = normAtPlace w (dot (proj v k y) (proj v k y)) +
      ∑ i ∈ range k, normAtPlace w (coef (gs v i) y) ^ 2 *
        normAtPlace w (dot (gs v i) (gs v i)) := by
  rw [dot_self_eq_proj_add v hu, sum_dot_self_eq, normAtPlace_dot_self_add,
    ← sum_dot_self_eq (range k) (fun i => coef (gs v i) y • gs v i), normAtPlace_sum_dot_self]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [dot_smul_left, dot_smul_right, ← mul_assoc, map_mul, normAtPlace_star_mul]

theorem normAtPlace_proj_le {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i)))
    (w : InfinitePlace K) (y : n → mixedSpace K) :
    normAtPlace w (dot (proj v k y) (proj v k y)) ≤ normAtPlace w (dot y y) := by
  rw [normAtPlace_dot_self_eq v hu w y]
  exact le_add_of_nonneg_right (Finset.sum_nonneg fun i _ =>
    mul_nonneg (sq_nonneg _) (normAtPlace_nonneg _ _))

/-- The squared length of a frame vector at a place. -/
theorem normAtPlace_dot_v {j : ℕ} (hu : ∀ i < j + 1, IsUnit (dot (gs v i) (gs v i)))
    (w : InfinitePlace K) :
    normAtPlace w (dot (v j) (v j)) = ∑ i ∈ range (j + 1),
      normAtPlace w (coef (gs v i) (v j)) ^ 2 * normAtPlace w (dot (gs v i) (gs v i)) := by
  rw [normAtPlace_dot_self_eq v hu w, proj_v v hu (Nat.lt_succ_self j)]
  simp [dot]

end Frame

/-! ## Siegel frames at a place -/

section Siegel

variable {N : ℕ} {ρ t c : ℝ} {v : ℕ → Fin N → mixedSpace K}

theorem SiegelFrame.isUnit (h : SiegelFrame N ρ t c v) {j : ℕ} (hj : j < N) :
    IsUnit (dot (gs v j) (gs v j)) := (h.1 j hj).1

/-- At every place, consecutive torus coordinates grow by at most `T = max 1 (ρ² t)`. -/
theorem SiegelFrame.nap_le_succ (h : SiegelFrame N ρ t c v) (hρ : 0 < ρ) (ht : 0 ≤ t) {j : ℕ}
    (hj : j + 1 < N) (w : InfinitePlace K) :
    normAtPlace w (dot (gs v j) (gs v j)) ≤
      max 1 (ρ ^ 2 * t) * normAtPlace w (dot (gs v (j + 1)) (gs v (j + 1))) := by
  set d := Module.finrank ℚ K
  have hd : d ≠ 0 := Module.finrank_pos.ne'
  set T := max 1 (ρ ^ 2 * t)
  have hT : 1 ≤ T := le_max_left _ _
  have hw := normAtPlace_nonneg w (dot (gs v (j + 1)) (gs v (j + 1)))
  rw [← pow_le_pow_iff_left₀ (normAtPlace_nonneg _ _) (by positivity) hd, mul_pow]
  have h1 := ((h.1 j (by omega)).2 w).1
  have h2 := h.2.1 j hj
  have h3 := ((h.1 (j + 1) hj).2 w).2
  have hTd : ρ ^ 2 * t ≤ T ^ d := (le_max_right _ _).trans (le_self_pow₀ hT hd)
  calc normAtPlace w (dot (gs v j) (gs v j)) ^ d
      ≤ ρ * mixedEmbedding.norm (dot (gs v j) (gs v j)) := h1
    _ ≤ ρ * (t * mixedEmbedding.norm (dot (gs v (j + 1)) (gs v (j + 1)))) :=
        mul_le_mul_of_nonneg_left h2 hρ.le
    _ ≤ ρ * (t * (ρ * normAtPlace w (dot (gs v (j + 1)) (gs v (j + 1))) ^ d)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h3 ht) hρ.le
    _ = (ρ ^ 2 * t) * normAtPlace w (dot (gs v (j + 1)) (gs v (j + 1))) ^ d := by ring
    _ ≤ T ^ d * normAtPlace w (dot (gs v (j + 1)) (gs v (j + 1))) ^ d :=
        mul_le_mul_of_nonneg_right hTd (by positivity)

theorem SiegelFrame.nap_le (h : SiegelFrame N ρ t c v) (hρ : 0 < ρ) (ht : 0 ≤ t) {i j : ℕ}
    (hij : i ≤ j) (hj : j < N) (w : InfinitePlace K) :
    normAtPlace w (dot (gs v i) (gs v i)) ≤
      max 1 (ρ ^ 2 * t) ^ N * normAtPlace w (dot (gs v j) (gs v j)) := by
  set T := max 1 (ρ ^ 2 * t)
  have hT : 1 ≤ T := le_max_left _ _
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
  have key : ∀ m, i + m < N → normAtPlace w (dot (gs v i) (gs v i)) ≤
      T ^ m * normAtPlace w (dot (gs v (i + m)) (gs v (i + m))) := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro hm
      calc normAtPlace w (dot (gs v i) (gs v i))
          ≤ T ^ m * normAtPlace w (dot (gs v (i + m)) (gs v (i + m))) := ih (by omega)
        _ ≤ T ^ m * (T * normAtPlace w (dot (gs v (i + m + 1)) (gs v (i + m + 1)))) :=
            mul_le_mul_of_nonneg_left (h.nap_le_succ hρ ht (by omega) w) (by positivity)
        _ = T ^ (m + 1) * normAtPlace w (dot (gs v (i + (m + 1))) (gs v (i + (m + 1)))) := by
            rw [pow_succ, ← add_assoc]; ring
  refine (key m hj).trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ hT (by omega)) (normAtPlace_nonneg _ _))

theorem SiegelFrame.norm_le (h : SiegelFrame N ρ t c v) {i j : ℕ} (hij : i ≤ j) (hj : j < N) :
    mixedEmbedding.norm (dot (gs v i) (gs v i)) ≤
      max t 1 ^ N * mixedEmbedding.norm (dot (gs v j) (gs v j)) := by
  set T := max t 1
  have hT : 1 ≤ T := le_max_right _ _
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
  have key : ∀ m, i + m < N → mixedEmbedding.norm (dot (gs v i) (gs v i)) ≤
      T ^ m * mixedEmbedding.norm (dot (gs v (i + m)) (gs v (i + m))) := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro hm
      have h2 := h.2.1 (i + m) (by omega)
      have h0 := mixedEmbedding.norm_nonneg (dot (gs v (i + m + 1)) (gs v (i + m + 1)))
      calc mixedEmbedding.norm (dot (gs v i) (gs v i))
          ≤ T ^ m * mixedEmbedding.norm (dot (gs v (i + m)) (gs v (i + m))) := ih (by omega)
        _ ≤ T ^ m * (T * mixedEmbedding.norm (dot (gs v (i + m + 1)) (gs v (i + m + 1)))) :=
            mul_le_mul_of_nonneg_left (h2.trans (mul_le_mul_of_nonneg_right
              (le_max_left _ _) h0)) (by positivity)
        _ = T ^ (m + 1) * mixedEmbedding.norm (dot (gs v (i + (m + 1))) (gs v (i + (m + 1)))) := by
            rw [pow_succ, ← add_assoc]; ring
  refine (key m hj).trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ hT (by omega)) (mixedEmbedding.norm_nonneg _))

/-- At every place, the squared length of a frame vector is at most a constant times its torus
coordinate. -/
theorem SiegelFrame.nap_dot_v_le (h : SiegelFrame N ρ t c v) (hρ : 0 < ρ) (ht : 0 ≤ t)
    (hc : 0 ≤ c) {j : ℕ} (hj : j < N) (w : InfinitePlace K) :
    normAtPlace w (dot (v j) (v j)) ≤
      N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N) * normAtPlace w (dot (gs v j) (gs v j)) := by
  have hu : ∀ i < j + 1, IsUnit (dot (gs v i) (gs v i)) := fun i hi => h.isUnit (by omega)
  rw [normAtPlace_dot_v v hu w]
  have hterm : ∀ i ∈ range (j + 1), normAtPlace w (coef (gs v i) (v j)) ^ 2 *
      normAtPlace w (dot (gs v i) (gs v i)) ≤
      (1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N * normAtPlace w (dot (gs v j) (gs v j)) := by
    intro i hi
    have hi' : i ≤ j := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have hμ : normAtPlace w (coef (gs v i) (v j)) ^ 2 ≤ 1 + c ^ 2 := by
      rcases hi'.lt_or_eq with hlt | rfl
      · have := h.2.2 j hj i hlt w
        have := pow_le_pow_left₀ (normAtPlace_nonneg _ _) this 2
        linarith
      · rw [coef_gs_v_self v hu, map_one]
        nlinarith
    rw [mul_assoc]
    exact mul_le_mul hμ (h.nap_le hρ ht hi' hj w) (normAtPlace_nonneg _ _) (by positivity)
  refine (Finset.sum_le_sum hterm).trans ?_
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have : ((j + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast hj
  have h0 : 0 ≤ (1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N * normAtPlace w (dot (gs v j) (gs v j)) := by
    have := normAtPlace_nonneg w (dot (gs v j) (gs v j))
    positivity
  rw [mul_assoc (N : ℝ)]
  exact mul_le_mul_of_nonneg_right this h0

end Siegel

/-! ## Comparing two Siegel frames of one lattice -/

/-- A nonzero integer of `K` has norm at least one. -/
theorem one_le_norm_int {z : 𝓞 K} (hz : z ≠ 0) :
    1 ≤ mixedEmbedding.norm (mixedEmbedding K (z : K)) := by
  rw [norm_eq_norm, ← Algebra.coe_norm_int]
  have := Int.one_le_abs (Algebra.norm_ne_zero_iff.mpr hz)
  have h2 : (1 : ℚ) ≤ |((Algebra.norm ℤ z : ℤ) : ℚ)| := by exact_mod_cast this
  exact_mod_cast h2

theorem coef_sum {n : Type*} [Fintype n] (o : n → mixedSpace K) (s : Finset ℕ)
    (f : ℕ → n → mixedSpace K) : coef o (∑ l ∈ s, f l) = ∑ l ∈ s, coef o (f l) := by
  simp only [coef, dot_sum_right, Finset.mul_sum]

/-- **Lattice lower bound.** A vector of the lattice of `v'` whose top coordinate is at `L`
has squared length of norm at least `N(d'_L)`. -/
theorem norm_gs_le_norm_dot {n : Type*} [Fintype n] (v' : ℕ → n → mixedSpace K) {L : ℕ}
    (hu : ∀ i < L + 1, IsUnit (dot (gs v' i) (gs v' i))) (z : ℕ → 𝓞 K) (hz : z L ≠ 0) :
    mixedEmbedding.norm (dot (gs v' L) (gs v' L)) ≤
      mixedEmbedding.norm (dot (∑ l ∈ range (L + 1), mixedEmbedding K (z l : K) • v' l)
        (∑ l ∈ range (L + 1), mixedEmbedding K (z l : K) • v' l)) := by
  set y := ∑ l ∈ range (L + 1), mixedEmbedding K (z l : K) • v' l with hy
  have hu' : ∀ i < L, IsUnit (dot (gs v' i) (gs v' i)) := fun i hi => hu i (by omega)
  have hP : proj v' L y = mixedEmbedding K (z L : K) • gs v' L := by
    rw [hy, Finset.sum_range_succ, proj_add, proj_sum_smul_v v' hu', zero_add, proj_smul,
      ← gs_eq_proj]
  have h1 := one_le_norm_int hz
  have h0 := mixedEmbedding.norm_nonneg (dot (gs v' L) (gs v' L))
  calc mixedEmbedding.norm (dot (gs v' L) (gs v' L))
      ≤ mixedEmbedding.norm (mixedEmbedding K (z L : K)) ^ 2 *
          mixedEmbedding.norm (dot (gs v' L) (gs v' L)) :=
        le_mul_of_one_le_left h0 (one_le_pow₀ h1)
    _ = mixedEmbedding.norm (dot (proj v' L y) (proj v' L y)) := by
        rw [hP, dot_smul_left, dot_smul_right, ← mul_assoc, map_mul, norm_star_mul]
    _ ≤ (1 : ℝ) ^ Module.finrank ℚ K * mixedEmbedding.norm (dot y y) :=
        norm_le_of_forall_le zero_le_one fun w => by
          rw [one_mul]; exact normAtPlace_proj_le v' hu' w y
    _ = _ := by rw [one_pow, one_mul]

/-- A bounded property of naturals that holds somewhere has a greatest witness. -/
theorem exists_top (P : ℕ → Prop) (N : ℕ) (h : ∃ l < N, P l) :
    ∃ L < N, P L ∧ ∀ l, L < l → l < N → ¬ P l := by
  induction N with
  | zero => obtain ⟨l, hl, -⟩ := h; omega
  | succ N ih =>
    by_cases hN : P N
    · exact ⟨N, Nat.lt_succ_self N, hN, fun l hl hl' => by omega⟩
    · obtain ⟨l, hl, hPl⟩ := h
      have hlN : l < N := by
        rcases Nat.lt_succ_iff_lt_or_eq.mp hl with h | rfl
        · exact h
        · exact absurd hPl hN
      obtain ⟨L, hLN, hPL, hmax⟩ := ih ⟨l, hlN, hPl⟩
      refine ⟨L, by omega, hPL, fun m hLm hm => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hm with h | rfl
      · exact hmax m hLm h
      · exact hN

variable (K) in
/-- The constant bounding the pairings of two Siegel frames, in `SiegelFrame.nap_dot_gs_le`. -/
noncomputable def pairConst (N : ℕ) (ρ t c : ℝ) : ℝ :=
  max 1 (ρ ^ 2 * (max t 1 ^ N * ((N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)) ^
    Module.finrank ℚ K * max t 1 ^ N)))

theorem one_le_pairConst (N : ℕ) (ρ t c : ℝ) : 1 ≤ pairConst K N ρ t c := le_max_left _ _

section Two

variable {N : ℕ} {ρ t c : ℝ} {v v' : ℕ → Fin N → mixedSpace K}

theorem dot_gs_v_of_lt (h : SiegelFrame N ρ t c v) {k l : ℕ} (hk : k < N) (hl : l < k) :
    dot (gs v k) (v l) = 0 := by
  rw [← coef_mul_dot (h.isUnit hk), coef_gs_v_of_lt v (fun m hm => h.isUnit (by omega)) hl,
    zero_mul]

/-- **Comparison of torus coordinates.** If `gs'_k` is not orthogonal to `gs_j`, then
`N(d'_k)` is at most a constant times `N(d_j)`. -/
theorem SiegelFrame.norm_le_of_dot_ne (h : SiegelFrame N ρ t c v) (h' : SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (z : ℕ → ℕ → 𝓞 K)
    (hz : ∀ p < N, v p = ∑ l ∈ range N, mixedEmbedding K (z l p : K) • v' l) {k j : ℕ}
    (hk : k < N) (hj : j < N) (hne : dot (gs v' k) (gs v j) ≠ 0) :
    mixedEmbedding.norm (dot (gs v' k) (gs v' k)) ≤
      max t 1 ^ N * ((N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)) ^ Module.finrank ℚ K *
        (max t 1 ^ N * mixedEmbedding.norm (dot (gs v j) (gs v j)))) := by
  set A := N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)
  have hA : 0 ≤ A := by positivity
  -- some `v_p`, `p ≤ j`, has a coordinate along some `v'_l`, `l ≥ k`
  have hex : ∃ p ≤ j, ∃ l, k ≤ l ∧ l < N ∧ z l p ≠ 0 := by
    by_contra hno
    push_neg at hno
    have hvp : ∀ p ≤ j, dot (gs v' k) (v p) = 0 := by
      intro p hp
      have e1 : ∑ l ∈ range k, dot (gs v' k) (mixedEmbedding K (z l p : K) • v' l) = 0 :=
        Finset.sum_eq_zero fun l hl => by
          rw [dot_smul_right, dot_gs_v_of_lt h' hk (Finset.mem_range.mp hl), mul_zero]
      have e2 : ∑ l ∈ Ico k N, dot (gs v' k) (mixedEmbedding K (z l p : K) • v' l) = 0 :=
        Finset.sum_eq_zero fun l hl => by
          rw [hno p hp l (Finset.mem_Ico.mp hl).1 (Finset.mem_Ico.mp hl).2]
          simp [dot]
      rw [hz p (by omega), dot_sum_right, ← Finset.sum_range_add_sum_Ico _ hk.le, e1, e2,
        add_zero]
    obtain ⟨b, hb⟩ := exists_sub_proj v j (v j)
    have hgs : gs v j = v j - ∑ l ∈ range j, b l • v l := by
      rw [← hb, gs_eq_proj]; abel
    apply hne
    rw [hgs, dot_sub_right, dot_sum_right, hvp j le_rfl, zero_sub, neg_eq_zero]
    exact Finset.sum_eq_zero fun l hl => by
      rw [dot_smul_right, hvp l (Finset.mem_range.mp hl).le, mul_zero]
  obtain ⟨p, hpj, l₀, hkl₀, hl₀N, hzl₀⟩ := hex
  obtain ⟨L, hLN, ⟨hkL, hzL⟩, htop'⟩ := exists_top (fun l => k ≤ l ∧ z l p ≠ 0) N
    ⟨l₀, hl₀N, hkl₀, hzl₀⟩
  have htop : ∀ l, L < l → l < N → z l p = 0 := by
    intro l hLl hlN
    by_contra hzl
    exact htop' l hLl hlN ⟨by omega, hzl⟩
  have hvp : v p = ∑ l ∈ range (L + 1), mixedEmbedding K (z l p : K) • v' l := by
    have e : ∑ l ∈ Ico (L + 1) N, mixedEmbedding K (z l p : K) • v' l = 0 :=
      Finset.sum_eq_zero fun l hl => by
        rw [htop l (by have := (Finset.mem_Ico.mp hl).1; omega) (Finset.mem_Ico.mp hl).2]
        simp
    rw [hz p (by omega), ← Finset.sum_range_add_sum_Ico _ (show L + 1 ≤ N by omega), e,
      add_zero]
  have h1 : mixedEmbedding.norm (dot (gs v' L) (gs v' L)) ≤
      mixedEmbedding.norm (dot (v p) (v p)) := by
    rw [hvp]
    exact norm_gs_le_norm_dot v' (fun i hi => h'.isUnit (by omega)) (fun l => z l p) hzL
  have h2 : mixedEmbedding.norm (dot (v p) (v p)) ≤
      A ^ Module.finrank ℚ K * mixedEmbedding.norm (dot (gs v p) (gs v p)) :=
    norm_le_of_forall_le hA fun w => h.nap_dot_v_le hρ ht hc (by omega) w
  have h3 := h.norm_le hpj hj
  have h4 := h'.norm_le hkL hLN
  have hT : 0 ≤ max t 1 ^ N := by positivity
  calc mixedEmbedding.norm (dot (gs v' k) (gs v' k))
      ≤ max t 1 ^ N * mixedEmbedding.norm (dot (gs v' L) (gs v' L)) := h4
    _ ≤ max t 1 ^ N * (A ^ Module.finrank ℚ K * mixedEmbedding.norm (dot (gs v p) (gs v p))) :=
        mul_le_mul_of_nonneg_left (h1.trans h2) hT
    _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h3 (by positivity)) hT

/-- **Pairings of two Siegel frames.** At every place, `⟪gs'_k, gs_j⟫` is at most a constant
times `|d_j|_w`. -/
theorem SiegelFrame.nap_dot_gs_le (h : SiegelFrame N ρ t c v) (h' : SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (z : ℕ → ℕ → 𝓞 K)
    (hz : ∀ p < N, v p = ∑ l ∈ range N, mixedEmbedding K (z l p : K) • v' l) {k j : ℕ}
    (hk : k < N) (hj : j < N) (w : InfinitePlace K) :
    normAtPlace w (dot (gs v' k) (gs v j)) ≤
      pairConst K N ρ t c * normAtPlace w (dot (gs v j) (gs v j)) := by
  unfold pairConst
  set C := max t 1 ^ N * ((N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)) ^
    Module.finrank ℚ K * max t 1 ^ N)
  set C' := max 1 (ρ ^ 2 * C)
  have hC' : 1 ≤ C' := le_max_left _ _
  have hdj := normAtPlace_nonneg w (dot (gs v j) (gs v j))
  by_cases hne : dot (gs v' k) (gs v j) = 0
  · rw [hne, map_zero]
    positivity
  set d := Module.finrank ℚ K
  have hd : d ≠ 0 := Module.finrank_pos.ne'
  have hN := h.norm_le_of_dot_ne h' hρ ht hc z hz hk hj hne
  have hN' : mixedEmbedding.norm (dot (gs v' k) (gs v' k)) ≤
      C * mixedEmbedding.norm (dot (gs v j) (gs v j)) := by
    refine hN.trans (le_of_eq ?_)
    simp only [C]
    ring
  -- `|d'_k|_w ≤ C' |d_j|_w`
  have hplace : normAtPlace w (dot (gs v' k) (gs v' k)) ≤ C' * normAtPlace w (dot (gs v j) (gs v j)) := by
    rw [← pow_le_pow_iff_left₀ (normAtPlace_nonneg _ _) (by positivity) hd, mul_pow]
    have h1 := ((h'.1 k hk).2 w).1
    have h3 := ((h.1 j hj).2 w).2
    have hC0 : 0 ≤ C := by simp only [C]; positivity
    have hCd : ρ ^ 2 * C ≤ C' ^ d := (le_max_right _ _).trans (le_self_pow₀ hC' hd)
    calc normAtPlace w (dot (gs v' k) (gs v' k)) ^ d
        ≤ ρ * mixedEmbedding.norm (dot (gs v' k) (gs v' k)) := h1
      _ ≤ ρ * (C * mixedEmbedding.norm (dot (gs v j) (gs v j))) :=
          mul_le_mul_of_nonneg_left hN' hρ.le
      _ ≤ ρ * (C * (ρ * normAtPlace w (dot (gs v j) (gs v j)) ^ d)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h3 hC0) hρ.le
      _ = (ρ ^ 2 * C) * normAtPlace w (dot (gs v j) (gs v j)) ^ d := by ring
      _ ≤ C' ^ d * normAtPlace w (dot (gs v j) (gs v j)) ^ d :=
          mul_le_mul_of_nonneg_right hCd (by positivity)
  -- Cauchy–Schwarz
  rw [← pow_le_pow_iff_left₀ (normAtPlace_nonneg _ _) (by positivity) two_ne_zero]
  calc normAtPlace w (dot (gs v' k) (gs v j)) ^ 2
      ≤ normAtPlace w (dot (gs v' k) (gs v' k)) * normAtPlace w (dot (gs v j) (gs v j)) :=
        normAtPlace_dot_sq_le w _ _
    _ ≤ (C' * normAtPlace w (dot (gs v j) (gs v j))) * normAtPlace w (dot (gs v j) (gs v j)) :=
        mul_le_mul_of_nonneg_right hplace hdj
    _ ≤ (C' * normAtPlace w (dot (gs v j) (gs v j))) ^ 2 := by
        have := mul_nonneg (mul_nonneg (zero_le_one.trans hC') (mul_nonneg hdj hdj))
          (sub_nonneg.mpr hC')
        nlinarith

/-- The Gram–Schmidt coefficients of `v'` along `v` are bounded at every place. -/
theorem SiegelFrame.nap_coef_le (h : SiegelFrame N ρ t c v) (h' : SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (z : ℕ → ℕ → 𝓞 K)
    (hz : ∀ p < N, v p = ∑ l ∈ range N, mixedEmbedding K (z l p : K) • v' l) {l k : ℕ}
    (hl : l < N) (hk : k < N) (w : InfinitePlace K) :
    normAtPlace w (coef (gs v l) (v' k)) ≤ (1 + N * c) * pairConst K N ρ t c := by
  set C' := pairConst K N ρ t c
  have hC' : 1 ≤ C' := one_le_pairConst N ρ t c
  set a := normAtPlace w (dot (gs v l) (gs v l))
  have ha : 0 < a := normAtPlace_pos_of_isUnit (h.isUnit hl) w
  have hpair : ∀ i < N, normAtPlace w (dot (gs v l) (gs v' i)) ≤ C' * a := by
    intro i hi
    rw [dot_swap, normAtPlace_star]
    exact h.nap_dot_gs_le h' hρ ht hc z hz hi hl w
  have hdot : normAtPlace w (dot (gs v l) (v' k)) ≤ (1 + N * c) * C' * a := by
    rw [v_eq v' k, dot_add_right, dot_sum_right]
    calc normAtPlace w (dot (gs v l) (gs v' k) +
          ∑ i ∈ range k, dot (gs v l) (coef (gs v' i) (v' k) • gs v' i))
        ≤ normAtPlace w (dot (gs v l) (gs v' k)) +
          ∑ i ∈ range k, normAtPlace w (dot (gs v l) (coef (gs v' i) (v' k) • gs v' i)) :=
          (normAtPlace_add_le w _ _).trans (add_le_add le_rfl (normAtPlace_sum_le w _ _))
      _ ≤ C' * a + ∑ i ∈ range k, c * (C' * a) := by
          refine add_le_add (hpair k hk) (Finset.sum_le_sum fun i hi => ?_)
          have hik := Finset.mem_range.mp hi
          rw [dot_smul_right, map_mul]
          exact mul_le_mul (h'.2.2 k hk i hik w) (hpair i (by omega)) (normAtPlace_nonneg _ _)
            hc
      _ = (1 + k * c) * C' * a := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
      _ ≤ (1 + N * c) * C' * a := by
          have : (k : ℝ) ≤ N := by exact_mod_cast hk.le
          have h0 : 0 ≤ C' * a := by positivity
          have := mul_nonneg (mul_nonneg (sub_nonneg.mpr this) hc) h0
          nlinarith
  have heq : normAtPlace w (coef (gs v l) (v' k)) * a = normAtPlace w (dot (gs v l) (v' k)) := by
    rw [← map_mul, coef_mul_dot (h.isUnit hl)]
  have := heq.le.trans hdot
  exact le_of_mul_le_mul_right (by linarith) ha

/-- The coordinates of `v'_k` in the frame `v` solve a triangular system. -/
theorem coef_eq_coord (h : SiegelFrame N ρ t c v) (γ : ℕ → ℕ → 𝓞 K)
    (hγ : ∀ k < N, v' k = ∑ l ∈ range N, mixedEmbedding K (γ l k : K) • v l) {l k : ℕ}
    (hl : l < N) (hk : k < N) :
    coef (gs v l) (v' k) = mixedEmbedding K (γ l k : K) +
      ∑ m ∈ Ico (l + 1) N, mixedEmbedding K (γ m k : K) * coef (gs v l) (v m) := by
  have hu : ∀ m < l + 1, IsUnit (dot (gs v m) (gs v m)) := fun m hm => h.isUnit (by omega)
  rw [hγ k hk, coef_sum, ← Finset.sum_range_add_sum_Ico _ hl.le,
    Finset.sum_eq_sum_Ico_succ_bot hl, coef_smul, coef_gs_v_self v hu, mul_one]
  have e : ∑ m ∈ range l, coef (gs v l) (mixedEmbedding K (γ m k : K) • v m) = 0 :=
    Finset.sum_eq_zero fun m hm => by
      rw [coef_smul, coef_gs_v_of_lt v (fun i hi => hu i (by omega)) (Finset.mem_range.mp hm),
        mul_zero]
  rw [e, zero_add]
  congr 1
  exact Finset.sum_congr rfl fun m _ => coef_smul _ _ _

/-- **Bounded coordinates.** Every entry of `γ` is bounded at every place. -/
theorem SiegelFrame.nap_coord_le (h : SiegelFrame N ρ t c v) (h' : SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (γ z : ℕ → ℕ → 𝓞 K)
    (hγ : ∀ k < N, v' k = ∑ l ∈ range N, mixedEmbedding K (γ l k : K) • v l)
    (hz : ∀ p < N, v p = ∑ l ∈ range N, mixedEmbedding K (z l p : K) • v' l) {l k : ℕ}
    (hl : l < N) (hk : k < N) (w : InfinitePlace K) :
    normAtPlace w (mixedEmbedding K (γ l k : K)) ≤
      (1 + N * c) * pairConst K N ρ t c * (1 + N * c) ^ N := by
  set Y := (1 + N * c) * pairConst K N ρ t c
  have hY : 0 ≤ Y := by
    have := one_le_pairConst (K := K) N ρ t c
    positivity
  set q := 1 + N * c
  have hq : 1 ≤ q := by simp only [q]; nlinarith [hc]
  have key : ∀ m l, N - m ≤ l → l < N →
      normAtPlace w (mixedEmbedding K (γ l k : K)) ≤ Y * q ^ m := by
    intro m
    induction m with
    | zero => intro l hl1 hl2; omega
    | succ m ih =>
      intro l hl1 hl2
      have hcoef := coef_eq_coord h γ hγ hl2 hk
      have hx : mixedEmbedding K (γ l k : K) = coef (gs v l) (v' k) -
          ∑ m ∈ Ico (l + 1) N, mixedEmbedding K (γ m k : K) * coef (gs v l) (v m) := by
        rw [hcoef]; ring
      have hsum : ∑ m' ∈ Ico (l + 1) N, normAtPlace w (mixedEmbedding K (γ m' k : K) *
          coef (gs v l) (v m')) ≤ ∑ m' ∈ Ico (l + 1) N, Y * q ^ m * c := by
        refine Finset.sum_le_sum fun m' hm' => ?_
        have hm'' := Finset.mem_Ico.mp hm'
        rw [map_mul]
        exact mul_le_mul (ih m' (by omega) hm''.2) (h.2.2 m' hm''.2 l (by omega) w)
          (normAtPlace_nonneg _ _) (by positivity)
      have hcard : ((Ico (l + 1) N).card : ℝ) ≤ N := by
        rw [Nat.card_Ico]; exact_mod_cast Nat.sub_le _ _
      rw [hx]
      calc normAtPlace w (coef (gs v l) (v' k) -
            ∑ m ∈ Ico (l + 1) N, mixedEmbedding K (γ m k : K) * coef (gs v l) (v m))
          ≤ normAtPlace w (coef (gs v l) (v' k)) +
            ∑ m' ∈ Ico (l + 1) N, normAtPlace w (mixedEmbedding K (γ m' k : K) *
              coef (gs v l) (v m')) := by
            rw [sub_eq_add_neg]
            refine (normAtPlace_add_le w _ _).trans (add_le_add le_rfl ?_)
            rw [normAtPlace_neg]
            exact normAtPlace_sum_le w _ _
        _ ≤ Y + ∑ m' ∈ Ico (l + 1) N, Y * q ^ m * c :=
            add_le_add (h.nap_coef_le h' hρ ht hc z hz hl2 hk w) hsum
        _ = Y + (Ico (l + 1) N).card * (Y * q ^ m * c) := by
            rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ Y * q ^ m + N * (Y * q ^ m * c) := by
            have h1 : Y ≤ Y * q ^ m := le_mul_of_one_le_right hY (one_le_pow₀ hq)
            have h2 : 0 ≤ Y * q ^ m * c := by positivity
            nlinarith
        _ = Y * q ^ (m + 1) := by simp only [q]; ring
  exact key N l (by omega) hl

/-- **Finiteness property of Siegel sets over a number field.** Only finitely many integral
matrices `γ` carry a Siegel frame `v` of `E^N` to a Siegel frame `v γ` (same constants) whose
`𝓞 K`-lattice contains that of `v`. For `γ ∈ GL_N(𝓞 K)` the last condition holds with
`z = γ⁻¹`. -/
theorem finite_siegel_coords (N : ℕ) {ρ t c : ℝ} (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) :
    {G : Fin N → Fin N → 𝓞 K | ∃ (v v' : ℕ → Fin N → mixedSpace K) (γ z : ℕ → ℕ → 𝓞 K),
      SiegelFrame N ρ t c v ∧ SiegelFrame N ρ t c v' ∧
      (∀ k < N, v' k = ∑ l ∈ range N, mixedEmbedding K (γ l k : K) • v l) ∧
      (∀ p < N, v p = ∑ l ∈ range N, mixedEmbedding K (z l p : K) • v' l) ∧
      ∀ i j : Fin N, G i j = γ i j}.Finite := by
  set B := (1 + N * c) * pairConst K N ρ t c * (1 + N * c) ^ N
  refine (Set.Finite.pi (t := fun _ : Fin N => Set.pi Set.univ fun _ : Fin N =>
    {a : 𝓞 K | ∀ w : InfinitePlace K, normAtPlace w (mixedEmbedding K (a : K)) ≤ B})
    fun _ => Set.Finite.pi fun _ => finite_int_le B).subset ?_
  rintro G ⟨v, v', γ, z, h, h', hγ, hz, hG⟩
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_setOf_eq]
  intro i j w
  rw [hG]
  exact h.nap_coord_le h' hρ ht hc γ z hγ hz i.2 j.2 w

end Two

end NumberField.mixedEmbedding
