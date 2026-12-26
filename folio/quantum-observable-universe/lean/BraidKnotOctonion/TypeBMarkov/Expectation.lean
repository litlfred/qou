import BraidKnotOctonion.TypeBMarkov.Induced

/-!
# The conditional expectation `H_{n+1} → H_n`

`expect z y n` is an `H_n`-linear map on both sides, with the value `1` at `1`, `z` at the last
generator `g_n` (for `n ≥ 1`) and `y` at `t` (for `n = 0`). On the module of `Induced.lean` it is
the linear form with the coefficients `coeff`. The last coefficient, `top`, is the value at the
Jucys–Murphy element `g_n … g₁ t g₁ … g_n`; it satisfies `top (n + 1) = b top n + a z J_n`.

-- Ref: [geck-lambropoulou-2004] arXiv:math/0405508, Section 4; the existence of this map gives the
--   trace of Lambropoulou, the case `y_k = y^k` of Theorem 4.3.
-/

set_option autoImplicit false

namespace TypeBMarkov

open Finset

variable {R : Type*} [CommRing R] {P : Params R} {A : Type*} [Ring A] [Algebra R A]

/-- The value of the expectation at the Jucys–Murphy element `word s n (2 n + 1)`. -/
def top (P : Params R) (z y : R) (s : ℕ → A) : ℕ → A
  | 0 => y • 1
  | n + 1 => (P.b : R) • top P z y s n + (P.a * z) • word s n (2 * n + 1)

theorem map_top {B : Type*} [Ring B] [Algebra R B] (f : A →ₐ[R] B) (z y : R) (s : ℕ → A) (n : ℕ) :
    f (top P z y s n) = top P z y (fun i => f (s i)) n := by
  induction n with
  | zero => rw [top, top, map_smul, map_one]
  | succ n ih => rw [top, top, map_add, map_smul, map_smul, ih, map_word]

theorem top_congr {z y : R} {s s' : ℕ → A} {n : ℕ} (h : ∀ i < n, s i = s' i) :
    top P z y s n = top P z y s' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [top, top, ih fun i hi => h i (by omega), word_congr le_rfl fun i hi => h i (by omega)]

/-- The Jucys–Murphy element for `n + 1` is `g J g`. -/
theorem word_top_succ (s : ℕ → A) (n : ℕ) :
    word s (n + 1) (2 * (n + 1) + 1) = s (n + 1) * word s n (2 * n + 1) * s (n + 1) := by
  rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 1 + 1 by ring, word_succ_high s (i := n + 1) (by omega),
    word_last s n le_rfl, mul_assoc]

