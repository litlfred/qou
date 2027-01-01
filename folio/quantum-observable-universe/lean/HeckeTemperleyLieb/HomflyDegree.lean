import HeckeTemperleyLieb.HoefsmitRep
import HeckeTemperleyLieb.HomflyMFW

/-!
# Morton's bound for closed braids: crossings, strands and the degree in `z`

Let `w` be a braid word with `c` letters on `n + 1` strands, and `P(w)` the HOMFLY polynomial of its
closure, a Laurent polynomial in `v` whose coefficients depend on `z = q - q⁻¹`. Its degree in `z` is
at most `c - n`. Here the degree is measured by any multiplicative filtration `F` of the coefficient
ring in which `z` has degree `1` and `z⁻¹` has degree `-1`.

* `coeff_ptr_mem`: the coefficient of `t^k` in the trace of a word of `c` letters has degree at most
  `c - k`, because every factor `t` uses up one letter.
* `homfly_mem`: **Morton's bound**, every coefficient of `P(w)` has degree at most `c - n`.
* `eval_homfly`: `P(w)` is `1` at `v = q⁻¹`, for every word.
* `bottom_not_mem`: for a word without inverse letters the coefficient of the least power `v^(c - n)`
  has degree exactly `c - n`.
* `length_sub_le`: if a word without inverse letters has the same HOMFLY polynomial as `w`, then its
  value of `c - n` is at most that of `w`. So positive braids have the least number of crossings minus
  strands among all braids with the same closure.

-- Ref: [morton1986] H. R. Morton, Seifert circles and knot polynomials, Math. Proc. Cambridge
--   Philos. Soc. 99 (1986) 107–109.
-- Ref: [franks1987] J. Franks, R. F. Williams, Braids and the Jones polynomial, Trans. Amer. Math.
--   Soc. 303 (1987) 97–108.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HomflyDegree

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.SchurWeyl.OcneanuTraceAnyRing
open QOU.SchurWeyl.HomflyMFW LaurentPolynomial

/-- A multiplicative filtration of a ring by additive subgroups: "degree at most `d`". -/
structure DegreeFiltration (K : Type*) [CommRing K] where
  /-- the elements of degree at most `d` -/
  F : ℤ → AddSubgroup K
  mono : ∀ {a b : ℤ}, a ≤ b → F a ≤ F b
  one_mem : (1 : K) ∈ F 0
  mul_mem : ∀ {a b : ℤ} {x y : K}, x ∈ F a → y ∈ F b → x * y ∈ F (a + b)

variable {K : Type*} [CommRing K] (Φ : DegreeFiltration K) (q qi : K)

/-! ## The filtration of the Hecke algebra -/

/-- The product of the generators along a word without inverse letters. -/
noncomputable def posWord (n : ℕ) (u : List (Fin n)) : Hecke K q qi n := (u.map (σ K q qi n)).prod

/-- Combinations of words, where a word of `ℓ` letters has degree `ℓ`. -/
def A (n : ℕ) (c : ℤ) : AddSubgroup (Hecke K q qi n) :=
  AddSubgroup.closure {x | ∃ (u : List (Fin n)) (a : K), a ∈ Φ.F (c - u.length) ∧
    x = a • posWord q qi n u}

variable {Φ q qi}

theorem smul_posWord_mem {n : ℕ} {c : ℤ} {u : List (Fin n)} {a : K} (ha : a ∈ Φ.F (c - u.length)) :
    a • posWord q qi n u ∈ A Φ q qi n c := AddSubgroup.subset_closure ⟨u, a, ha, rfl⟩

theorem posWord_mem {n : ℕ} (u : List (Fin n)) : posWord q qi n u ∈ A Φ q qi n u.length := by
  have := smul_posWord_mem (Φ := Φ) (q := q) (qi := qi) (c := u.length) (u := u) (a := 1)
    (by rw [sub_self]; exact Φ.one_mem)
  rwa [one_smul] at this

theorem one_mem_A (n : ℕ) : (1 : Hecke K q qi n) ∈ A Φ q qi n 0 := by
  simpa [posWord] using posWord_mem (Φ := Φ) (q := q) (qi := qi) (n := n) []

