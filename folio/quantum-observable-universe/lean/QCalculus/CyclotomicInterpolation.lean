import QCalculus.CyclotomicTwoAdic

/-!
# Which functions of the colour have a cyclotomic expansion

Let `J : ℕ → ℤ[z^{±1}]` be a function of `N ≥ 1`. Write `u_N = z^N + z^{-N}`.

**Theorem** (`exists_cyclotomic_expansion`). Suppose

1. for every `K` there is a polynomial `P` over `ℤ[z^{±1}]` and a `c` with `z^{cN} J(N) = P(z^N)` for `1 ≤ N ≤ K`
   (`Interpolates`);
2. `Φ_r` divides `J(r - N) - J(N)` for `0 < N < r` (`Symmetric`).

Then there are `a_0, a_1, … ∈ ℤ[z^{±1}]` with `J(N) = ∑_{i<N} a_i ∏_{j=1}^i (u_N - u_j)` for all `N ≥ 1`.

*Why it holds.* By (1), `J` is given by a function `F(y)` of `y = z^N`. If `F(y) = F(y⁻¹)` held, `F` would be known at the
nodes `z^{±1}, …, z^{±n}` and interpolation there would give the coefficients. The function `F` is only known through its
approximations `P`, but that is enough. At a root of unity of order `r > N` one has `y⁻¹ = z^{-N} = z^{r-N}`, so by (2)
`F(z^{-N}) - J(N)` is divisible by `Φ_r` for every large `r`. By `cyclotomic_pow_dvd` it is then divisible by every power of
every `Φ_d`, hence by any given product of factors `z^k - 1`, once `K` is large (`exists_dvd_err`). The denominators of
interpolation at the nodes `z^{±1}, …, z^{±n}` are such products.

For the coloured Jones polynomial of a knot this is the theorem of Habiro on the cyclotomic expansion.

-- Ref: [habiro2008] Habiro, "A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres", Section 6.2, formula (6.5)
-/

namespace QCalculus.CyclotomicInterpolation

open Polynomial LaurentPolynomial Finset

local notation "𝔸" => ℤ[T;T⁻¹]