theorem commute_top {s : ℕ → A} (z y : R) {n : ℕ} (hs : IsFamily P {i | i < n} s) {i : ℕ}
    (hi : i < n) : s i * top P z y s n = top P z y s n * s i := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    have hs' : IsFamily P {i | i < n} s := hs.mono fun i (hi : i < n) => Nat.lt_succ_of_lt hi
    have hS : ∀ i ≤ n, i ∈ {i | i < n + 1} := fun i hi => Nat.lt_succ_of_le hi
    by_cases h : i < n
    · rw [top, mul_add, add_mul, mul_smul_comm, mul_smul_comm, smul_mul_assoc, smul_mul_assoc,
        ih hs' h, hs.mul_word_high hS (by omega) le_rfl]
    · obtain rfl : i = n := by omega
      cases i with
      | zero => simp [top, word, mul_add, add_mul]
      | succ m =>
        have h1 : s (m + 1) * top P z y s m = top P z y s m * s (m + 1) := by
          have hw : ∀ k ≤ m, s (m + 1) * top P z y s k = top P z y s k * s (m + 1) := by
            intro k
            induction k with
            | zero => intro _; simp [top]
            | succ k ihk =>
              intro hk
              have hj : ∀ j ≤ 2 * k + 1, s (m + 1) * word s k j = word s k j * s (m + 1) := by
                intro j
                induction j with
                | zero => intro _; simp [word]
                | succ j ihj =>
                  intro hj
                  have hc := hs.commute (i := m + 1) (j := k - j + (j - k)) (by omega)
                    (hS _ le_rfl) (hS _ (by omega))
                  rw [word, ← mul_assoc, hc.eq, mul_assoc, ihj (by omega), mul_assoc]
              rw [top, mul_add, add_mul, mul_smul_comm, mul_smul_comm, smul_mul_assoc,
                smul_mul_assoc, ihk (by omega), hj _ le_rfl]
          exact hw m le_rfl
        have hq : s (m + 1) * s (m + 1) = P.a • s (m + 1) + (P.b : R) • 1 :=
          hs.quad _ (hS _ le_rfl)
        have hq' : ∀ x, s (m + 1) * (s (m + 1) * x) = P.a • (s (m + 1) * x) + (P.b : R) • x :=
          hs.mul_mul_self (hS _ le_rfl)
        rw [top, word_top_succ, top]
        simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, h1, hq, hq', mul_one]
        module

/-- The coefficients of the expectation on the words. -/
def coeff (P : Params R) (z y : R) (s : ℕ → A) (n j : ℕ) : A :=
  if j = 2 * n + 1 then top P z y s n else if j = 0 then 1 else z • word s (n - 1) (j - 1)

section Coeff

variable {s : ℕ → A} (z y : R) {n : ℕ} (hs : IsFamily P {i | i < n} s)

theorem coeff_zero : coeff P z y s n 0 = 1 := by
  rw [coeff, if_neg (by omega), if_pos rfl]

theorem coeff_top : coeff P z y s n (2 * n + 1) = top P z y s n := by
  rw [coeff, if_pos rfl]

theorem coeff_succ {j : ℕ} (hj : j < 2 * n) : coeff P z y s n (j + 1) = z • word s (n - 1) j := by
  rw [coeff, if_neg (by omega), if_neg (by omega), Nat.add_sub_cancel]

theorem coeff_edge {i m : ℕ} (hi : i < n) (hm : m + i = n ∨ m = n + i) :
    coeff P z y s n (m + 1) = s i * coeff P z y s n m := by
  obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  rw [coeff_succ z y (by omega), coeff_succ z y (by omega), mul_smul_comm]
  rcases hm with hm | hm
  · rw [word_succ_low s (i := i) (by omega)]
  · rw [word_succ_high s (i := i) (by omega)]

include hs in
theorem coeff_mid {i j : ℕ} (hi : i < n) (h1 : n + 1 < j + i) (h2 : j < n + i) :
    s i * coeff P z y s n j = coeff P z y s n j * s (i - 1) := by
  obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
  rw [coeff_succ z y (by omega), mul_smul_comm, smul_mul_assoc,
    hs.mul_word_mid (n := n - 1) (fun i hi => by change i < n; omega) (by omega) (by omega)
      (by omega)]

include hs in
theorem coeff_out {i j : ℕ} (hi : i < n) (h : j + i < n ∨ n + i + 1 < j) (hj : j ≤ 2 * n + 1) :
    s i * coeff P z y s n j = coeff P z y s n j * s i := by
  have hS : ∀ i ≤ n - 1, i ∈ {i | i < n} := fun i hi => by change i < n; omega
  by_cases h0 : j = 0
  · rw [h0, coeff_zero, mul_one, one_mul]
  by_cases h1 : j = 2 * n + 1
  · rw [h1, coeff_top, commute_top z y hs hi]
  obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
  rw [coeff_succ z y (by omega), mul_smul_comm, smul_mul_assoc]
  rcases h with h | h
  · rw [hs.mul_word_low hS (by omega)]
  · rw [hs.mul_word_high hS (by omega) (by omega)]

include hs in
/-- The linear form with these coefficients is `H_n`-linear from the left. -/
theorem sum_coeff_op {i : ℕ} (hi : i < n) (f : ℕ → A) :
    ∑ j ∈ range (2 * n + 2), coeff P z y s n j * op P s n i f j =
      s i * ∑ j ∈ range (2 * n + 2), coeff P z y s n j * f j := by
  set D : ℕ → A := fun j => coeff P z y s n j * op P s n i f j - s i * (coeff P z y s n j * f j)
    with hD
  have hlow : ∀ m, (m + i = n ∨ m = n + i) → D (m + 1) = -D m := by
    intro m hm
    have hq := hs.mul_mul_self (i := i) hi (coeff P z y s n m * f (m + 1))
    simp only [hD, op_lower s f hm, op_upper s f hm, coeff_edge z y hi hm, mul_assoc, mul_add,
      mul_smul_comm, hq]
    module
  have hout : ∀ j ≤ 2 * n + 1, (∀ m, (m + i = n ∨ m = n + i) → j ≠ m ∧ j ≠ m + 1) → D j = 0 := by
    intro j hj h
    rcases position hi.le j with ⟨m, hm, h'⟩ | h' | h'
    · exact absurd h' (not_or.2 (h m hm))
    · simp only [hD]
      rw [op_mid s f h'.1 h'.2, ← mul_assoc, ← mul_assoc, coeff_mid z y hs hi h'.1 h'.2, sub_self]
    · simp only [hD]
      rw [op_out s f h', ← mul_assoc, ← mul_assoc, coeff_out z y hs hi h' hj, sub_self]
  -- the differences telescope
  have key : ∀ N ≤ 2 * n + 2, ∑ j ∈ range N, D j =
      if N + i = n + 1 ∨ N = n + i + 1 then D (N - 1) else 0 := by
    intro N
    induction N with
    | zero => intro _; rw [if_neg (by omega), sum_range_zero]
    | succ N ih =>
      intro hN
      rw [sum_range_succ, ih (by omega), Nat.add_sub_cancel]
      by_cases h1 : N + i = n ∨ N = n + i
      · rw [if_neg (show ¬(N + i = n + 1 ∨ N = n + i + 1) by omega), zero_add,
          if_pos (show N + 1 + i = n + 1 ∨ N + 1 = n + i + 1 by omega)]
      · rw [if_neg (show ¬(N + 1 + i = n + 1 ∨ N + 1 = n + i + 1) by omega)]
        by_cases h2 : N + i = n + 1 ∨ N = n + i + 1
        · rw [if_pos h2]
          obtain ⟨N, rfl⟩ : ∃ k, N = k + 1 := ⟨N - 1, by omega⟩
          rw [hlow N (by omega), Nat.add_sub_cancel, add_neg_cancel]
        · rw [if_neg h2, zero_add, hout N (by omega) fun m hm => by omega]
  have h := key (2 * n + 2) le_rfl
  rw [if_neg (by omega)] at h
  simp only [hD, sum_sub_distrib, ← mul_sum] at h
  exact sub_eq_zero.1 h

end Coeff

/-! ### The expectation -/

variable (P) in
/-- **The conditional expectation** from `H_{n+1}` to `H_n`. -/
def expect (z y : R) (n : ℕ) : H P {i | i < n + 1} →ₗ[R] H P {i | i < n} where
  toFun h := ∑ j ∈ range (2 * n + 2), coeff P z y (gen P {i | i < n}) n j *
    ext (action P n h (Pi.single 0 1)) j
  map_add' h h' := by
    rw [← sum_add_distrib]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.1 hj
    simp only [map_add, LinearMap.add_apply, ext, dif_pos this, Pi.add_apply, mul_add]
  map_smul' r h := by
    rw [RingHom.id_apply, smul_sum]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.1 hj
    simp only [map_smul, LinearMap.smul_apply, ext, dif_pos this, Pi.smul_apply, mul_smul_comm]

variable (z y : R) (n : ℕ)

theorem expect_apply (h : H P {i | i < n + 1}) : expect P z y n h =
    ∑ j ∈ range (2 * n + 2), coeff P z y (gen P {i | i < n}) n j *
      ext (action P n h (Pi.single 0 1)) j := rfl

/-- `H_n` acts on the first coordinate by the product. -/
theorem action_incl (a : H P {i | i < n}) (x : H P {i | i < n}) :
    action P n (incl P (Nat.le_succ n) a) (Pi.single 0 x) = Pi.single 0 (a * x) := by
  induction a using induction_left with
  | h1 => rw [map_one, map_one, one_mul]; rfl
  | ha a b ha hb => rw [map_add, map_add, LinearMap.add_apply, ha, hb, add_mul, Pi.single_add]
  | hr r a ha => rw [map_smul, map_smul, LinearMap.smul_apply, ha, smul_mul_assoc, Pi.single_smul]
  | hg i hi a ha =>
    have hi : i < n := hi
    rw [map_mul, map_mul, Module.End.mul_apply, ha, incl_gen _ hi, action_gen (by omega)]
    funext j
    change op P _ n i _ j = _
    have h0 : ∀ j, j ≠ 0 → ext (Pi.single 0 (a * x) : Coord (H P {i | i < n}) n) j = 0 := by
      intro j hj
      unfold ext
      split_ifs with h
      · exact Pi.single_eq_of_ne (fun e => hj (congrArg Fin.val e)) _
      · rfl
    have h1 : ext (Pi.single 0 (a * x) : Coord (H P {i | i < n}) n) 0 = a * x := by
      rw [ext, dif_pos (by omega)]
      exact Pi.single_eq_same _ _
    by_cases hj : j = 0
    · subst hj
      rw [Pi.single_eq_same, Fin.val_zero, op_out _ _ (by omega), h1, mul_assoc]
    · have hj' : (j : ℕ) ≠ 0 := fun e => hj (Fin.ext e)
      rw [Pi.single_eq_of_ne hj]
      rcases position hi.le (j : ℕ) with ⟨m, hm, h | h⟩ | h | h
      · rw [h, op_lower _ _ hm, h0 _ (by omega), smul_zero]
      · rw [h, op_upper _ _ hm, h0 _ (by omega), h0 _ (by omega), smul_zero, add_zero]
      · rw [op_mid _ _ h.1 h.2, h0 _ hj', mul_zero]
      · rw [op_out _ _ h, h0 _ hj', mul_zero]

theorem expect_mul_incl (h : H P {i | i < n + 1}) (x : H P {i | i < n}) :
    expect P z y n (h * incl P (Nat.le_succ n) x) = expect P z y n h * x := by
  have h1 : (Pi.single 0 (x * 1) : Coord (H P {i | i < n}) n) =
      fun j => (Pi.single 0 1 : Coord (H P {i | i < n}) n) j * x := by
    funext j
    by_cases hj : j = 0
    · subst hj
      rw [Pi.single_eq_same, Pi.single_eq_same, mul_one, one_mul]
    · rw [Pi.single_eq_of_ne hj, Pi.single_eq_of_ne hj, zero_mul]
  rw [expect_apply, expect_apply, map_mul, Module.End.mul_apply, action_incl, h1, action_mul,
    sum_mul]
  refine sum_congr rfl fun j hj => ?_
  have := mem_range.1 hj
  simp only [ext, dif_pos this, mul_assoc]

theorem expect_incl_mul (x : H P {i | i < n}) (h : H P {i | i < n + 1}) :
    expect P z y n (incl P (Nat.le_succ n) x * h) = x * expect P z y n h := by
  induction x using induction_left with
  | h1 => rw [map_one, one_mul, one_mul]
  | ha a b ha hb => rw [map_add, add_mul, map_add, ha, hb, add_mul]
  | hr r a ha => rw [map_smul, smul_mul_assoc, map_smul, ha, smul_mul_assoc]
  | hg i hi a ha =>
    have hi : i < n := hi
    rw [map_mul (incl P (Nat.le_succ n)), mul_assoc, mul_assoc, ← ha, incl_gen _ hi, expect_apply,
      map_mul,
      Module.End.mul_apply, action_gen (by omega), expect_apply,
      ← sum_coeff_op z y (gen_isFamily P _) hi]
    refine sum_congr rfl fun j hj => ?_
    rw [ext_act _ (by have := mem_range.1 hj; omega)]

/-- The word `j` acts on the first vector and gives the vector `j`. -/
theorem action_word {j : ℕ} (hj : j < 2 * n + 2) :
    action P n (word (gen P {i | i < n + 1}) n j) (Pi.single 0 1) = Pi.single ⟨j, hj⟩ 1 := by
  induction j with
  | zero => rw [word, map_one]; rfl
  | succ j ih =>
    rw [word, map_mul, Module.End.mul_apply, ih (by omega), action_gen (by omega)]
    have h0 : ∀ k, k ≠ j → ext (Pi.single ⟨j, by omega⟩ 1 : Coord (H P {i | i < n}) n) k = 0 := by
      intro k hk
      unfold ext
      split_ifs with h
      · exact Pi.single_eq_of_ne (fun e => hk (congrArg Fin.val e)) _
      · rfl
    have h1 : ext (Pi.single ⟨j, by omega⟩ 1 : Coord (H P {i | i < n}) n) j = 1 := by
      rw [ext, dif_pos (by omega)]
      exact Pi.single_eq_same _ _
    funext k
    change op P _ n _ _ k = _
    have hm : j + (n - j + (j - n)) = n ∨ j = n + (n - j + (j - n)) := by omega
    by_cases hk : (k : ℕ) = j + 1
    · rw [show k = ⟨j + 1, hj⟩ from Fin.ext hk, Pi.single_eq_same]
      change op P _ n _ _ (j + 1) = 1
      rw [op_upper _ _ hm, h1, h0 _ (by omega), smul_zero, add_zero]
    · rw [Pi.single_eq_of_ne fun e => hk (congrArg Fin.val e)]
      rcases position (show n - j + (j - n) ≤ n by omega) (k : ℕ) with ⟨m, hm', h | h⟩ | h | h
      · rw [h, op_lower _ _ hm', h0 _ (by omega), smul_zero]
      · rw [h, op_upper _ _ hm', h0 _ (by omega), h0 _ (by omega), smul_zero, add_zero]
      · rw [op_mid _ _ h.1 h.2, h0 _ (by omega), mul_zero]
      · rw [op_out _ _ h, h0 _ (by omega), mul_zero]

theorem expect_word {j : ℕ} (hj : j < 2 * n + 2) :
    expect P z y n (word (gen P {i | i < n + 1}) n j) = coeff P z y (gen P {i | i < n}) n j := by
  rw [expect_apply, action_word n hj, sum_eq_single j]
  · rw [ext, dif_pos hj, Pi.single_eq_same, mul_one]
  · intro k hk hne
    rw [ext, dif_pos (mem_range.1 hk), Pi.single_eq_of_ne fun e => hne (congrArg Fin.val e),
      mul_zero]
  · exact fun h => absurd (mem_range.2 hj) h

theorem expect_one : expect P z y n 1 = 1 :=
  (expect_word z y n (j := 0) (by omega)).trans (coeff_zero z y)

theorem expect_incl (x : H P {i | i < n}) : expect P z y n (incl P (Nat.le_succ n) x) = x := by
  rw [← mul_one (incl P (Nat.le_succ n) x), expect_incl_mul, expect_one, mul_one]

/-- The Markov property. -/
theorem expect_gen {n : ℕ} (hn : 1 ≤ n) : expect P z y n (gen P {i | i < n + 1} n) = z • 1 := by
  have h := expect_word (P := P) z y n (j := 1) (by omega)
  rw [show word (gen P {i | i < n + 1}) n 1 = gen P {i | i < n + 1} n by simp [word]] at h
  rw [h, coeff_succ z y (j := 0) (by omega), word]

/-- The value at the Jucys–Murphy element. -/
theorem expect_top : expect P z y n (word (gen P {i | i < n + 1}) n (2 * n + 1)) =
    top P z y (gen P {i | i < n}) n :=
  (expect_word z y n (by omega)).trans (coeff_top z y)

/-- **The structure of `H_{n+1}` over `H_n`:** the elements `x`, `x g_n x'` and `J x` generate. -/
theorem induction_top {n : ℕ} {p : H P {i | i < n + 1} → Prop} (ha : ∀ x y, p x → p y → p (x + y))
    (h1 : ∀ x, p (incl P (Nat.le_succ n) x))
    (h2 : 1 ≤ n → ∀ x x', p (incl P (Nat.le_succ n) x * gen P {i | i < n + 1} n *
      incl P (Nat.le_succ n) x'))
    (h3 : ∀ x, p (word (gen P {i | i < n + 1}) n (2 * n + 1) * incl P (Nat.le_succ n) x))
    (h : H P {i | i < n + 1}) : p h := by
  set g := gen P {i | i < n + 1} with hg
  set ι := incl P (Nat.le_succ n) with hι
  have hfam : IsFamily P {i | i < n + 1} g := gen_isFamily P _
  have hS : ∀ i ≤ n, i ∈ {i | i < n + 1} := fun i hi => Nat.lt_succ_of_le hi
  -- every element is a sum of products `word j * x`
  have h4 : ∀ f : ℕ → H P {i | i < n}, p (∑ j ∈ range (2 * n + 2), word g n j * ι (f j)) := by
    intro f
    refine sum_induction _ p ha (by have := h1 0; rwa [map_zero] at this) fun j hj => ?_
    have hj := mem_range.1 hj
    by_cases h5 : j = 2 * n + 1
    · rw [h5]
      exact h3 _
    cases j with
    | zero => rw [word, one_mul]; exact h1 _
    | succ j =>
      obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
      have h6 : word g n j = ι (word (gen P {i | i < n + 1}) n j) := by
        rw [map_word]
        exact word_congr (by omega) fun i hi => (incl_gen _ (by omega)).symm
      rw [word_last g n (by omega), h6]
      exact h2 (by omega) _ _
  suffices h7 : ∃ f : ℕ → H P {i | i < n}, h = ∑ j ∈ range (2 * n + 2), word g n j * ι (f j) by
    obtain ⟨f, rfl⟩ := h7
    exact h4 f
  induction h using induction_left with
  | h1 =>
    refine ⟨fun j => if j = 0 then 1 else 0, ?_⟩
    rw [sum_eq_single 0]
    · beta_reduce
      rw [if_pos rfl, map_one, word, mul_one]
    · intro j _ hj
      beta_reduce
      rw [if_neg hj, map_zero, mul_zero]
    · exact fun hh => absurd (mem_range.2 (by omega)) hh
  | ha x x' hx hx' =>
    obtain ⟨f, rfl⟩ := hx
    obtain ⟨f', rfl⟩ := hx'
    exact ⟨f + f', by simp only [Pi.add_apply, map_add, mul_add, sum_add_distrib]⟩
  | hr r x hx =>
    obtain ⟨f, rfl⟩ := hx
    exact ⟨r • f, by simp only [Pi.smul_apply, map_smul, mul_smul_comm, smul_sum]⟩
  | hg i hi x hx =>
    obtain ⟨f, rfl⟩ := hx
    have hi : i < n + 1 := hi
    rw [mul_sum]
    refine sum_induction _ (fun u => ∃ f : ℕ → H P {i | i < n}, u =
      ∑ j ∈ range (2 * n + 2), word g n j * ι (f j)) ?_ ⟨0, by simp⟩ fun j hj => ?_
    · rintro _ _ ⟨f, rfl⟩ ⟨f', rfl⟩
      exact ⟨f + f', by simp only [Pi.add_apply, map_add, mul_add, sum_add_distrib]⟩
    have hj := mem_range.1 hj
    have one : ∀ k < 2 * n + 2, ∀ x, ∃ f : ℕ → H P {i | i < n}, word g n k * ι x =
        ∑ j ∈ range (2 * n + 2), word g n j * ι (f j) := by
      intro k hk x
      refine ⟨fun j => if j = k then x else 0, ?_⟩
      rw [sum_eq_single k]
      · beta_reduce
        rw [if_pos rfl]
      · intro j _ hj
        beta_reduce
        rw [if_neg hj, map_zero, mul_zero]
      · exact fun hh => absurd (mem_range.2 hk) hh
    rcases position (Nat.lt_succ_iff.1 hi) j with ⟨m, hm, h | h⟩ | h | h
    · obtain ⟨f', hf'⟩ := one (m + 1) (by omega) (f j)
      refine ⟨f', ?_⟩
      rw [← hf', h, ← mul_assoc]
      rcases hm with hm | hm
      · rw [word_succ_low g hm]
      · rw [word_succ_high g hm]
    · obtain ⟨f1, hf1⟩ := one (m + 1) (by omega) (P.lin i • f j)
      obtain ⟨f2, hf2⟩ := one m (by omega) (P.const i • f j)
      refine ⟨f1 + f2, ?_⟩
      simp only [Pi.add_apply, map_add, mul_add, sum_add_distrib]
      rw [← hf1, ← hf2, h]
      have hw : word g n (m + 1) = g i * word g n m :=
        hm.elim (word_succ_low g) (word_succ_high g)
      rw [hw, mul_assoc, hfam.mul_mul_self hi, map_smul, map_smul, mul_smul_comm, mul_smul_comm,
        mul_assoc]
    · obtain ⟨f', hf'⟩ := one j hj (gen P {i | i < n} (i - 1) * f j)
      refine ⟨f', ?_⟩
      rw [← hf', ← mul_assoc, hfam.mul_word_mid hS h.1 h.2 (by omega), map_mul,
        incl_gen _ (by omega), mul_assoc]
    · obtain ⟨f', hf'⟩ := one j hj (gen P {i | i < n} i * f j)
      refine ⟨f', ?_⟩
      have h8 : g i * word g n j = word g n j * g i := by
        rcases h with h | h
        · exact hfam.mul_word_low hS h
        · exact hfam.mul_word_high hS h (by omega)
      rw [← hf', ← mul_assoc, h8, map_mul, incl_gen _ (by omega), mul_assoc]

end TypeBMarkov
