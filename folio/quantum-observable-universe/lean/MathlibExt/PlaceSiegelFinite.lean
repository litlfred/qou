import MathlibExt.PlaceNorm

/-!
# The finiteness property of Siegel sets for a lattice ring

Let `E` be a commutative star ring with places `P` (`MathlibExt/PlaceNorm.lean`) and `A` a
*lattice ring* in `E`: a commutative ring `R` with a ring homomorphism `σ : R → E` such that
`N(σ a) ≥ 1` for `a ≠ 0` and only finitely many `a` have `|σ a|_w ≤ r` at every place. The ring
of integers of a number field in its mixed space is one, and so is every order. Fix `m` with
`σ m` a unit. Only finitely many matrices `γ` over `R` satisfy `m v' = v γ` and `m v = v' z`,
with `z` over `R`, for Siegel frames `v`, `v'` of `E^N` with the same constants:
`finite_siegel_coords`.

The proof works at each place `w` and compares through the norm. At `w` the squared length of
a vector splits as a sum over the Gram–Schmidt directions, so it bounds every projection. If
`⟪gs'_k, gs_j⟫ ≠ 0`, some `m v_p` with `p ≤ j` has a coordinate `z ≠ 0` in `R` along some `v'_l`
with `l ≥ k`; then `N(d'_k) ≲ N(d'_l) ≤ N(z)² N(d'_l)` is at most `N(m)²` times the norm of the
squared length of `v_p`, which is `≲ N(d_j)`. Balance turns this into `|d'_k|_w ≲ |d_j|_w`,
Cauchy–Schwarz at `w` bounds `⟪gs'_k, gs_j⟫` by `|d_j|_w`, and the coordinates of `m v'` in `v`
follow by solving a triangular system. Every entry of `γ` is then bounded at every place, and
there are finitely many such elements of `R`.

Reference: A. Borel, *Introduction aux groupes arithmétiques*, §4 and §15.
-/

open StarDot Finset

variable {E : Type*} [CommRing E] [StarRing E] {ι : Type*} [Fintype ι]

/-- A lattice ring for places `P` on `E`: a ring homomorphism `σ : R → E` under which nonzero
elements have norm at least one and elements bounded at every place are finitely many. -/
structure PlaceLattice (P : PlaceNorm E ι) (R : Type*) [CommRing R] where
  /-- The embedding. -/
  σ : R →+* E
  one_le_norm : ∀ a : R, a ≠ 0 → 1 ≤ P.norm (σ a)
  finite_le : ∀ r : ℝ, {a : R | ∀ w, P.nap w (σ a) ≤ r}.Finite

namespace PlaceNorm

variable {P : PlaceNorm E ι} {R : Type*} [CommRing R] {A : PlaceLattice P R}

/-! ## Siegel frames at a place -/

section Siegel

variable {N : ℕ} {ρ t c : ℝ} {v : ℕ → Fin N → E}

theorem SiegelFrame.isUnit (h : P.SiegelFrame N ρ t c v) {j : ℕ} (hj : j < N) :
    IsUnit (dot (gs v j) (gs v j)) := (h.1 j hj).1

/-- At every place, consecutive torus coordinates grow by at most `T = max 1 (ρ² t)`. -/
theorem SiegelFrame.nap_le_succ (h : P.SiegelFrame N ρ t c v) (hρ : 0 < ρ) (ht : 0 ≤ t) {j : ℕ}
    (hj : j + 1 < N) (w : ι) :
    P.nap w (dot (gs v j) (gs v j)) ≤
      max 1 (ρ ^ 2 * t) * P.nap w (dot (gs v (j + 1)) (gs v (j + 1))) := by
  set d := P.deg
  have hd : d ≠ 0 := P.deg_pos.ne'
  set T := max 1 (ρ ^ 2 * t)
  have hT : 1 ≤ T := le_max_left _ _
  have hw := P.nap_nonneg w (dot (gs v (j + 1)) (gs v (j + 1)))
  rw [← pow_le_pow_iff_left₀ (P.nap_nonneg _ _) (by positivity) hd, mul_pow]
  have h1 := ((h.1 j (by omega)).2 w).1
  have h2 := h.2.1 j hj
  have h3 := ((h.1 (j + 1) hj).2 w).2
  have hTd : ρ ^ 2 * t ≤ T ^ d := (le_max_right _ _).trans (le_self_pow₀ hT hd)
  calc P.nap w (dot (gs v j) (gs v j)) ^ d
      ≤ ρ * P.norm (dot (gs v j) (gs v j)) := h1
    _ ≤ ρ * (t * P.norm (dot (gs v (j + 1)) (gs v (j + 1)))) :=
        mul_le_mul_of_nonneg_left h2 hρ.le
    _ ≤ ρ * (t * (ρ * P.nap w (dot (gs v (j + 1)) (gs v (j + 1))) ^ d)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h3 ht) hρ.le
    _ = (ρ ^ 2 * t) * P.nap w (dot (gs v (j + 1)) (gs v (j + 1))) ^ d := by ring
    _ ≤ T ^ d * P.nap w (dot (gs v (j + 1)) (gs v (j + 1))) ^ d :=
        mul_le_mul_of_nonneg_right hTd (by positivity)