theorem T_ne {a b : ℤ} (h : a ≠ b) : (T a : 𝔸) ≠ T b := fun h' =>
  h (AddMonoidAlgebra.single_left_injective one_ne_zero h')

theorem T_mul_T_neg (a : ℤ) : (T a : 𝔸) * T (-a) = 1 := by rw [← T_add]; simp

/-! ### Products of factors `z^k - 1` -/

/-- `∏_{d=1}^M Φ_d^e`. -/
noncomputable def Psi (M e : ℕ) : 𝔸 := ∏ d ∈ Icc 1 M, cyc d ^ e

/-- `x` divides some `∏_{d ≤ M} Φ_d^e`. -/
def Cyc (x : 𝔸) : Prop := ∃ M e, x ∣ Psi M e

theorem Cyc.mul {x y : 𝔸} (hx : Cyc x) (hy : Cyc y) : Cyc (x * y) := by
  obtain ⟨M, e, h⟩ := hx
  obtain ⟨M', e', h'⟩ := hy
  have mono : ∀ {M₁ M₂ e}, M₁ ≤ M₂ → Psi M₁ e ∣ Psi M₂ e := fun h =>
    prod_dvd_prod_of_subset _ _ _ (Icc_subset_Icc_right h)
  refine ⟨max M M', e + e', ?_⟩
  have h1 : Psi (max M M') (e + e') = Psi (max M M') e * Psi (max M M') e' := by
    simp only [Psi, pow_add, prod_mul_distrib]
  rw [h1]
  exact mul_dvd_mul (h.trans (mono (le_max_left _ _))) (h'.trans (mono (le_max_right _ _)))

theorem Cyc.one : Cyc 1 := ⟨0, 0, one_dvd _⟩

theorem Cyc.prod {ι : Type*} (s : Finset ι) (f : ι → 𝔸) (h : ∀ i ∈ s, Cyc (f i)) : Cyc (∏ i ∈ s, f i) :=
  prod_induction f Cyc (fun _ _ => Cyc.mul) Cyc.one h

theorem prod_divisors_cyc {k : ℕ} (hk : 0 < k) : ∏ d ∈ k.divisors, cyc d = T k - 1 := by
  have h := congrArg (toLaurent (R := ℤ)) (prod_cyclotomic_eq_X_pow_sub_one hk ℤ)
  rw [map_prod, map_sub, map_one, toLaurent_X_pow] at h
  exact h

theorem cyc_dvd {d k : ℕ} (h : d ∣ k) : cyc d ∣ T (k : ℤ) - 1 := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp
  · rw [← prod_divisors_cyc hk]; exact dvd_prod_of_mem _ (Nat.mem_divisors.2 ⟨h, hk.ne'⟩)

theorem Cyc.T_sub_one {k : ℕ} (hk : 0 < k) : Cyc (T (k : ℤ) - 1) := by
  refine ⟨k, 1, ?_⟩
  rw [← prod_divisors_cyc hk, Psi]
  simp only [pow_one]
  exact prod_dvd_prod_of_subset _ _ _ fun d hd =>
    mem_Icc.2 ⟨Nat.pos_of_mem_divisors hd, Nat.divisor_le hd⟩

theorem Cyc.of_associated {x y : 𝔸} (hy : Cyc y) (h : x ∣ y) : Cyc x := by
  obtain ⟨M, e, h'⟩ := hy; exact ⟨M, e, h.trans h'⟩

theorem Cyc.T_sub_T {a b : ℤ} (h : a ≠ b) : Cyc (T a - T b) := by
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 h.le)
    refine (Cyc.T_sub_one (k := k) (by omega)).of_associated ⟨-T (-a), ?_⟩
    have e1 : (T (k : ℤ) : 𝔸) = T b * T (-a) := by rw [← T_add, ← hk]; congr 1
    rw [e1]; linear_combination T_mul_T_neg a
  · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 h.le)
    refine (Cyc.T_sub_one (k := k) (by omega)).of_associated ⟨T (-b), ?_⟩
    have e1 : (T (k : ℤ) : 𝔸) = T a * T (-b) := by rw [← T_add, ← hk]; congr 1
    rw [e1]; linear_combination T_mul_T_neg b

/-! ### The two conditions -/

/-- `z^{cN} J(N) = P(z^N)` for `1 ≤ N ≤ K`. -/
def Data (J : ℕ → 𝔸) (K c : ℕ) (P : 𝔸[X]) : Prop :=
  ∀ N, 1 ≤ N → N ≤ K → T ((c * N : ℕ) : ℤ) * J N = P.eval (T (N : ℤ))

/-- Condition (1). -/
def Interpolates (J : ℕ → 𝔸) : Prop := ∀ K, ∃ c P, Data J K c P

/-- Condition (2). -/
def Symmetric (J : ℕ → 𝔸) : Prop := ∀ r N, 0 < N → N < r → cyc r ∣ J (r - N) - J N

/-- `z^{cN} P(z^{-N}) - J(N)`, the defect of the symmetry `y ↦ y⁻¹`. -/
noncomputable def err (J : ℕ → 𝔸) (c : ℕ) (P : 𝔸[X]) (N : ℕ) : 𝔸 :=
  T ((c * N : ℕ) : ℤ) * P.eval (T (-(N : ℤ))) - J N

variable {J : ℕ → 𝔸}

/-- A polynomial that vanishes at `z, …, z^K` is a multiple of `∏ (X - z^t)`. -/
theorem prod_dvd_of_eval (K : ℕ) {Q : 𝔸[X]} (h : ∀ N, 1 ≤ N → N ≤ K → Q.eval (T (N : ℤ)) = 0) :
    ∏ t ∈ Icc 1 K, (X - Polynomial.C (T (t : ℤ) : 𝔸)) ∣ Q := by
  induction K with
  | zero => simp
  | succ K ih =>
    obtain ⟨S, rfl⟩ := ih fun N h1 h2 => h N h1 (by omega)
    rw [← insert_Icc_right_eq_Icc_add_one (by omega : 1 ≤ K + 1), prod_insert (by simp), mul_comm]
    refine mul_dvd_mul_left _ (dvd_iff_isRoot.2 ?_)
    have h1 := h (K + 1) (by omega) le_rfl
    rw [eval_mul, mul_eq_zero, eval_prod, prod_eq_zero_iff] at h1
    rcases h1 with ⟨t, ht, h1⟩ | h1
    · rw [eval_sub, eval_X, eval_C, sub_eq_zero] at h1
      have := mem_Icc.1 ht
      exact absurd h1 (T_ne (by omega))
    · exact h1

/-- Among `K = d e` consecutive integers, `e` are multiples of `d`. -/
theorem cyc_pow_dvd_prod {d : ℕ} (hd : 0 < d) (N : ℕ) : ∀ e K : ℕ, d * e ≤ K →
    cyc d ^ e ∣ ∏ t ∈ Icc 1 K, (T (-(N : ℤ)) - T (t : ℤ) : 𝔸) := by
  have hf : ∀ K : ℕ, ∏ t ∈ Icc 1 K, (T (-(N : ℤ)) - T (t : ℤ) : 𝔸) = ∏ i ∈ range K, (T (-(N : ℤ)) - T ((i + 1 : ℕ) : ℤ)) := by
    intro K
    induction K with
    | zero => simp
    | succ K ih => rw [← insert_Icc_right_eq_Icc_add_one (by omega : 1 ≤ K + 1), prod_insert (by simp), ih, prod_range_succ, mul_comm]
  have key : ∀ e, cyc d ^ e ∣ ∏ i ∈ range (d * e), (T (-(N : ℤ)) - T ((i + 1 : ℕ) : ℤ) : 𝔸) := by
    intro e
    induction e with
    | zero => simp
    | succ e ih =>
      rw [pow_succ, Nat.mul_succ, prod_range_add]
      refine mul_dvd_mul ih ?_
      have hlt : d - 1 - (N + d * e) % d < d := by omega
      refine dvd_trans ?_ (dvd_prod_of_mem _ (mem_range.2 hlt))
      have h1 : d ∣ N + (d * e + (d - 1 - (N + d * e) % d) + 1) := by
        have h2 := Nat.div_add_mod (N + d * e) d
        have h3 := Nat.mod_lt (N + d * e) hd
        refine ⟨(N + d * e) / d + 1, ?_⟩
        rw [mul_add, mul_one]; omega
      have e1 : (T (-(N : ℤ)) - T ((d * e + (d - 1 - (N + d * e) % d) + 1 : ℕ) : ℤ) : 𝔸) =
          (T ((N + (d * e + (d - 1 - (N + d * e) % d) + 1) : ℕ) : ℤ) - 1) * -T (-(N : ℤ)) := by
        have e2 : (T ((N + (d * e + (d - 1 - (N + d * e) % d) + 1) : ℕ) : ℤ) : 𝔸) * T (-(N : ℤ)) =
            T ((d * e + (d - 1 - (N + d * e) % d) + 1 : ℕ) : ℤ) := by rw [← T_add]; congr 1; push_cast; ring
        rw [← e2]; ring
      rw [e1]; exact (cyc_dvd h1).mul_right _
  intro e K hK
  rw [hf]
  exact (key e).trans (prod_dvd_prod_of_subset _ _ _ (range_subset_range.2 hK))

theorem dvd_err_sub {d : ℕ} (hd : 0 < d) {e K K' c c' : ℕ} {P P' : 𝔸[X]} (h : Data J K c P) (h' : Data J K' c' P')
    (hK : d * e ≤ K) (hKK : K ≤ K') (N : ℕ) : cyc d ^ e ∣ err J c P N - err J c' P' N := by
  have h1 : ∏ t ∈ Icc 1 K, (X - Polynomial.C (T (t : ℤ) : 𝔸)) ∣ X ^ c' * P - X ^ c * P' := by
    refine prod_dvd_of_eval K fun M h1 h2 => ?_
    rw [eval_sub, eval_mul, eval_mul, eval_pow, eval_pow, eval_X, ← h M h1 h2, ← h' M h1 (h2.trans hKK), T_pow, T_pow]
    push_cast; ring
  obtain ⟨S, hS⟩ := h1
  have h2 := congrArg (Polynomial.eval (T (-(N : ℤ)) : 𝔸)) hS
  simp only [eval_sub, eval_mul, eval_pow, eval_X, eval_prod, eval_C] at h2
  have h3 : err J c P N - err J c' P' N = T (((c + c') * N : ℕ) : ℤ) *
      (T (-(N : ℤ)) ^ c' * P.eval (T (-(N : ℤ))) - T (-(N : ℤ)) ^ c * P'.eval (T (-(N : ℤ)))) := by
    have e1 : (T (((c + c') * N : ℕ) : ℤ) : 𝔸) * T (-(N : ℤ)) ^ c' = T ((c * N : ℕ) : ℤ) := by
      rw [T_pow, ← T_add]; congr 1; push_cast; ring
    have e2 : (T (((c + c') * N : ℕ) : ℤ) : 𝔸) * T (-(N : ℤ)) ^ c = T ((c' * N : ℕ) : ℤ) := by
      rw [T_pow, ← T_add]; congr 1; push_cast; ring
    rw [err, err, ← e1, ← e2]; ring
  rw [h3, h2]
  exact ((cyc_pow_dvd_prod hd N e K hK).mul_right _).mul_left _

theorem cyc_dvd_err (hs : Symmetric J) {K c : ℕ} {P : 𝔸[X]} (h : Data J K c P) {r N : ℕ} (hN : 0 < N) (hr : N < r)
    (hK : r ≤ K) : cyc r ∣ err J c P N := by
  have h0 := cyc_dvd (dvd_refl r)
  have h1 : cyc r ∣ T ((r - N : ℕ) : ℤ) - T (-(N : ℤ)) := by
    have : (T ((r - N : ℕ) : ℤ) - T (-(N : ℤ)) : 𝔸) = (T (r : ℤ) - 1) * T (-(N : ℤ)) := by
      rw [sub_mul, one_mul, ← T_add]; congr 2; omega
    rw [this]; exact h0.mul_right _
  have h2 := h1.trans (sub_dvd_eval_sub _ _ P)
  rw [← h (r - N) (by omega) (by omega)] at h2
  have h3 : cyc r ∣ T ((c * r : ℕ) : ℤ) - 1 := cyc_dvd (Dvd.intro_left c rfl)
  have h4 : (T ((c * N : ℕ) : ℤ) : 𝔸) * T ((c * (r - N) : ℕ) : ℤ) = T ((c * r : ℕ) : ℤ) := by
    rw [← T_add]; congr 1; push_cast [Nat.cast_sub hr.le]; ring
  have e : err J c P N = J (r - N) - J N + (T ((c * r : ℕ) : ℤ) - 1) * J (r - N) -
      T ((c * N : ℕ) : ℤ) * (T ((c * (r - N) : ℕ) : ℤ) * J (r - N) - P.eval (T (-(N : ℤ)))) := by
    rw [err, ← h4]; ring
  rw [e]
  exact dvd_sub (dvd_add (hs r N hN hr) (h3.mul_right _)) (h2.mul_left _)

/-- **The defect is divisible by any product of factors `z^k - 1`, once `K` is large.** -/
theorem exists_dvd_err (hi : Interpolates J) (hs : Symmetric J) {G : 𝔸} (hG : Cyc G) {N : ℕ} (hN : 0 < N) :
    ∃ K₀, ∀ K ≥ K₀, ∀ c P, Data J K c P → G ∣ err J c P N := by
  obtain ⟨M, e, h⟩ := hG
  refine ⟨M * e, fun K hK c P hP => h.trans ?_⟩
  refine prod_cyc_pow_dvd _ id (fun d hd => (mem_Icc.1 hd).1) Function.injective_id.injOn e fun d hd => ?_
  obtain ⟨hd1, hd2⟩ := mem_Icc.1 hd
  refine cyclotomic_pow_dvd hd1 e N fun L => ?_
  obtain ⟨c', P', hP'⟩ := hi (max K (d * 2 ^ (N + 1 + L)))
  refine ⟨err J c' P' N, dvd_err_sub hd1 hP hP' ((Nat.mul_le_mul_right e hd2).trans hK) (le_max_left _ _) N,
    fun a ha => cyc_dvd_err hs hP' hN ?_ (le_max_of_le_right ?_)⟩
  · calc N < 2 ^ N := Nat.lt_two_pow_self
      _ ≤ 2 ^ (N + 1 + a) := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ ≤ d * 2 ^ (N + 1 + a) := Nat.le_mul_of_pos_left _ hd1
  · exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) (by have := mem_range.1 ha; omega))

/-! ### Interpolation up to a multiple -/

/-- Newton interpolation at distinct powers of `z`, with a denominator `D` that does not depend on the polynomial. -/
theorem interpolation (b : 𝔸) : ∀ l : List ℤ, l.Nodup → ∃ D, Cyc D ∧ D ≠ 0 ∧ ∀ (G : 𝔸) (P : 𝔸[X]),
    (∀ s ∈ l, D * G ∣ P.eval (T s)) → ∃ Q, G ∣ P.eval b - (l.map fun s => b - T s).prod * Q
  | [], _ => ⟨1, Cyc.one, one_ne_zero, fun G P _ => ⟨P.eval b, by simp⟩⟩
  | s :: l, hl => by
    obtain ⟨hs, hl⟩ := List.nodup_cons.1 hl
    obtain ⟨D, hD, hD0, ih⟩ := interpolation b l hl
    have hne : ∀ t ∈ l.toFinset, t ≠ s := fun t ht h => hs (h ▸ List.mem_toFinset.1 ht)
    refine ⟨D * ∏ t ∈ l.toFinset, (T t - T s), hD.mul (Cyc.prod _ _ fun t ht => Cyc.T_sub_T (hne t ht)),
      mul_ne_zero hD0 (prod_ne_zero_iff.2 fun t ht => sub_ne_zero.2 (T_ne (hne t ht))), fun G P h => ?_⟩
    obtain ⟨P₁, hP₁⟩ := X_sub_C_dvd_sub_C_eval (a := (T s : 𝔸)) (p := P)
    have h0 := h s (List.mem_cons_self ..)
    have h1 : ∀ t ∈ l, D * G ∣ P₁.eval (T t) := fun t ht => by
      have ht' := List.mem_toFinset.2 ht
      have h2 := dvd_sub (h t (List.mem_cons_of_mem _ ht)) h0
      have h3 := congrArg (Polynomial.eval (T t : 𝔸)) hP₁
      rw [eval_sub, eval_C, eval_mul, eval_sub, eval_X, eval_C] at h3
      rw [h3] at h2
      refine (mul_dvd_mul_iff_left (sub_ne_zero.2 (T_ne (hne t ht')))).1 (dvd_trans ?_ h2)
      rw [← mul_prod_erase _ _ ht']
      exact ⟨∏ x ∈ l.toFinset.erase t, (T x - T s), by ring⟩
    obtain ⟨Q, hQ⟩ := ih G P₁ h1
    refine ⟨Q, ?_⟩
    have h3 := congrArg (Polynomial.eval b) hP₁
    rw [eval_sub, eval_C, eval_mul, eval_sub, eval_X, eval_C] at h3
    have e : P.eval b - ((s :: l).map fun s => b - T s).prod * Q =
        (b - T s) * (P₁.eval b - (l.map fun s => b - T s).prod * Q) + P.eval (T s) := by
      rw [List.map_cons, List.prod_cons]; linear_combination h3
    rw [e]
    exact dvd_add (hQ.mul_left _) ((Dvd.intro_left _ rfl).trans h0)

/-! ### The coefficients -/

/-- `u_N = z^N + z^{-N}`. -/
noncomputable def uu (N : ℕ) : 𝔸 := T (N : ℤ) + T (-(N : ℤ))

/-- `∏_{j=1}^i (u_N - u_j)`. -/
noncomputable def pp (i N : ℕ) : 𝔸 := ∏ j ∈ Icc 1 i, (uu N - uu j)

theorem uu_sub (N j : ℕ) : uu N - uu j = T (-(N : ℤ)) * ((T (N : ℤ) - T (j : ℤ)) * (T (N : ℤ) - T (-(j : ℤ)))) := by
  rw [uu, uu]
  linear_combination (T (j : ℤ) + T (-(j : ℤ)) - T (N : ℤ)) * T_mul_T_neg (N : ℤ) - T (-(N : ℤ)) * T_mul_T_neg (j : ℤ)

theorem pp_eq_zero {i N : ℕ} (h1 : 1 ≤ N) (h : N ≤ i) : pp i N = 0 :=
  prod_eq_zero (mem_Icc.2 ⟨h1, h⟩) (sub_self _)

/-- **The step**: a function with the two properties that vanishes at `1, …, n` is at `n + 1` a multiple of
`∏_{j=1}^n (u_{n+1} - u_j)`. -/
theorem pp_dvd (hi : Interpolates J) (hs : Symmetric J) {n : ℕ} (h0 : ∀ N, 1 ≤ N → N ≤ n → J N = 0) :
    pp n (n + 1) ∣ J (n + 1) := by
  let l : List ℤ := (List.range n).map (fun i : ℕ => (i : ℤ) + 1) ++ (List.range n).map (fun i : ℕ => -((i : ℤ) + 1))
  have hl : l.Nodup := by
    refine List.Nodup.append (List.nodup_range.map fun a b h => by simpa using h)
      (List.nodup_range.map fun a b h => by simpa using h) ?_
    intro x h1 h2
    obtain ⟨i, _, rfl⟩ := List.mem_map.1 h1
    obtain ⟨j, _, h⟩ := List.mem_map.1 h2
    omega
  have hmem : ∀ s ∈ l, ∃ N : ℕ, 1 ≤ N ∧ N ≤ n ∧ (s = N ∨ s = -(N : ℤ)) := by
    intro s h
    rcases List.mem_append.1 h with h | h
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.1 h
      exact ⟨i + 1, by omega, by have := List.mem_range.1 hi; omega, Or.inl (by push_cast; ring)⟩
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.1 h
      exact ⟨i + 1, by omega, by have := List.mem_range.1 hi; omega, Or.inr (by push_cast; ring)⟩
  let b : 𝔸 := T ((n + 1 : ℕ) : ℤ)
  let W : 𝔸 := (l.map fun s => b - T s).prod
  obtain ⟨D, hD, -, key⟩ := interpolation b l hl
  have hW : Cyc W := by
    have : ∀ m : List ℤ, (∀ s ∈ m, s ≠ ((n + 1 : ℕ) : ℤ)) → Cyc (m.map fun s => b - T s).prod := by
      intro m
      induction m with
      | nil => intro _; exact Cyc.one
      | cons s m ih =>
        intro h
        rw [List.map_cons, List.prod_cons]
        exact (Cyc.T_sub_T (h s (List.mem_cons_self ..)).symm).mul (ih fun t ht => h t (List.mem_cons_of_mem _ ht))
    refine this l fun s hs h => ?_
    obtain ⟨N, h1, h2, h3⟩ := hmem s hs
    omega
  have hDW := hD.mul hW
  have hK : ∀ m, m ≤ n → ∃ K₀, ∀ K ≥ K₀, ∀ c P, Data J K c P → ∀ N, 1 ≤ N → N ≤ m → D * W ∣ err J c P N := by
    intro m
    induction m with
    | zero => exact fun _ => ⟨0, fun _ _ _ _ _ N h1 h2 => absurd h1 (by omega)⟩
    | succ m ih =>
      intro hm
      obtain ⟨K₁, h1⟩ := ih (by omega)
      obtain ⟨K₂, h2⟩ := exists_dvd_err hi hs hDW (Nat.succ_pos m)
      refine ⟨max K₁ K₂, fun K hK c P hP N hN1 hN2 => ?_⟩
      rcases Nat.lt_or_ge m N with h | h
      · obtain rfl : N = m + 1 := by omega
        exact h2 K ((le_max_right _ _).trans hK) c P hP
      · exact h1 K ((le_max_left _ _).trans hK) c P hP N hN1 h
  obtain ⟨K₀, hK₀⟩ := hK n le_rfl
  obtain ⟨c, P, hP⟩ := hi (max K₀ (n + 1))
  have hnode : ∀ s ∈ l, D * W ∣ P.eval (T s) := by
    intro s hs
    obtain ⟨N, h1, h2, h3 | h3⟩ := hmem s hs
    · rw [h3, ← hP N h1 (le_max_of_le_right (by omega)), h0 N h1 h2, mul_zero]; exact dvd_zero _
    · have h4 := hK₀ _ (le_max_left _ _) c P hP N h1 h2
      rw [err, h0 N h1 h2, sub_zero] at h4
      rw [h3]
      exact ((isUnit_T _).dvd_mul_left).1 h4
  obtain ⟨Q, hQ⟩ := key W P hnode
  have h5 : W ∣ P.eval b := (dvd_sub_left (Dvd.intro _ rfl)).1 hQ
  rw [show P.eval b = _ from (hP (n + 1) (by omega) (le_max_right _ _)).symm] at h5
  have h6 : W ∣ J (n + 1) := ((isUnit_T _).dvd_mul_left).1 h5
  refine dvd_trans ?_ h6
  have h7 : ∀ m, pp m (n + 1) ∣ ((List.range m).map fun i : ℕ => b - T ((i : ℤ) + 1)).prod *
      ((List.range m).map fun i : ℕ => b - T (-((i : ℤ) + 1))).prod := by
    intro m
    induction m with
    | zero => simp [pp]
    | succ m ih =>
      rw [pp, ← insert_Icc_right_eq_Icc_add_one (by omega : 1 ≤ m + 1), prod_insert (by simp), ← pp, uu_sub,
        List.range_succ, List.map_append, List.map_append, List.prod_append, List.prod_append]
      obtain ⟨q, hq⟩ := ih
      refine ⟨T ((n + 1 : ℕ) : ℤ) * q, ?_⟩
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
      have hb : b = T ((n : ℤ) + 1) := by change (T _ : 𝔸) = _; push_cast; rfl
      push_cast at hq ⊢
      rw [← hb]
      linear_combination (b - T ((m : ℤ) + 1)) * (b - T (-((m : ℤ) + 1))) * hq -
        (b - T ((m : ℤ) + 1)) * (b - T (-((m : ℤ) + 1))) * pp m (n + 1) * q *
          ((congrArg (· * (T (-((n : ℤ) + 1)) : 𝔸)) hb).trans (T_mul_T_neg ((n : ℤ) + 1)))
  have h8 : W = ((List.range n).map fun i : ℕ => b - T ((i : ℤ) + 1)).prod *
      ((List.range n).map fun i : ℕ => b - T (-((i : ℤ) + 1))).prod := by
    change (l.map fun s => b - T s).prod = _
    rw [List.map_append, List.prod_append, List.map_map, List.map_map]; rfl
  rw [h8]; exact h7 n

/-! ### The two conditions are stable -/

theorem symmetric_sub (hs : Symmetric J) (a : 𝔸) (i : ℕ) : Symmetric fun N => J N - a * pp i N := by
  intro r N h1 h2
  have h3 : cyc r ∣ uu (r - N) - uu N := by
    have e : uu (r - N) - uu N = (T (r : ℤ) - 1) * (T (-(N : ℤ)) - T (-((r - N : ℕ) : ℤ))) := by
      have e1 : (T (r : ℤ) : 𝔸) * T (-(N : ℤ)) = T ((r - N : ℕ) : ℤ) := by rw [← T_add]; congr 1; omega
      have e2 : (T (r : ℤ) : 𝔸) * T (-((r - N : ℕ) : ℤ)) = T (N : ℤ) := by rw [← T_add]; congr 1; omega
      rw [uu, uu, ← e1, ← e2]; ring
    rw [e]; exact (cyc_dvd dvd_rfl).mul_right _
  have h4 := h3.trans (sub_dvd_eval_sub (uu (r - N)) (uu N) (∏ j ∈ Icc 1 i, (X - Polynomial.C (uu j))))
  simp only [eval_prod, eval_sub, eval_X, eval_C] at h4
  have e : J (r - N) - a * pp i (r - N) - (J N - a * pp i N) = J (r - N) - J N - a * (pp i (r - N) - pp i N) := by ring
  dsimp only
  rw [e]
  exact dvd_sub (hs r N h1 h2) (h4.mul_left _)

theorem interpolates_sub (hi : Interpolates J) (a : 𝔸) (i : ℕ) : Interpolates fun N => J N - a * pp i N := by
  intro K
  obtain ⟨c, P, hP⟩ := hi K
  refine ⟨c + i, X ^ i * P - Polynomial.C a * X ^ c * ∏ j ∈ Icc 1 i, (X ^ 2 - Polynomial.C (uu j) * X + 1), fun N h1 h2 => ?_⟩
  have h3 : (T (N : ℤ) : 𝔸) ^ i * pp i N = ∏ j ∈ Icc 1 i, (T (N : ℤ) ^ 2 - uu j * T (N : ℤ) + 1) := by
    have : (T (N : ℤ) : 𝔸) ^ i = ∏ _j ∈ Icc 1 i, T (N : ℤ) := by simp
    rw [this, pp, ← prod_mul_distrib]
    refine prod_congr rfl fun j _ => ?_
    rw [uu]; linear_combination T_mul_T_neg (N : ℤ)
  have h4 : ∀ m : ℕ, (T ((m * N : ℕ) : ℤ) : 𝔸) = T (N : ℤ) ^ m := fun m => by rw [T_pow]; push_cast; rfl
  simp only [eval_sub, eval_mul, eval_pow, eval_X, eval_C, eval_prod, eval_add, eval_one]
  rw [← h3, ← hP N h1 h2, h4, h4, pow_add]
  ring

/-- **Functions of the colour with a cyclotomic expansion.** -/
theorem exists_cyclotomic_expansion (hi : Interpolates J) (hs : Symmetric J) :
    ∃ a : ℕ → 𝔸, ∀ N, 1 ≤ N → J N = ∑ i ∈ range N, a i * pp i N := by
  let S (n : ℕ) := {F : ℕ → 𝔸 // Interpolates F ∧ Symmetric F ∧ ∀ N, 1 ≤ N → N ≤ n → F N = 0}
  have step : ∀ n (F : S n), ∃ a, F.1 (n + 1) = pp n (n + 1) * a := fun n F => pp_dvd F.2.1 F.2.2.1 F.2.2.2
  choose co hco using step
  let next (n : ℕ) (F : S n) : S (n + 1) := ⟨fun N => F.1 N - co n F * pp n N, interpolates_sub F.2.1 _ _,
    symmetric_sub F.2.2.1 _ _, fun N h1 h2 => by
      rcases Nat.lt_or_ge n N with h | h
      · obtain rfl : N = n + 1 := by omega
        dsimp only; rw [hco]; ring
      · dsimp only; rw [F.2.2.2 N h1 h, pp_eq_zero h1 h, mul_zero, sub_zero]⟩
  let st (n : ℕ) : S n := Nat.rec (motive := S) ⟨J, hi, hs, fun N h1 h2 => absurd h1 (by simp at h2; omega)⟩ next n
  refine ⟨fun i => co i (st i), fun N hN => ?_⟩
  have h : ∀ n, (st n).1 N = J N - ∑ i ∈ range n, co i (st i) * pp i N := by
    intro n
    induction n with
    | zero => simp [st]
    | succ n ih =>
      rw [sum_range_succ, ← sub_sub, ← ih]
  exact (sub_eq_zero.1 ((h N).symm.trans ((st N).2.2.2 N hN le_rfl)))

/-! ### The converse -/

theorem sum_pp_eq {a : ℕ → 𝔸} {N K : ℕ} (h1 : 1 ≤ N) (h : N ≤ K) :
    ∑ i ∈ range N, a i * pp i N = ∑ i ∈ range K, a i * pp i N := by
  refine (sum_subset (range_subset_range.2 h) fun i _ hi' => ?_)
  rw [pp_eq_zero h1 (by rw [mem_range] at hi'; omega), mul_zero]

theorem cyc_dvd_uu_sub {r N : ℕ} (h : N ≤ r) : cyc r ∣ uu (r - N) - uu N := by
  have e : uu (r - N) - uu N = (T (r : ℤ) - 1) * (T (-(N : ℤ)) - T (-((r - N : ℕ) : ℤ))) := by
    have e1 : (T (r : ℤ) : 𝔸) * T (-(N : ℤ)) = T ((r - N : ℕ) : ℤ) := by rw [← T_add]; congr 1; omega
    have e2 : (T (r : ℤ) : 𝔸) * T (-((r - N : ℕ) : ℤ)) = T (N : ℤ) := by rw [← T_add]; congr 1; omega
    rw [uu, uu, ← e1, ← e2]; ring
  rw [e]; exact (cyc_dvd dvd_rfl).mul_right _

/-- **A function with a cyclotomic expansion has the two properties.** -/
theorem interpolates_symmetric_of_expansion {a : ℕ → 𝔸} (h : ∀ N, 1 ≤ N → J N = ∑ i ∈ range N, a i * pp i N) :
    Interpolates J ∧ Symmetric J := by
  constructor
  · intro K
    refine ⟨K, ∑ i ∈ range K, Polynomial.C (a i) * X ^ (K - i) * ∏ j ∈ Icc 1 i, (X ^ 2 - Polynomial.C (uu j) * X + 1),
      fun N h1 h2 => ?_⟩
    rw [h N h1, sum_pp_eq h1 h2, mul_sum, eval_finset_sum]
    refine sum_congr rfl fun i hi => ?_
    have hi := mem_range.1 hi
    simp only [eval_mul, eval_pow, eval_X, eval_C, eval_prod, eval_sub, eval_add, eval_one]
    have h3 : (T (N : ℤ) : 𝔸) ^ i * pp i N = ∏ j ∈ Icc 1 i, (T (N : ℤ) ^ 2 - uu j * T (N : ℤ) + 1) := by
      have : (T (N : ℤ) : 𝔸) ^ i = ∏ _j ∈ Icc 1 i, T (N : ℤ) := by simp
      rw [this, pp, ← prod_mul_distrib]
      refine prod_congr rfl fun j _ => ?_
      rw [uu]; linear_combination T_mul_T_neg (N : ℤ)
    rw [← h3, show (T ((K * N : ℕ) : ℤ) : 𝔸) = T (N : ℤ) ^ (K - i) * T (N : ℤ) ^ i by
      rw [← pow_add, T_pow, Nat.sub_add_cancel hi.le]; push_cast; ring_nf]
    ring
  · intro r N h1 h2
    rw [h (r - N) (by omega), h N h1, sum_pp_eq (by omega) (Nat.sub_le r N), sum_pp_eq h1 h2.le, ← sum_sub_distrib]
    refine dvd_sum fun i _ => ?_
    rw [← mul_sub]
    refine Dvd.dvd.mul_left ?_ _
    have h4 := (cyc_dvd_uu_sub h2.le).trans (sub_dvd_eval_sub (uu (r - N)) (uu N) (∏ j ∈ Icc 1 i, (X - Polynomial.C (uu j))))
    simpa only [eval_prod, eval_sub, eval_X, eval_C, pp] using h4

/-- **The criterion.** A function of the colour has a cyclotomic expansion exactly when it has the two properties. -/
theorem exists_cyclotomic_expansion_iff :
    (∃ a : ℕ → 𝔸, ∀ N, 1 ≤ N → J N = ∑ i ∈ range N, a i * pp i N) ↔ Interpolates J ∧ Symmetric J :=
  ⟨fun ⟨_, h⟩ => interpolates_symmetric_of_expansion h, fun h => exists_cyclotomic_expansion h.1 h.2⟩

end QCalculus.CyclotomicInterpolation
