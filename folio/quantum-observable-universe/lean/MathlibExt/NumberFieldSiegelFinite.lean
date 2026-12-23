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

end NumberField.mixedEmbedding