theorem SiegelFrame.nap_le (h : P.SiegelFrame N ρ t c v) (hρ : 0 < ρ) (ht : 0 ≤ t) {i j : ℕ}
    (hij : i ≤ j) (hj : j < N) (w : ι) :
    P.nap w (dot (gs v i) (gs v i)) ≤
      max 1 (ρ ^ 2 * t) ^ N * P.nap w (dot (gs v j) (gs v j)) := by
  set T := max 1 (ρ ^ 2 * t)
  have hT : 1 ≤ T := le_max_left _ _
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
  have key : ∀ m, i + m < N → P.nap w (dot (gs v i) (gs v i)) ≤
      T ^ m * P.nap w (dot (gs v (i + m)) (gs v (i + m))) := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro hm
      calc P.nap w (dot (gs v i) (gs v i))
          ≤ T ^ m * P.nap w (dot (gs v (i + m)) (gs v (i + m))) := ih (by omega)
        _ ≤ T ^ m * (T * P.nap w (dot (gs v (i + m + 1)) (gs v (i + m + 1)))) :=
            mul_le_mul_of_nonneg_left (h.nap_le_succ hρ ht (by omega) w) (by positivity)
        _ = T ^ (m + 1) * P.nap w (dot (gs v (i + (m + 1))) (gs v (i + (m + 1)))) := by
            rw [pow_succ, ← add_assoc]; ring
  refine (key m hj).trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ hT (by omega)) (P.nap_nonneg _ _))

theorem SiegelFrame.norm_le (h : P.SiegelFrame N ρ t c v) {i j : ℕ} (hij : i ≤ j) (hj : j < N) :
    P.norm (dot (gs v i) (gs v i)) ≤
      max t 1 ^ N * P.norm (dot (gs v j) (gs v j)) := by
  set T := max t 1
  have hT : 1 ≤ T := le_max_right _ _
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
  have key : ∀ m, i + m < N → P.norm (dot (gs v i) (gs v i)) ≤
      T ^ m * P.norm (dot (gs v (i + m)) (gs v (i + m))) := by
    intro m
    induction m with
    | zero => intro _; simp
    | succ m ih =>
      intro hm
      have h2 := h.2.1 (i + m) (by omega)
      have h0 := P.norm_nonneg (dot (gs v (i + m + 1)) (gs v (i + m + 1)))
      calc P.norm (dot (gs v i) (gs v i))
          ≤ T ^ m * P.norm (dot (gs v (i + m)) (gs v (i + m))) := ih (by omega)
        _ ≤ T ^ m * (T * P.norm (dot (gs v (i + m + 1)) (gs v (i + m + 1)))) :=
            mul_le_mul_of_nonneg_left (h2.trans (mul_le_mul_of_nonneg_right
              (le_max_left _ _) h0)) (by positivity)
        _ = T ^ (m + 1) * P.norm (dot (gs v (i + (m + 1))) (gs v (i + (m + 1)))) := by
            rw [pow_succ, ← add_assoc]; ring
  refine (key m hj).trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ hT (by omega)) (P.norm_nonneg _))