theorem σ_mem {n : ℕ} (i : Fin n) : σ K q qi n i ∈ A Φ q qi n 1 := by
  simpa [posWord] using posWord_mem (Φ := Φ) (q := q) (qi := qi) [i]

theorem smul_mem_A {n : ℕ} {c d : ℤ} {a : K} {x : Hecke K q qi n} (ha : a ∈ Φ.F d)
    (hx : x ∈ A Φ q qi n c) : a • x ∈ A Φ q qi n (d + c) := by
  induction hx using AddSubgroup.closure_induction with
  | mem x h =>
    obtain ⟨u, b, hb, rfl⟩ := h
    rw [smul_smul]
    exact smul_posWord_mem (by rw [add_sub_assoc]; exact Φ.mul_mem ha hb)
  | zero => rw [smul_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [smul_add]; exact add_mem hx hy
  | neg x _ hx => rw [smul_neg]; exact neg_mem hx

theorem A_mono {n : ℕ} {c d : ℤ} (h : c ≤ d) : A Φ q qi n c ≤ A Φ q qi n d :=
  AddSubgroup.closure_mono fun _ ⟨u, a, ha, hx⟩ => ⟨u, a, Φ.mono (by omega) ha, hx⟩

theorem mul_mem_A {n : ℕ} {c d : ℤ} {x y : Hecke K q qi n} (hx : x ∈ A Φ q qi n c)
    (hy : y ∈ A Φ q qi n d) : x * y ∈ A Φ q qi n (c + d) := by
  induction hx using AddSubgroup.closure_induction with
  | mem x h =>
    obtain ⟨u, a, ha, rfl⟩ := h
    induction hy using AddSubgroup.closure_induction with
    | mem y h =>
      obtain ⟨w, b, hb, rfl⟩ := h
      rw [smul_mul_smul_comm, show posWord q qi n u * posWord q qi n w = posWord q qi n (u ++ w) by
        simp [posWord]]
      refine smul_posWord_mem ?_
      have := Φ.mul_mem ha hb
      rwa [show c - u.length + (d - w.length) = c + d - (u ++ w).length by
        rw [List.length_append]; push_cast; ring] at this
    | zero => rw [mul_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
    | neg x _ hx => rw [mul_neg]; exact neg_mem hx
  | zero => rw [zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
  | neg x _ hx => rw [neg_mul]; exact neg_mem hx

theorem incl_mem {n : ℕ} {c : ℤ} {x : Hecke K q qi n} (hx : x ∈ A Φ q qi n c) :
    heckeIncl K q qi n x ∈ A Φ q qi (n + 1) c := by
  induction hx using AddSubgroup.closure_induction with
  | mem x h =>
    obtain ⟨u, a, ha, rfl⟩ := h
    have : heckeIncl K q qi n (posWord q qi n u) = posWord q qi (n + 1) (u.map Fin.castSucc) := by
      simp [posWord, map_list_prod, Function.comp_def]
    rw [map_smul, this]
    exact smul_posWord_mem (by rwa [List.length_map])
  | zero => rw [map_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
  | neg x _ hx => rw [map_neg]; exact neg_mem hx

theorem descProd_mem (m : ℕ) : ∀ j : ℕ, (descProd m j : Hecke K q qi (m + 1)) ∈ A Φ q qi (m + 1) j
  | 0 => one_mem_A _
  | j + 1 => by
    rw [descProd_succ]; push_cast
    exact mul_mem_A (descProd_mem m j) (σ_mem _)

/-! ## Normal form -/

variable (Φ q qi) in
/-- Combinations of `ι(x) r_j`, where `r_j` has degree `j`. -/
def N (n : ℕ) (c : ℤ) : AddSubgroup (Hecke K q qi (n + 1)) :=
  AddSubgroup.closure {y | ∃ (j : ℕ) (x : Hecke K q qi n), j ≤ n + 1 ∧ x ∈ A Φ q qi n (c - j) ∧
    y = heckeIncl K q qi n x * descProd n j}

theorem incl_mul_mem {n j : ℕ} {c : ℤ} {x : Hecke K q qi n} (hj : j ≤ n + 1)
    (hx : x ∈ A Φ q qi n (c - j)) : heckeIncl K q qi n x * descProd n j ∈ N Φ q qi n c :=
  AddSubgroup.subset_closure ⟨j, x, hj, hx, rfl⟩

theorem smul_mem_N {n : ℕ} {c d : ℤ} {a : K} {x : Hecke K q qi (n + 1)} (ha : a ∈ Φ.F d)
    (hx : x ∈ N Φ q qi n c) : a • x ∈ N Φ q qi n (d + c) := by
  induction hx using AddSubgroup.closure_induction with
  | mem x h =>
    obtain ⟨j, x, hj, hx, rfl⟩ := h
    rw [← smul_mul_assoc, ← map_smul]
    exact incl_mul_mem hj (by rw [add_sub_assoc]; exact smul_mem_A ha hx)
  | zero => rw [smul_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [smul_add]; exact add_mem hx hy
  | neg x _ hx => rw [smul_neg]; exact neg_mem hx

theorem N_mul_σ (hqi : q * qi = 1) (hz : q - qi ∈ Φ.F 1) {n : ℕ} {c : ℤ} (i : Fin (n + 1))
    {x : Hecke K q qi (n + 1)} (hx : x ∈ N Φ q qi n c) :
    x * σ K q qi (n + 1) i ∈ N Φ q qi n (c + 1) := by
  induction hx using AddSubgroup.closure_induction with
  | mem x h =>
    obtain ⟨j, x, hj, hx, rfl⟩ := h
    rw [mul_assoc]
    rcases lt_trichotomy ((i : ℕ) + j) n with h | h | h
    · rw [descProd_mul_σ_of_add_lt n i j (by omega), ← mul_assoc]
      have e : σ K q qi (n + 1) i = heckeIncl K q qi n (σ K q qi n ⟨i, by omega⟩) := by
        rw [heckeIncl_σ]; rfl
      rw [e, ← map_mul]
      exact incl_mul_mem hj (by rw [add_sub_right_comm]; exact mul_mem_A hx (σ_mem _))
    · rw [descProd_mul_σ_of_add_eq n j i h]
      exact incl_mul_mem (by omega) (by push_cast; rwa [add_sub_add_right_eq_sub])
    · rcases (show (i : ℕ) + j = n + 1 ∨ n + 2 ≤ (i : ℕ) + j by omega) with h | h
      · rw [descProd_mul_σ_of_add_eq_succ n j i (by omega) h, hqi, one_smul, mul_add,
          mul_smul_comm]
        refine add_mem ?_ (incl_mul_mem (by omega) (A_mono (by omega) hx))
        rw [add_comm c]
        exact smul_mem_N hz (incl_mul_mem hj hx)
      · rw [descProd_mul_σ_of_le_add n j i hj h, ← mul_assoc]
        have e : σ K q qi (n + 1) ⟨(i : ℕ) - 1, by omega⟩
            = heckeIncl K q qi n (σ K q qi n ⟨(i : ℕ) - 1, by omega⟩) := by
          rw [heckeIncl_σ]; rfl
        rw [e, ← map_mul]
        exact incl_mul_mem hj (by rw [add_sub_right_comm]; exact mul_mem_A hx (σ_mem _))
  | zero => rw [zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
  | neg x _ hx => rw [neg_mul]; exact neg_mem hx

theorem mem_N (hqi : q * qi = 1) (hz : q - qi ∈ Φ.F 1) {n : ℕ} {c : ℤ}
    {x : Hecke K q qi (n + 1)} (hx : x ∈ A Φ q qi (n + 1) c) : x ∈ N Φ q qi n c := by
  have key : ∀ u : List (Fin (n + 1)), posWord q qi (n + 1) u ∈ N Φ q qi n u.length := by
    intro u
    induction u using List.reverseRecOn with
    | nil =>
      have := incl_mul_mem (Φ := Φ) (q := q) (qi := qi) (n := n) (j := 0) (c := 0) (x := 1)
        (by omega) (one_mem_A n)
      simpa [posWord] using this
    | append_singleton u i ih =>
      have := N_mul_σ hqi hz i ih
      simpa [posWord] using this
  induction hx using AddSubgroup.closure_induction with
  | mem x h =>
    obtain ⟨u, a, ha, rfl⟩ := h
    have := smul_mem_N ha (key u)
    rwa [sub_add_cancel] at this
  | zero => exact zero_mem _
  | add x y _ _ hx hy => exact add_mem hx hy
  | neg x _ hx => exact neg_mem hx

/-! ## The trace -/

theorem tail_mem {n j : ℕ} (hj : 1 ≤ j) (hn : j ≤ n + 1) :
    tail q qi n j ∈ A Φ q qi n ((j : ℤ) - 1) := by
  cases n with
  | zero => obtain rfl : j = 1 := by omega
            exact one_mem_A 0
  | succ m =>
    have := descProd_mem (Φ := Φ) (q := q) (qi := qi) m (j - 1)
    rwa [Nat.cast_sub hj, Nat.cast_one] at this

/-- The trace on the elements `ι(x) r_j`. -/
theorem ptr_incl_mul_descProd {n j : ℕ} (hj : j ≤ n + 1) (x : Hecke K q qi n) :
    ptr q qi (n + 1) (heckeIncl K q qi n x * descProd n j)
      = if j = 0 then ptr q qi n x else Polynomial.X * ptr q qi n (x * tail q qi n j) := by
  have h (z : K) := condExp_incl_mul_descProd q qi z n ⟨j, by omega⟩ x
  simp only [ptr, LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    LinearMap.mulLeft_apply, LinearMap.sub_apply]
  rw [h 0, h 1]
  split_ifs with h0 <;> simp [eVal, h0]

/-- **Every factor `t` in the trace uses up one letter.** -/
theorem coeff_ptr_mem (hqi : q * qi = 1) (hz : q - qi ∈ Φ.F 1) : ∀ (n : ℕ) {c : ℤ}
    {x : Hecke K q qi n}, x ∈ A Φ q qi n c → ∀ k : ℕ, (ptr q qi n x).coeff k ∈ Φ.F (c - k) := by
  intro n
  induction n with
  | zero =>
    intro c x hx k
    induction hx using AddSubgroup.closure_induction with
    | mem x h =>
      obtain ⟨u, a, ha, rfl⟩ := h
      obtain rfl : u = [] := List.eq_nil_iff_forall_not_mem.2 fun i => i.elim0
      have h1 : ptr q qi 0 (posWord q qi 0 []) = Polynomial.C 1 := by
        simp [ptr, posWord, symTrace_one, Polynomial.C_eq_algebraMap]
      rw [map_smul, h1, Polynomial.coeff_smul, Polynomial.coeff_C]
      split_ifs with hk
      · subst hk; simpa using ha
      · simp
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, Polynomial.coeff_add]; exact add_mem hx hy
    | neg x _ hx => rw [map_neg, Polynomial.coeff_neg]; exact neg_mem hx
  | succ n ih =>
    intro c x hx k
    replace hx := mem_N hqi hz hx
    induction hx using AddSubgroup.closure_induction with
    | mem x h =>
      obtain ⟨j, x, hj, hx, rfl⟩ := h
      rw [ptr_incl_mul_descProd hj]
      split_ifs with h0
      · subst h0; exact ih (by simpa using hx) k
      · cases k with
        | zero => rw [Polynomial.coeff_X_mul_zero]; exact zero_mem _
        | succ k =>
          rw [Polynomial.coeff_X_mul]
          have := ih (mul_mem_A hx (tail_mem (Φ := Φ) (q := q) (qi := qi) (by omega) hj)) k
          exact Φ.mono (by push_cast; omega) this
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, Polynomial.coeff_add]; exact add_mem hx hy
    | neg x _ hx => rw [map_neg, Polynomial.coeff_neg]; exact neg_mem hx

/-! ## Morton's bound -/

variable (Φ) in
/-- Laurent polynomials in `v` whose coefficients have degree at most `d`. -/
def CoeffIn (d : ℤ) (p : K[T;T⁻¹]) : Prop := ∀ i, p.coeff i ∈ Φ.F d

theorem CoeffIn.add {d : ℤ} {p r : K[T;T⁻¹]} (hp : CoeffIn Φ d p) (hr : CoeffIn Φ d r) :
    CoeffIn Φ d (p + r) := fun i => by
  rw [AddMonoidAlgebra.coeff_add]; exact add_mem (hp i) (hr i)

theorem CoeffIn.sum {ι : Type*} (s : Finset ι) {d : ℤ} (f : ι → K[T;T⁻¹])
    (h : ∀ i ∈ s, CoeffIn Φ d (f i)) : CoeffIn Φ d (∑ i ∈ s, f i) :=
  Finset.sum_induction f (CoeffIn Φ d) (fun _ _ => CoeffIn.add) 
    (fun _ => by rw [AddMonoidAlgebra.coeff_zero]; exact zero_mem _) h

theorem CoeffIn.mono {c d : ℤ} (h : c ≤ d) {p : K[T;T⁻¹]} (hp : CoeffIn Φ c p) :
    CoeffIn Φ d p := fun i => Φ.mono h (hp i)

theorem coeffIn_single {d i : ℤ} {a : K} (ha : a ∈ Φ.F d) :
    CoeffIn Φ d (AddMonoidAlgebra.single i a : K[T;T⁻¹]) := fun j => by
  rw [AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
  split_ifs
  exacts [ha, zero_mem _]

theorem CoeffIn.mul {c d : ℤ} {p r : K[T;T⁻¹]} (hp : CoeffIn Φ c p) (hr : CoeffIn Φ d r) :
    CoeffIn Φ (c + d) (p * r) := by
  rw [AddMonoidAlgebra.mul_def]
  refine CoeffIn.sum _ _ fun i _ => CoeffIn.sum _ _ fun j _ => ?_
  exact coeffIn_single (Φ.mul_mem (hp i) (hr j))

theorem coeffIn_T (i : ℤ) : CoeffIn Φ 0 (T i : K[T;T⁻¹]) := coeffIn_single Φ.one_mem

theorem coeffIn_C {d : ℤ} {a : K} (ha : a ∈ Φ.F d) : CoeffIn Φ d (C a : K[T;T⁻¹]) := by
  rw [← single_eq_C]; exact coeffIn_single ha

variable {zinv : K}

theorem coeffIn_D_pow (hzi : zinv ∈ Φ.F (-1)) : ∀ m : ℕ, CoeffIn Φ (-(m : ℤ)) (D zinv ^ m)
  | 0 => by simpa using coeffIn_T (Φ := Φ) 0
  | m + 1 => by
    have hD : CoeffIn Φ (-1) (D zinv) := by
      have := (coeffIn_C hzi).mul ((coeffIn_T (Φ := Φ) (-1)).add
        (p := T (-1)) (r := -T 1) fun i => by
          rw [AddMonoidAlgebra.coeff_neg]; exact neg_mem (coeffIn_T (Φ := Φ) 1 i))
      rwa [add_zero, ← sub_eq_add_neg] at this
    rw [pow_succ]
    exact ((coeffIn_D_pow hzi m).mul hD).mono (by push_cast; omega)

theorem letterImage_mem (hz : q - qi ∈ Φ.F 1) {n : ℕ} (l : Letter n) :
    letterImage q qi n l ∈ A Φ q qi n 1 := by
  obtain ⟨i, b⟩ := l
  cases b with
  | true => exact σ_mem i
  | false => exact sub_mem (σ_mem i) (by simpa using smul_mem_A hz (one_mem_A n))

theorem wordImage_mem (hz : q - qi ∈ Φ.F 1) {n : ℕ} (w : List (Letter n)) :
    wordImage q qi n w ∈ A Φ q qi n w.length := by
  induction w with
  | nil => exact one_mem_A n
  | cons l w ih =>
    rw [wordImage, List.map_cons, List.prod_cons, List.length_cons, Nat.cast_succ, add_comm]
    exact mul_mem_A (letterImage_mem hz l) ih

/-- **Morton's bound for closed braids.** For a braid word with `c` letters on `n + 1` strands, every
coefficient of the HOMFLY polynomial of its closure has degree at most `c - n` in `z`. -/
theorem homfly_mem (hqi : q * qi = 1) (hz : q - qi ∈ Φ.F 1) (hzi : zinv ∈ Φ.F (-1)) {n : ℕ}
    (w : List (Letter n)) (i : ℤ) : (homfly zinv q qi n w).coeff i ∈ Φ.F ((w.length : ℤ) - n) := by
  refine CoeffIn.mono (c := 0 + ((w.length : ℤ) - n)) (by omega)
    ((coeffIn_T _).mul (CoeffIn.sum _ _ fun k hk => ?_)) i
  rw [Finset.mem_range] at hk
  refine CoeffIn.mono (c := (w.length : ℤ) - k + -((n - k : ℕ) : ℤ) + 0) (by omega) ?_
  exact ((coeffIn_C (coeff_ptr_mem hqi hz n (wordImage_mem hz w) k)).mul
    (coeffIn_D_pow hzi _)).mul (coeffIn_T _)

/-! ## The value at `v = q⁻¹` -/

theorem rhoTriv_incl (n : ℕ) (x : Hecke K q qi n) :
    rhoTriv K q qi (n + 1) (heckeIncl K q qi n x) = rhoTriv K q qi n x :=
  AlgHom.congr_fun (Hecke.hom_ext K q qi n (φ := (rhoTriv K q qi (n + 1)).comp
    (heckeIncl K q qi n)) (ψ := rhoTriv K q qi n) fun i => by simp) x

theorem rhoTriv_descProd (m : ℕ) : ∀ j : ℕ,
    rhoTriv K q qi (m + 1) (descProd m j) = q ^ j
  | 0 => by rw [descProd_zero, map_one, pow_zero]
  | j + 1 => by
    rw [descProd_succ, map_mul, rhoTriv_descProd m j, rhoTriv_σ, pow_succ]

theorem rhoTriv_tail {n j : ℕ} (hj : 1 ≤ j) (hn : j ≤ n + 1) :
    q * rhoTriv K q qi n (tail q qi n j) = q ^ j := by
  cases n with
  | zero => obtain rfl : j = 1 := by omega
            simp [tail]
  | succ m =>
    obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
    change q * rhoTriv K q qi (m + 1) (descProd m (j + 1 - 1)) = _
    rw [Nat.add_sub_cancel, rhoTriv_descProd, pow_succ']

/-- **At `t = q` the trace is the representation `σ_i ↦ q`.** -/
theorem eval_q_ptr : ∀ (n : ℕ) (x : Hecke K q qi n),
    (ptr q qi n x).eval q = rhoTriv K q qi n x := by
  intro n
  induction n with
  | zero =>
    intro x
    have h : (Polynomial.leval q) ∘ₗ ptr q qi 0 = (rhoTriv K q qi 0).toLinearMap := by
      refine (cosetBasis q qi 0).ext fun p => ?_
      rw [cosetBasis_apply]
      simp [cosetFam, ptr, symTrace_one]
    exact LinearMap.congr_fun h x
  | succ n ih =>
    intro x
    have h : (Polynomial.leval q) ∘ₗ ptr q qi (n + 1)
        = (rhoTriv K q qi (n + 1)).toLinearMap := by
      refine (cosetBasis q qi (n + 1)).ext fun p => ?_
      have hj : (p.2 : ℕ) ≤ n + 1 := by have := p.2.isLt; omega
      rw [cosetBasis_apply, cosetFam_succ, LinearMap.comp_apply, ptr_incl_mul_descProd hj,
        AlgHom.toLinearMap_apply, map_mul (rhoTriv K q qi (n + 1)), rhoTriv_incl, rhoTriv_descProd, Polynomial.leval_apply]
      split_ifs with h0
      · rw [ih, h0, pow_zero, mul_one]
      · rw [Polynomial.eval_mul, Polynomial.eval_X, ih, map_mul (rhoTriv K q qi n), mul_left_comm,
          rhoTriv_tail (by omega) hj]
    exact LinearMap.congr_fun h x

theorem rhoTriv_wordImage (u : Kˣ) (hu : (u : K) = q) (hui : ((u⁻¹ : Kˣ) : K) = qi) {n : ℕ}
    (w : List (Letter n)) :
    rhoTriv K q qi n (wordImage q qi n w) = ((u ^ expSum w : Kˣ) : K) := by
  induction w with
  | nil => simp [wordImage, expSum]
  | cons l w ih =>
    obtain ⟨i, b⟩ := l
    have e : wordImage q qi n ((i, b) :: w) = letterImage q qi n (i, b) * wordImage q qi n w := by
      simp [wordImage]
    have e' : expSum ((i, b) :: w) = (if b then 1 else -1) + expSum w := by simp [expSum]
    rw [e, e', map_mul, ih, zpow_add, Units.val_mul]
    congr 1
    cases b
    · simp [letterImage, hui]
    · simp [letterImage, hu]

/-- **The HOMFLY polynomial of every closed braid is `1` at `v = q⁻¹`.** -/
theorem eval_homfly (u : Kˣ) (hu : (u : K) = q) (hui : ((u⁻¹ : Kˣ) : K) = qi)
    (hz : (q - qi) * zinv = 1) {n : ℕ} (w : List (Letter n)) :
    LaurentPolynomial.eval₂ (RingHom.id K) u⁻¹ (homfly zinv q qi n w) = 1 := by
  have hD : LaurentPolynomial.eval₂ (RingHom.id K) u⁻¹ (D zinv) = 1 := by
    rw [D, map_mul, map_sub, eval₂_C, eval₂_T, eval₂_T, zpow_neg_one, zpow_one, inv_inv, hu, hui,
      RingHom.id_apply, mul_comm, hz]
  have hP := Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le
    (natDegree_ptr_le q qi n (wordImage q qi n w))) q
  rw [homfly, map_mul, Hom, map_sum, eval₂_T]
  have : ∀ k ∈ Finset.range (n + 1), LaurentPolynomial.eval₂ (RingHom.id K) u⁻¹
      (C ((ptr q qi n (wordImage q qi n w)).coeff k) * D zinv ^ (n - k) * T (-(k : ℤ)))
      = (ptr q qi n (wordImage q qi n w)).coeff k * q ^ k := fun k _ => by
    rw [map_mul, map_mul, map_pow, hD, one_pow, mul_one, eval₂_C, eval₂_T, RingHom.id_apply,
      zpow_neg, inv_zpow, inv_inv, zpow_natCast, Units.val_pow_eq_pow_val, hu]
  rw [Finset.sum_congr rfl this, ← hP, eval_q_ptr, rhoTriv_wordImage u hu hui, ← Units.val_mul,
    ← mul_zpow, inv_mul_cancel, one_zpow, Units.val_one]

theorem eval₂_eq_sum (x : Kˣ) (p : K[T;T⁻¹]) :
    LaurentPolynomial.eval₂ (RingHom.id K) x p = ∑ i ∈ p.coeff.support, p.coeff i * ((x ^ i : Kˣ) : K) := by
  change _ = Finsupp.sum p.coeff fun i a => a * ((x ^ i : Kˣ) : K)
  induction p using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add p r hp hr =>
    rw [map_add, hp, hr, AddMonoidAlgebra.coeff_add, Finsupp.sum_add_index' (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _]
  | single i a =>
    rw [AddMonoidAlgebra.coeff_single, Finsupp.sum_single_index (zero_mul _)]
    exact (congrArg (LaurentPolynomial.eval₂ (RingHom.id K) x) (single_eq_C_mul_T a i)).trans
      (by rw [eval₂_C_mul_T, RingHom.id_apply])

theorem zpow_mem (u : Kˣ) (hu : (u : K) ∈ Φ.F 1) (hui : ((u⁻¹ : Kˣ) : K) ∈ Φ.F (-1)) (i : ℤ) :
    ((u⁻¹ ^ i : Kˣ) : K) ∈ Φ.F (-i) := by
  have key : ∀ (x : K) (d : ℤ), x ∈ Φ.F d → ∀ m : ℕ, x ^ m ∈ Φ.F (m * d) := fun x d hx m => by
    induction m with
    | zero => simpa using Φ.one_mem
    | succ m ih => rw [pow_succ]; exact Φ.mono (by push_cast; linarith) (Φ.mul_mem ih hx)
  obtain ⟨m, rfl | rfl⟩ := i.eq_nat_or_neg
  · simpa using key _ _ hui m
  · simpa using key _ _ hu m

/-- For a word without inverse letters the exponent sum is the length. -/
theorem expSum_eq_length {n : ℕ} {w : List (Letter n)} (hw : ∀ l ∈ w, l.2 = true) :
    expSum w = w.length := by
  induction w with
  | nil => rfl
  | cons l w ih =>
    have h1 : expSum (l :: w) = 1 + expSum w := by
      simp [expSum, hw l (List.mem_cons_self ..)]
    rw [h1, ih fun x hx => hw x (List.mem_cons_of_mem _ hx), List.length_cons]
    push_cast; ring

/-- **A braid without inverse letters reaches Morton's bound**: the coefficient of `v^(c - n)` has
degree exactly `c - n` in `z`. -/
theorem bottom_not_mem (u : Kˣ) (hu : (u : K) ∈ Φ.F 1) (hui : ((u⁻¹ : Kˣ) : K) ∈ Φ.F (-1))
    (hz : ((u : K) - ((u⁻¹ : Kˣ) : K)) * zinv = 1) (hzi : zinv ∈ Φ.F (-1))
    (h1 : (1 : K) ∉ Φ.F (-1)) {n : ℕ} {w : List (Letter n)} (hw : ∀ l ∈ w, l.2 = true) :
    (homfly zinv (u : K) ((u⁻¹ : Kˣ) : K) n w).coeff ((w.length : ℤ) - n)
      ∉ Φ.F ((w.length : ℤ) - n - 1) := by
  intro hb
  refine h1 ?_
  have hd : (u : K) - ((u⁻¹ : Kˣ) : K) ∈ Φ.F 1 := sub_mem hu (Φ.mono (by omega) hui)
  rw [← eval_homfly u rfl rfl hz w, eval₂_eq_sum]
  refine sum_mem fun i hi => ?_
  have hwin := (homfly_window zinv (u : K) ((u⁻¹ : Kˣ) : K) n w i hi).1
  rw [expSum_eq_length hw] at hwin
  rcases hwin.eq_or_lt with h | h
  · subst h
    exact Φ.mono (by omega) (Φ.mul_mem hb (zpow_mem u hu hui _))
  · exact Φ.mono (by omega) (Φ.mul_mem (homfly_mem u.mul_inv hd hzi w i) (zpow_mem u hu hui i))

/-- **Crossings minus strands is least for a braid without inverse letters**, among all braid words
whose closures have the same HOMFLY polynomial. -/
theorem length_sub_le (u : Kˣ) (hu : (u : K) ∈ Φ.F 1) (hui : ((u⁻¹ : Kˣ) : K) ∈ Φ.F (-1))
    (hz : ((u : K) - ((u⁻¹ : Kˣ) : K)) * zinv = 1) (hzi : zinv ∈ Φ.F (-1))
    (h1 : (1 : K) ∉ Φ.F (-1)) {n₀ n : ℕ} {w₀ : List (Letter n₀)} {w : List (Letter n)}
    (hw₀ : ∀ l ∈ w₀, l.2 = true)
    (h : homfly zinv (u : K) ((u⁻¹ : Kˣ) : K) n w
      = homfly zinv (u : K) ((u⁻¹ : Kˣ) : K) n₀ w₀) :
    (w₀.length : ℤ) - n₀ ≤ w.length - n := by
  by_contra hlt
  have hd : (u : K) - ((u⁻¹ : Kˣ) : K) ∈ Φ.F 1 := sub_mem hu (Φ.mono (by omega) hui)
  refine bottom_not_mem u hu hui hz hzi h1 hw₀ ?_
  rw [← h]
  exact Φ.mono (by omega) (homfly_mem u.mul_inv hd hzi w _)

end QOU.SchurWeyl.HomflyDegree