/-- At every place, the squared length of a frame vector is at most a constant times its torus
coordinate. -/
theorem SiegelFrame.nap_dot_v_le (h : P.SiegelFrame N ρ t c v) (hρ : 0 < ρ) (ht : 0 ≤ t)
    (hc : 0 ≤ c) {j : ℕ} (hj : j < N) (w : ι) :
    P.nap w (dot (v j) (v j)) ≤
      N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N) * P.nap w (dot (gs v j) (gs v j)) := by
  have hu : ∀ i < j + 1, IsUnit (dot (gs v i) (gs v i)) := fun i hi => h.isUnit (by omega)
  rw [P.nap_dot_v v hu w]
  have hterm : ∀ i ∈ range (j + 1), P.nap w (coef (gs v i) (v j)) ^ 2 *
      P.nap w (dot (gs v i) (gs v i)) ≤
      (1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N * P.nap w (dot (gs v j) (gs v j)) := by
    intro i hi
    have hi' : i ≤ j := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have hμ : P.nap w (coef (gs v i) (v j)) ^ 2 ≤ 1 + c ^ 2 := by
      rcases hi'.lt_or_eq with hlt | rfl
      · have := h.2.2 j hj i hlt w
        have := pow_le_pow_left₀ (P.nap_nonneg _ _) this 2
        linarith
      · rw [coef_gs_v_self v hu, map_one]
        nlinarith
    rw [mul_assoc]
    exact mul_le_mul hμ (h.nap_le hρ ht hi' hj w) (P.nap_nonneg _ _) (by positivity)
  refine (Finset.sum_le_sum hterm).trans ?_
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have : ((j + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast hj
  have h0 : 0 ≤ (1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N * P.nap w (dot (gs v j) (gs v j)) := by
    have := P.nap_nonneg w (dot (gs v j) (gs v j))
    positivity
  rw [mul_assoc (N : ℝ)]
  exact mul_le_mul_of_nonneg_right this h0

end Siegel

/-! ## Comparing two Siegel frames of one lattice -/

theorem coef_sum {n : Type} [Fintype n] (o : n → E) (s : Finset ℕ)
    (f : ℕ → n → E) : coef o (∑ l ∈ s, f l) = ∑ l ∈ s, coef o (f l) := by
  simp only [coef, dot_sum_right, Finset.mul_sum]

/-- **Lattice lower bound.** A vector of the lattice of `v'` whose top coordinate is at `L`
has squared length of norm at least `N(d'_L)`. -/
theorem norm_gs_le_norm_dot {n : Type} [Fintype n] (v' : ℕ → n → E) {L : ℕ}
    (hu : ∀ i < L + 1, IsUnit (dot (gs v' i) (gs v' i))) (z : ℕ → R) (hz : z L ≠ 0) :
    P.norm (dot (gs v' L) (gs v' L)) ≤
      P.norm (dot (∑ l ∈ range (L + 1), A.σ (z l) • v' l)
        (∑ l ∈ range (L + 1), A.σ (z l) • v' l)) := by
  set y := ∑ l ∈ range (L + 1), A.σ (z l) • v' l with hy
  have hu' : ∀ i < L, IsUnit (dot (gs v' i) (gs v' i)) := fun i hi => hu i (by omega)
  have hP : proj v' L y = A.σ (z L) • gs v' L := by
    rw [hy, Finset.sum_range_succ, proj_add, proj_sum_smul_v v' hu', zero_add, proj_smul,
      ← gs_eq_proj]
  have h1 := A.one_le_norm _ hz
  have h0 := P.norm_nonneg (dot (gs v' L) (gs v' L))
  calc P.norm (dot (gs v' L) (gs v' L))
      ≤ P.norm (A.σ (z L)) ^ 2 *
          P.norm (dot (gs v' L) (gs v' L)) :=
        le_mul_of_one_le_left h0 (one_le_pow₀ h1)
    _ = P.norm (dot (proj v' L y) (proj v' L y)) := by
        rw [hP, dot_smul_left, dot_smul_right, ← mul_assoc, map_mul, P.norm_star_mul]
    _ ≤ (1 : ℝ) ^ P.deg * P.norm (dot y y) :=
        P.norm_le_of_forall_le zero_le_one fun w => by
          rw [one_mul]; exact P.nap_proj_le v' hu' w y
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

variable (P) in
/-- The constant bounding the pairings of two Siegel frames, in `SiegelFrame.nap_dot_gs_le`. -/
noncomputable def pairConst (N : ℕ) (ρ t c M : ℝ) : ℝ :=
  max 1 (ρ ^ 2 * (max t 1 ^ N * (M * ((N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)) ^
    P.deg * max t 1 ^ N))))

variable (P) in
theorem one_le_pairConst (N : ℕ) (ρ t c M : ℝ) : 1 ≤ pairConst P N ρ t c M := le_max_left _ _

variable (P) in
/-- The squared norm of the scalar `m` of a denominator. -/
noncomputable def denomConst (e : E) : ℝ := P.norm e ^ 2

section Two

variable {N : ℕ} {ρ t c : ℝ} {v v' : ℕ → Fin N → E} {m : R}

theorem dot_gs_v_of_lt (h : P.SiegelFrame N ρ t c v) {k l : ℕ} (hk : k < N) (hl : l < k) :
    dot (gs v k) (v l) = 0 := by
  rw [← coef_mul_dot (h.isUnit hk), coef_gs_v_of_lt v (fun m hm => h.isUnit (by omega)) hl,
    zero_mul]

/-- **Comparison of torus coordinates.** If `gs'_k` is not orthogonal to `gs_j`, then
`N(d'_k)` is at most a constant times `N(d_j)`. -/
theorem SiegelFrame.norm_le_of_dot_ne (h : P.SiegelFrame N ρ t c v) (h' : P.SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (z : ℕ → ℕ → R)
    (hm : IsUnit (A.σ m))
    (hz : ∀ p < N, A.σ (m) • v p = ∑ l ∈ range N, A.σ (z l p) • v' l) {k j : ℕ}
    (hk : k < N) (hj : j < N) (hne : dot (gs v' k) (gs v j) ≠ 0) :
    P.norm (dot (gs v' k) (gs v' k)) ≤
      max t 1 ^ N * (P.denomConst (A.σ m) * ((N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)) ^
        P.deg * (max t 1 ^ N * P.norm (dot (gs v j) (gs v j))))) := by
  set A₀ := N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)
  have hA : 0 ≤ A₀ := by positivity
  -- some `v_p`, `p ≤ j`, has a coordinate along some `v'_l`, `l ≥ k`
  have hex : ∃ p ≤ j, ∃ l, k ≤ l ∧ l < N ∧ z l p ≠ 0 := by
    by_contra hno
    push_neg at hno
    have hvp : ∀ p ≤ j, dot (gs v' k) (v p) = 0 := by
      intro p hp
      have e1 : ∑ l ∈ range k, dot (gs v' k) (A.σ (z l p) • v' l) = 0 :=
        Finset.sum_eq_zero fun l hl => by
          rw [dot_smul_right, dot_gs_v_of_lt h' hk (Finset.mem_range.mp hl), mul_zero]
      have e2 : ∑ l ∈ Ico k N, dot (gs v' k) (A.σ (z l p) • v' l) = 0 :=
        Finset.sum_eq_zero fun l hl => by
          rw [hno p hp l (Finset.mem_Ico.mp hl).1 (Finset.mem_Ico.mp hl).2]
          simp [dot]
      have hm0 : A.σ (m) * dot (gs v' k) (v p) = 0 := by
        rw [← dot_smul_right, hz p (by omega), dot_sum_right,
          ← Finset.sum_range_add_sum_Ico _ hk.le, e1, e2, add_zero]
      exact (hm.mul_right_eq_zero).mp hm0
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
  have hvp : A.σ (m) • v p =
      ∑ l ∈ range (L + 1), A.σ (z l p) • v' l := by
    have e : ∑ l ∈ Ico (L + 1) N, A.σ (z l p) • v' l = 0 :=
      Finset.sum_eq_zero fun l hl => by
        rw [htop l (by have := (Finset.mem_Ico.mp hl).1; omega) (Finset.mem_Ico.mp hl).2]
        simp
    rw [hz p (by omega), ← Finset.sum_range_add_sum_Ico _ (show L + 1 ≤ N by omega), e,
      add_zero]
  have h1 : P.norm (dot (gs v' L) (gs v' L)) ≤
      P.denomConst (A.σ m) * P.norm (dot (v p) (v p)) := by
    have e : P.norm (dot (A.σ (m) • v p)
        (A.σ (m) • v p)) = P.denomConst (A.σ m) * P.norm (dot (v p) (v p)) := by
      rw [dot_smul_left, dot_smul_right, ← mul_assoc, map_mul, P.norm_star_mul, denomConst]
    rw [← e, hvp]
    exact norm_gs_le_norm_dot v' (fun i hi => h'.isUnit (by omega)) (fun l => z l p) hzL
  have h2 : P.norm (dot (v p) (v p)) ≤
      A₀ ^ P.deg * P.norm (dot (gs v p) (gs v p)) :=
    P.norm_le_of_forall_le hA fun w => h.nap_dot_v_le hρ ht hc (by omega) w
  have h3 := h.norm_le hpj hj
  have h4 := h'.norm_le hkL hLN
  have hT : 0 ≤ max t 1 ^ N := by positivity
  have hM : 0 ≤ P.denomConst (A.σ m) := by rw [denomConst]; positivity
  calc P.norm (dot (gs v' k) (gs v' k))
      ≤ max t 1 ^ N * P.norm (dot (gs v' L) (gs v' L)) := h4
    _ ≤ max t 1 ^ N * (P.denomConst (A.σ m) * (A₀ ^ P.deg *
          P.norm (dot (gs v p) (gs v p)))) :=
        mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_left h2 hM)) hT
    _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left h3 (by positivity)) hM) hT

/-- **Pairings of two Siegel frames.** At every place, `⟪gs'_k, gs_j⟫` is at most a constant
times `|d_j|_w`. -/
theorem SiegelFrame.nap_dot_gs_le (h : P.SiegelFrame N ρ t c v) (h' : P.SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (z : ℕ → ℕ → R)
    (hm : IsUnit (A.σ m))
    (hz : ∀ p < N, A.σ (m) • v p = ∑ l ∈ range N, A.σ (z l p) • v' l) {k j : ℕ}
    (hk : k < N) (hj : j < N) (w : ι) :
    P.nap w (dot (gs v' k) (gs v j)) ≤
      pairConst P N ρ t c (P.denomConst (A.σ m)) * P.nap w (dot (gs v j) (gs v j)) := by
  unfold pairConst
  have hM : 0 ≤ P.denomConst (A.σ m) := by rw [denomConst]; positivity
  set C := max t 1 ^ N * (P.denomConst (A.σ m) * ((N * ((1 + c ^ 2) * max 1 (ρ ^ 2 * t) ^ N)) ^
    P.deg * max t 1 ^ N))
  set C' := max 1 (ρ ^ 2 * C)
  have hC' : 1 ≤ C' := le_max_left _ _
  have hdj := P.nap_nonneg w (dot (gs v j) (gs v j))
  by_cases hne : dot (gs v' k) (gs v j) = 0
  · rw [hne, map_zero]
    positivity
  set d := P.deg
  have hd : d ≠ 0 := P.deg_pos.ne'
  have hN := h.norm_le_of_dot_ne h' hρ ht hc z hm hz hk hj hne
  have hN' : P.norm (dot (gs v' k) (gs v' k)) ≤
      C * P.norm (dot (gs v j) (gs v j)) := by
    refine hN.trans (le_of_eq ?_)
    simp only [C]
    ring
  -- `|d'_k|_w ≤ C' |d_j|_w`
  have hplace : P.nap w (dot (gs v' k) (gs v' k)) ≤ C' * P.nap w (dot (gs v j) (gs v j)) := by
    rw [← pow_le_pow_iff_left₀ (P.nap_nonneg _ _) (by positivity) hd, mul_pow]
    have h1 := ((h'.1 k hk).2 w).1
    have h3 := ((h.1 j hj).2 w).2
    have hC0 : 0 ≤ C := by simp only [C]; positivity
    have hCd : ρ ^ 2 * C ≤ C' ^ d := (le_max_right _ _).trans (le_self_pow₀ hC' hd)
    calc P.nap w (dot (gs v' k) (gs v' k)) ^ d
        ≤ ρ * P.norm (dot (gs v' k) (gs v' k)) := h1
      _ ≤ ρ * (C * P.norm (dot (gs v j) (gs v j))) :=
          mul_le_mul_of_nonneg_left hN' hρ.le
      _ ≤ ρ * (C * (ρ * P.nap w (dot (gs v j) (gs v j)) ^ d)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h3 hC0) hρ.le
      _ = (ρ ^ 2 * C) * P.nap w (dot (gs v j) (gs v j)) ^ d := by ring
      _ ≤ C' ^ d * P.nap w (dot (gs v j) (gs v j)) ^ d :=
          mul_le_mul_of_nonneg_right hCd (by positivity)
  -- Cauchy–Schwarz
  rw [← pow_le_pow_iff_left₀ (P.nap_nonneg _ _) (by positivity) two_ne_zero]
  calc P.nap w (dot (gs v' k) (gs v j)) ^ 2
      ≤ P.nap w (dot (gs v' k) (gs v' k)) * P.nap w (dot (gs v j) (gs v j)) :=
        P.nap_dot_sq_le w _ _
    _ ≤ (C' * P.nap w (dot (gs v j) (gs v j))) * P.nap w (dot (gs v j) (gs v j)) :=
        mul_le_mul_of_nonneg_right hplace hdj
    _ ≤ (C' * P.nap w (dot (gs v j) (gs v j))) ^ 2 := by
        have := mul_nonneg (mul_nonneg (zero_le_one.trans hC') (mul_nonneg hdj hdj))
          (sub_nonneg.mpr hC')
        nlinarith

/-- The Gram–Schmidt coefficients of `v'` along `v` are bounded at every place. -/
theorem SiegelFrame.nap_coef_le (h : P.SiegelFrame N ρ t c v) (h' : P.SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (z : ℕ → ℕ → R)
    (hm : IsUnit (A.σ m))
    (hz : ∀ p < N, A.σ (m) • v p = ∑ l ∈ range N, A.σ (z l p) • v' l) {l k : ℕ}
    (hl : l < N) (hk : k < N) (w : ι) :
    P.nap w (coef (gs v l) (v' k)) ≤ (1 + N * c) * pairConst P N ρ t c (P.denomConst (A.σ m)) := by
  set C' := pairConst P N ρ t c (P.denomConst (A.σ m))
  have hC' : 1 ≤ C' := one_le_pairConst P N ρ t c _
  set a := P.nap w (dot (gs v l) (gs v l))
  have ha : 0 < a := P.nap_pos_of_isUnit (h.isUnit hl) w
  have hpair : ∀ i < N, P.nap w (dot (gs v l) (gs v' i)) ≤ C' * a := by
    intro i hi
    rw [dot_swap, P.nap_star]
    exact h.nap_dot_gs_le h' hρ ht hc z hm hz hi hl w
  have hdot : P.nap w (dot (gs v l) (v' k)) ≤ (1 + N * c) * C' * a := by
    rw [v_eq v' k, dot_add_right, dot_sum_right]
    calc P.nap w (dot (gs v l) (gs v' k) +
          ∑ i ∈ range k, dot (gs v l) (coef (gs v' i) (v' k) • gs v' i))
        ≤ P.nap w (dot (gs v l) (gs v' k)) +
          ∑ i ∈ range k, P.nap w (dot (gs v l) (coef (gs v' i) (v' k) • gs v' i)) :=
          (P.nap_add_le w _ _).trans (add_le_add le_rfl (P.nap_sum_le w _ _))
      _ ≤ C' * a + ∑ i ∈ range k, c * (C' * a) := by
          refine add_le_add (hpair k hk) (Finset.sum_le_sum fun i hi => ?_)
          have hik := Finset.mem_range.mp hi
          rw [dot_smul_right, map_mul]
          exact mul_le_mul (h'.2.2 k hk i hik w) (hpair i (by omega)) (P.nap_nonneg _ _)
            hc
      _ = (1 + k * c) * C' * a := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
      _ ≤ (1 + N * c) * C' * a := by
          have : (k : ℝ) ≤ N := by exact_mod_cast hk.le
          have h0 : 0 ≤ C' * a := by positivity
          have := mul_nonneg (mul_nonneg (sub_nonneg.mpr this) hc) h0
          nlinarith
  have heq : P.nap w (coef (gs v l) (v' k)) * a = P.nap w (dot (gs v l) (v' k)) := by
    rw [← map_mul, coef_mul_dot (h.isUnit hl)]
  have := heq.le.trans hdot
  exact le_of_mul_le_mul_right (by linarith) ha

/-- The coordinates of `v'_k` in the frame `v` solve a triangular system. -/
theorem coef_eq_coord (h : P.SiegelFrame N ρ t c v) (γ : ℕ → ℕ → R)
    (hγ : ∀ k < N, A.σ (m) • v' k =
      ∑ l ∈ range N, A.σ (γ l k) • v l) {l k : ℕ}
    (hl : l < N) (hk : k < N) :
    coef (gs v l) (A.σ (m) • v' k) = A.σ (γ l k) +
      ∑ m ∈ Ico (l + 1) N, A.σ (γ m k) * coef (gs v l) (v m) := by
  have hu : ∀ m < l + 1, IsUnit (dot (gs v m) (gs v m)) := fun m hm => h.isUnit (by omega)
  rw [hγ k hk, coef_sum, ← Finset.sum_range_add_sum_Ico _ hl.le,
    Finset.sum_eq_sum_Ico_succ_bot hl, coef_smul, coef_gs_v_self v hu, mul_one]
  have e : ∑ m ∈ range l, coef (gs v l) (A.σ (γ m k) • v m) = 0 :=
    Finset.sum_eq_zero fun m hm => by
      rw [coef_smul, coef_gs_v_of_lt v (fun i hi => hu i (by omega)) (Finset.mem_range.mp hm),
        mul_zero]
  rw [e, zero_add]
  congr 1
  exact Finset.sum_congr rfl fun m _ => coef_smul _ _ _

/-- **Bounded coordinates.** Every entry of `γ` is bounded at every place. -/
theorem SiegelFrame.nap_coord_le (h : P.SiegelFrame N ρ t c v) (h' : P.SiegelFrame N ρ t c v')
    (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) (γ z : ℕ → ℕ → R)
    (hγ : ∀ k < N, A.σ (m) • v' k =
      ∑ l ∈ range N, A.σ (γ l k) • v l)
    (hm : IsUnit (A.σ m))
    (hz : ∀ p < N, A.σ (m) • v p = ∑ l ∈ range N, A.σ (z l p) • v' l) {l k : ℕ}
    (hl : l < N) (hk : k < N) (w : ι) :
    P.nap w (A.σ (γ l k)) ≤
      (∑ w', P.nap w' (A.σ (m))) * ((1 + N * c) *
        pairConst P N ρ t c (P.denomConst (A.σ m))) * (1 + N * c) ^ N := by
  have hμ' : P.nap w (A.σ (m)) ≤
      ∑ w', P.nap w' (A.σ (m)) :=
    Finset.single_le_sum (f := fun w' => P.nap w' (A.σ (m)))
      (fun _ _ => P.nap_nonneg _ _) (Finset.mem_univ w)
  set Y := (∑ w', P.nap w' (A.σ (m))) * ((1 + N * c) *
    pairConst P N ρ t c (P.denomConst (A.σ m)))
  have hY : 0 ≤ Y := by
    have := one_le_pairConst P N ρ t c (P.denomConst (A.σ m))
    have := (P.nap_nonneg w _).trans hμ'
    positivity
  set q := 1 + N * c
  have hq : 1 ≤ q := by simp only [q]; nlinarith [hc]
  have key : ∀ n' l, N - n' ≤ l → l < N →
      P.nap w (A.σ (γ l k)) ≤ Y * q ^ n' := by
    intro n'
    induction n' with
    | zero => intro l hl1 hl2; omega
    | succ n' ih =>
      intro l hl1 hl2
      have hcoef := coef_eq_coord h γ hγ hl2 hk
      have hcoefm' : P.nap w (coef (gs v l) (A.σ (m) • v' k)) ≤ Y := by
        rw [coef_smul, map_mul]
        have := one_le_pairConst P N ρ t c (P.denomConst (A.σ m))
        exact mul_le_mul hμ' (h.nap_coef_le h' hρ ht hc z hm hz hl2 hk w) (P.nap_nonneg _ _)
          ((P.nap_nonneg w _).trans hμ')
      have hx : A.σ (γ l k) = coef (gs v l) (A.σ (m) • v' k) -
          ∑ m ∈ Ico (l + 1) N, A.σ (γ m k) * coef (gs v l) (v m) := by
        rw [hcoef]; ring
      have hsum : ∑ m' ∈ Ico (l + 1) N, P.nap w (A.σ (γ m' k) *
          coef (gs v l) (v m')) ≤ ∑ m' ∈ Ico (l + 1) N, Y * q ^ n' * c := by
        refine Finset.sum_le_sum fun m' hm' => ?_
        have hm'' := Finset.mem_Ico.mp hm'
        rw [map_mul]
        exact mul_le_mul (ih m' (by omega) hm''.2) (h.2.2 m' hm''.2 l (by omega) w)
          (P.nap_nonneg _ _) (by positivity)
      have hcard : ((Ico (l + 1) N).card : ℝ) ≤ N := by
        rw [Nat.card_Ico]; exact_mod_cast Nat.sub_le _ _
      rw [hx]
      calc P.nap w (coef (gs v l) (A.σ (m) • v' k) -
            ∑ m ∈ Ico (l + 1) N, A.σ (γ m k) * coef (gs v l) (v m))
          ≤ P.nap w (coef (gs v l) (A.σ (m) • v' k)) +
            ∑ m' ∈ Ico (l + 1) N, P.nap w (A.σ (γ m' k) *
              coef (gs v l) (v m')) := by
            rw [sub_eq_add_neg]
            refine (P.nap_add_le w _ _).trans (add_le_add le_rfl ?_)
            rw [P.nap_neg]
            exact P.nap_sum_le w _ _
        _ ≤ Y + ∑ m' ∈ Ico (l + 1) N, Y * q ^ n' * c :=
            add_le_add hcoefm' hsum
        _ = Y + (Ico (l + 1) N).card * (Y * q ^ n' * c) := by
            rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ Y * q ^ n' + N * (Y * q ^ n' * c) := by
            have h1 : Y ≤ Y * q ^ n' := le_mul_of_one_le_right hY (one_le_pow₀ hq)
            have h2 : 0 ≤ Y * q ^ n' * c := by positivity
            nlinarith
        _ = Y * q ^ (n' + 1) := by simp only [q]; ring
  exact key N l (by omega) hl

variable (A) in
/-- The integral matrices `γ` with `m v' = v γ` for Siegel frames `v`, `v'` of `E^N` (same
constants) such that also `m v = v' z` for an integral `z`. -/
def siegelCoords (N : ℕ) (ρ t c : ℝ) (m : R) : Set (Fin N → Fin N → R) :=
  {G | ∃ (v v' : ℕ → Fin N → E) (γ z : ℕ → ℕ → R),
      P.SiegelFrame N ρ t c v ∧ P.SiegelFrame N ρ t c v' ∧
      (∀ k < N, A.σ (m) • v' k =
        ∑ l ∈ range N, A.σ (γ l k) • v l) ∧
      (∀ p < N, A.σ (m) • v p =
        ∑ l ∈ range N, A.σ (z l p) • v' l) ∧
      ∀ i j : Fin N, G i j = γ i j}

variable (A) in
/-- **Finiteness property of Siegel sets over a lattice ring, with denominators.** For
`m ∈ R` with `σ m` a unit, only finitely many integral matrices `γ` satisfy `m v' = v γ` and
`m v = v' z` for Siegel frames `v`, `v'` of `E^N` (same constants) and an integral `z`. For
`γ ∈ GL_N(R)` this holds with `m = 1` and `z = γ⁻¹`. -/
theorem finite_siegel_coords (N : ℕ) {ρ t c : ℝ} (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c)
    {m : R} (hm : IsUnit (A.σ m)) : (siegelCoords A N ρ t c m).Finite := by
  set B := (∑ w', P.nap w' (A.σ (m))) * ((1 + N * c) *
    pairConst P N ρ t c (P.denomConst (A.σ m))) * (1 + N * c) ^ N
  refine (Set.Finite.pi (t := fun _ : Fin N => Set.pi Set.univ fun _ : Fin N =>
    {a : R | ∀ w : ι, P.nap w (A.σ (a)) ≤ B})
    fun _ => Set.Finite.pi fun _ => A.finite_le B).subset ?_
  rintro G ⟨v, v', γ, z, h, h', hγ, hz, hG⟩
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_setOf_eq]
  intro i j w
  rw [hG]
  exact h.nap_coord_le h' hρ ht hc γ z hγ hm hz i.2 j.2 w

end Two
/-! ## The group form -/

section Group

variable {L : Type*} [CommRing L] [Algebra R L] (σL : L →+* E)

variable (R L) in
/-- The lattice `R^N` in `L^N`. -/
def intLattice (N : ℕ) : Submodule R (Fin N → L) :=
  LinearMap.range ((Algebra.linearMap R L).compLeft (Fin N))

theorem single_mem_intLattice {N : ℕ} (j : Fin N) :
    (Pi.single j (1 : L) : Fin N → L) ∈ intLattice R L N :=
  ⟨Pi.single j 1, by funext i; simp [Pi.single_apply]⟩

theorem alg_eq_sum {N : ℕ} (y : Fin N → R) :
    (fun i => algebraMap R L (y i)) = ∑ j : Fin N, y j • (Pi.single j (1 : L) : Fin N → L) := by
  funext i
  simp [Finset.sum_apply, Pi.single_apply, Algebra.smul_def]

theorem linearEquiv_ext_single {N : ℕ} {δ₁ δ₂ : (Fin N → L) ≃ₗ[L] (Fin N → L)}
    (h : ∀ j : Fin N, δ₁ (Pi.single j 1) = δ₂ (Pi.single j 1)) : δ₁ = δ₂ := by
  refine LinearEquiv.toLinearMap_injective (LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_)
  exact h j

theorem ev_sum_smul {N : ℕ} (hσ : ∀ a, σL (algebraMap R L a) = A.σ a) (y : Fin N → R)
    (x : Fin N → Fin N → L) :
    (fun i => σL ((∑ l, y l • x l) i)) = ∑ l, A.σ (y l) • fun i => σL (x l i) := by
  funext i
  simp [Finset.sum_apply, Algebra.smul_def, map_sum, map_mul, hσ]

theorem ev_smul {N : ℕ} (a : L) (x : Fin N → L) :
    (fun i => σL ((a • x) i)) = σL a • fun i => σL (x i) := by
  funext i
  simp [map_mul]

theorem sum_range_eq_fin {N : ℕ} (a : ℕ → E) (u : ℕ → Fin N → E) :
    ∑ l ∈ range N, a l • u l = ∑ l : Fin N, a l • u l :=
  (Fin.sum_univ_eq_sum_range (fun l => a l • u l) N).symm

variable (A) in
/-- **Finiteness property of Siegel sets, with denominators.** Let `σL : L → E` extend the
embedding of the lattice ring `R` to an `R`-algebra `L`, and let `m ∈ R` have `σ m` and its
image in `L` units. Only finitely many `L`-linear automorphisms `δ` of `L^N` with `m δ` and
`m δ⁻¹` integral move a Siegel frame `g e_j` of `GL_N(E)` to a Siegel frame `g δ e_j`. -/
theorem finite_siegel_equiv_denom (hσ : ∀ a, σL (algebraMap R L a) = A.σ a) (N : ℕ)
    {ρ t c : ℝ} (hρ : 0 < ρ) (ht : 0 ≤ t) (hc : 0 ≤ c) {m : R} (hm : IsUnit (A.σ m))
    (hmL : IsUnit (algebraMap R L m)) :
    {δ : (Fin N → L) ≃ₗ[L] (Fin N → L) |
      (∀ x ∈ intLattice R L N, algebraMap R L m • δ x ∈ intLattice R L N) ∧
      (∀ x ∈ intLattice R L N, algebraMap R L m • δ.symm x ∈ intLattice R L N) ∧
      ∃ g : (Fin N → E) ≃ₗ[E] (Fin N → E),
        P.SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => σL ((Pi.single ⟨j, h⟩ 1 : Fin N → L) i)) else 0) ∧
        P.SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => σL (δ (Pi.single ⟨j, h⟩ 1) i)) else 0)}.Finite := by
  set S := {δ : (Fin N → L) ≃ₗ[L] (Fin N → L) |
      (∀ x ∈ intLattice R L N, algebraMap R L m • δ x ∈ intLattice R L N) ∧
      (∀ x ∈ intLattice R L N, algebraMap R L m • δ.symm x ∈ intLattice R L N) ∧
      ∃ g : (Fin N → E) ≃ₗ[E] (Fin N → E),
        P.SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => σL ((Pi.single ⟨j, h⟩ 1 : Fin N → L) i)) else 0) ∧
        P.SiegelFrame N ρ t c (fun j => if h : j < N then
          g (fun i => σL (δ (Pi.single ⟨j, h⟩ 1) i)) else 0)}
  have hmem : ∀ δ : S, ∀ j : Fin N, ∃ y : Fin N → R,
      (fun i => algebraMap R L (y i)) = algebraMap R L m • δ.1 (Pi.single j 1) := by
    intro δ j
    obtain ⟨y, hy⟩ := δ.2.1 _ (single_mem_intLattice j)
    exact ⟨y, hy⟩
  have hmem' : ∀ δ : S, ∀ j : Fin N, ∃ y : Fin N → R,
      (fun i => algebraMap R L (y i)) = algebraMap R L m • δ.1.symm (Pi.single j 1) := by
    intro δ j
    obtain ⟨y, hy⟩ := δ.2.2.1 _ (single_mem_intLattice j)
    exact ⟨y, hy⟩
  choose F hF using hmem
  choose F' hF' using hmem'
  have hfin := finite_siegel_coords A N hρ ht hc hm
  haveI := hfin.to_subtype
  have hsm : σL (algebraMap R L m) = A.σ m := hσ m
  refine Set.finite_coe_iff.mp (Finite.of_injective
    (fun δ : S => (⟨fun i j => F δ j i, ?_⟩ : siegelCoords A N ρ t c m)) ?_)
  · obtain ⟨-, -, g, h1, h2⟩ := δ.2
    refine ⟨_, _, fun l k => if h : l < N ∧ k < N then F δ ⟨k, h.2⟩ ⟨l, h.1⟩ else 0,
      fun l p => if h : l < N ∧ p < N then F' δ ⟨p, h.2⟩ ⟨l, h.1⟩ else 0, h1, h2, ?_, ?_, ?_⟩
    · intro k hk
      rw [dif_pos hk, ← hsm, ← map_smul, ← ev_smul, ← hF δ ⟨k, hk⟩, alg_eq_sum,
        ev_sum_smul σL hσ, map_sum, sum_range_eq_fin]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [dif_pos (show (l : ℕ) < N ∧ k < N from ⟨l.2, hk⟩), dif_pos l.2, Fin.eta, map_smul]
    · intro p hp
      have e : algebraMap R L m • (Pi.single ⟨p, hp⟩ (1 : L) : Fin N → L) =
          ∑ l : Fin N, F' δ ⟨p, hp⟩ l • δ.1 (Pi.single l 1) := by
        rw [← δ.1.apply_symm_apply (Pi.single ⟨p, hp⟩ 1), ← map_smul, ← hF' δ ⟨p, hp⟩,
          alg_eq_sum, map_sum]
        refine Finset.sum_congr rfl fun l _ => ?_
        rw [algebra_compatible_smul L (F' δ ⟨p, hp⟩ l), map_smul, ← algebra_compatible_smul]
      rw [dif_pos hp, ← hsm, ← map_smul, ← ev_smul, e, ev_sum_smul σL hσ, map_sum,
        sum_range_eq_fin]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [dif_pos (show (l : ℕ) < N ∧ p < N from ⟨l.2, hp⟩), dif_pos l.2, Fin.eta, map_smul]
    · intro i j
      simp [i.2, j.2]
  · intro δ₁ δ₂ heq
    have hG := congrArg Subtype.val heq
    simp only at hG
    refine Subtype.ext (linearEquiv_ext_single fun j => ?_)
    have e : algebraMap R L m • δ₁.1 (Pi.single j 1) = algebraMap R L m • δ₂.1 (Pi.single j 1) := by
      rw [← hF δ₁ j, ← hF δ₂ j]
      funext i
      exact congrArg (algebraMap R L) (congrFun (congrFun hG i) j)
    have := congrArg (fun x => (hmL.unit⁻¹ : Lˣ).1 • x) e
    simp only [smul_smul, IsUnit.val_inv_mul, one_smul] at this
    exact this

end Group

end PlaceNorm
