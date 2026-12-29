import QOU.BraidsAndKnots.HAdicDrinfeld.LieCasimir
import Mathlib.LinearAlgebra.Lagrange

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# The enveloping algebra is spanned by powers, and its first Eulerian projection

Bean `qou-0klr`. Let `k` be a commutative `ℚ`-algebra and `L` any Lie algebra over `k`; no basis of `L` and
no Poincaré–Birkhoff–Witt theorem is used.

* `mem_powerSpan`: `U(L)` is spanned over `k` by the powers `x^n`, `x ∈ L`.
* `adams j`: the linear map with `x^n ↦ j^n x^n`, a convolution power of the identity.
* `eul`: the linear map with `x ↦ x` and `x^n ↦ 0` for `n ≠ 1`. Its values are primitive
  (`comul_eul`) and it commutes with the adjoint action (`eul_ad`).
* `wt`: the linear map `Σ eul(a') a''`. It multiplies `x^n` by `n` (`wt_pow`) and is a coderivation
  (`comul_wt`).

Base ring (§7c): an arbitrary commutative `ℚ`-algebra. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §3
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open Polynomial

/-! ## Weights that read off the linear coefficient -/

/-- Rational weights `w_0, …, w_N` with `Σ_j w_j j^i = 1` for `i = 1` and `0` for the other `i ≤ N`. -/
noncomputable def linWeight (N j : ℕ) : ℚ :=
  (Lagrange.basis (Finset.range (N + 1)) (fun i : ℕ => (i : ℚ)) j).coeff 1

theorem sum_linWeight {N i : ℕ} (hi : i ≤ N) :
    ∑ j ∈ Finset.range (N + 1), linWeight N j * (j : ℚ) ^ i = if i = 1 then 1 else 0 := by
  have hinj : Set.InjOn (fun i : ℕ => (i : ℚ)) (Finset.range (N + 1)) :=
    fun a _ b _ h => Nat.cast_injective h
  have h := Lagrange.eq_interpolate (s := Finset.range (N + 1)) (v := fun i : ℕ => (i : ℚ)) hinj
    (f := (X : ℚ[X]) ^ i) (by
      rw [degree_X_pow, Finset.card_range]; exact_mod_cast Nat.lt_succ_of_le hi)
  have h1 := congrArg (fun p : ℚ[X] => p.coeff 1) h
  simp only [Lagrange.interpolate_apply, finset_sum_coeff, coeff_C_mul, coeff_X_pow, eval_pow,
    eval_X] at h1
  rw [show (∑ j ∈ Finset.range (N + 1), linWeight N j * (j : ℚ) ^ i) =
    ∑ j ∈ Finset.range (N + 1), (j : ℚ) ^ i * linWeight N j from
      Finset.sum_congr rfl fun _ _ => mul_comm _ _]
  exact h1.symm.trans (by simp only [eq_comm])

section Ring

variable {k A : Type*} [CommRing k] [Algebra ℚ k] [Ring A] [Algebra k A]

/-- The coefficient of `s` in `(x + s y)^n`, that is `Σ x^i y x^(n-1-i)`. -/
def polar (x y : A) : ℕ → A
  | 0 => 0
  | n + 1 => polar x y n * x + x ^ n * y

theorem coeff_pow_line (x y : A) (n : ℕ) :
    ((C x + X * C y) ^ n : A[X]).coeff 0 = x ^ n ∧
      ((C x + X * C y) ^ n : A[X]).coeff 1 = polar x y n := by
  induction n with
  | zero => simp [polar, coeff_one]
  | succ n ih =>
    have e : ∀ p : A[X], p * (C x + X * C y) = p * C x + (p * C y) * X := fun p => by
      rw [mul_add, X_mul_C, ← mul_assoc]
    rw [pow_succ, e]
    refine ⟨?_, ?_⟩
    · rw [coeff_add, coeff_mul_C, mul_coeff_zero, coeff_X_zero, mul_zero, add_zero, ih.1, pow_succ]
    · rw [coeff_add, coeff_mul_C, coeff_mul_X, coeff_mul_C, ih.1, ih.2, polar]

theorem natDegree_line (x y : A) (n : ℕ) : ((C x + X * C y) ^ n : A[X]).natDegree ≤ n := by
  refine natDegree_pow_le_of_le n (m := 1) ?_ |>.trans (by simp)
  refine natDegree_add_le_of_degree_le (by simp) ?_
  rw [X_mul_C]
  simpa using natDegree_C_mul_X_pow_le y 1

theorem eval_natCast_mul_C (p : A[X]) (j : ℕ) (x : A) :
    (p * C x).eval (j : A) = p.eval (j : A) * x := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [add_mul, eval_add, eval_add, hp, hq, add_mul]
  | monomial n a =>
    rw [monomial_mul_C, eval_monomial, eval_monomial, mul_assoc, mul_assoc,
      ((Nat.cast_commute j x).pow_left n).eq]

omit [Algebra ℚ k] in
/-- `(x + j y)^n` for a natural number `j`, expanded in powers of `j`. -/
theorem pow_line (x y : A) (n j : ℕ) {N : ℕ} (hn : n ≤ N) :
    (x + (j : k) • y) ^ n =
      ∑ i ∈ Finset.range (N + 1), ((j : k) ^ i) • ((C x + X * C y) ^ n : A[X]).coeff i := by
  have h : (x + (j : k) • y) ^ n = ((C x + X * C y) ^ n : A[X]).eval (j : A) := by
    have hc : ∀ p : A[X], (p * (C x + X * C y)).eval (j : A) =
        p.eval (j : A) * (x + (j : k) • y) := fun p => by
      rw [mul_add, X_mul_C, ← mul_assoc, eval_add, eval_mul_X, mul_add, eval_natCast_mul_C,
        eval_natCast_mul_C, Algebra.smul_def, map_natCast, mul_assoc, (Nat.cast_commute j y).eq]
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ih (by omega), pow_succ, hc]
  rw [h, eval_eq_sum_range' (Nat.lt_succ_of_le ((natDegree_line x y n).trans hn))]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Algebra.smul_def, map_pow, map_natCast]
  exact ((Nat.cast_commute j _).pow_left i).eq.symm

/-- **Polarisation**: `Σ x^i y x^(n-1-i)` is a combination of the powers `(x + j y)^n`. -/
theorem polar_eq_sum (x y : A) {n N : ℕ} (hn : n ≤ N) (hN : 1 ≤ N) :
    polar x y n = ∑ j ∈ Finset.range (N + 1),
      algebraMap ℚ k (linWeight N j) • (x + (j : k) • y) ^ n := by
  simp_rw [pow_line (k := k) x y n _ hn, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  have h : ∀ i ∈ Finset.range (N + 1), (∑ j ∈ Finset.range (N + 1),
      (algebraMap ℚ k (linWeight N j) * (j : k) ^ i) • ((C x + X * C y) ^ n : A[X]).coeff i) =
        if i = 1 then polar x y n else 0 := fun i hi => by
    rw [← Finset.sum_smul]
    have := congrArg (algebraMap ℚ k) (sum_linWeight (N := N) (i := i)
      (Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)))
    simp only [map_sum, map_mul, map_pow, map_natCast] at this
    rw [this]
    split_ifs with h1
    · rw [map_one, one_smul, h1, (coeff_pow_line x y n).2]
    · rw [map_zero, zero_smul]
  rw [Finset.sum_congr rfl h, Finset.sum_ite_eq' , if_pos (Finset.mem_range.2 (by omega))]

/-- `polar` is the derivation `[y, ·]` on a power when the second argument is `[y, x]`. -/
theorem polar_bracket (x y : A) (n : ℕ) : polar x (y * x - x * y) n = y * x ^ n - x ^ n * y := by
  induction n with
  | zero => simp [polar]
  | succ n ih =>
    rw [polar, ih, pow_succ]
    noncomm_ring

end Ring

/-! ## `U(L)` is spanned by powers -/

section Envelope

variable (k L : Type*) [CommRing k] [LieRing L] [LieAlgebra k L]

local notation "U" => UniversalEnvelopingAlgebra k L
local notation "ιU" => UniversalEnvelopingAlgebra.ι k

/-- The span of the powers `x^n`, `x ∈ L`. -/
def powerSpan : Submodule k U := Submodule.span k (Set.range fun p : L × ℕ => (ιU p.1 : U) ^ p.2)

variable {k L}

theorem pow_mem_powerSpan (x : L) (n : ℕ) : (ιU x : U) ^ n ∈ powerSpan k L :=
  Submodule.subset_span ⟨(x, n), rfl⟩

variable [Algebra ℚ k]

theorem polar_mem_powerSpan (x y : L) (n : ℕ) : polar (ιU x : U) (ιU y) n ∈ powerSpan k L := by
  rw [polar_eq_sum (k := k) _ _ (Nat.le_succ n) (Nat.succ_pos n)]
  refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ ?_
  rw [← map_smul, ← map_add]
  exact pow_mem_powerSpan _ _

omit [Algebra ℚ k] in
/-- Moving `y` to the front of `x^i y x^j` costs terms with a shorter power of `x`. -/
theorem move_front (x : L) (i : ℕ) : ∀ j : ℕ,
    (∀ m < i + j, ∀ z : L, (ιU z : U) * (ιU x) ^ m ∈ powerSpan k L) → ∀ y : L,
      (ιU x : U) ^ i * ιU y * (ιU x) ^ j - ιU y * (ιU x) ^ (i + j) ∈ powerSpan k L := by
  induction i with
  | zero => intro j _ y; simp [-UniversalEnvelopingAlgebra.ι_apply]
  | succ i ih =>
    intro j h y
    have h1 := ih (j + 1) (fun m hm => h m (by omega)) y
    have h2 := ih j (fun m hm => h m (by omega)) ⁅x, y⁆
    have h3 := h (i + j) (by omega) ⁅x, y⁆
    have e : (ιU x : U) ^ (i + 1) * ιU y * (ιU x) ^ j - ιU y * (ιU x) ^ (i + 1 + j) =
        ((ιU x : U) ^ i * ιU y * (ιU x) ^ (j + 1) - ιU y * (ιU x) ^ (i + (j + 1))) +
          ((ιU x : U) ^ i * ιU ⁅x, y⁆ * (ιU x) ^ j - ιU ⁅x, y⁆ * (ιU x) ^ (i + j)) +
          ιU ⁅x, y⁆ * (ιU x) ^ (i + j) := by
      rw [LieHom.map_lie, LieRing.of_associative_ring_bracket, show i + (j + 1) = i + 1 + j by omega,
        pow_succ, pow_succ' _ j]
      generalize (ιU x : U) ^ i = a
      noncomm_ring
    rw [e]
    exact Submodule.add_mem _ (Submodule.add_mem _ h1 h2) h3

/-- `y x^n` is a combination of powers. -/
theorem ι_mul_pow_mem (n : ℕ) : ∀ x y : L, (ιU y : U) * (ιU x) ^ n ∈ powerSpan k L := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro x y
    have key : ∀ m j : ℕ, m + j = n + 1 →
        polar (ιU x : U) (ιU y) m * (ιU x) ^ j - (m : k) • ((ιU y : U) * (ιU x) ^ n) ∈
          powerSpan k L := by
      intro m
      induction m with
      | zero => intro j _; simp [polar]
      | succ m ihm =>
        intro j hj
        have h1 := ihm (j + 1) (by omega)
        have h2 := move_front (k := k) x m j (fun r hr z => ih r (by omega) x z) y
        rw [show m + j = n by omega] at h2
        have e : polar (ιU x : U) (ιU y) (m + 1) * (ιU x) ^ j -
            ((m + 1 : ℕ) : k) • ((ιU y : U) * (ιU x) ^ n) =
            (polar (ιU x : U) (ιU y) m * (ιU x) ^ (j + 1) - (m : k) • ((ιU y : U) * (ιU x) ^ n)) +
              ((ιU x : U) ^ m * ιU y * (ιU x) ^ j - ιU y * (ιU x) ^ n) := by
          rw [polar, Nat.cast_add, Nat.cast_one, add_smul, one_smul, add_mul, pow_succ' _ j,
            mul_assoc (polar _ _ _)]
          abel
        rw [e]
        exact Submodule.add_mem _ h1 h2
    have h := key (n + 1) 0 (by omega)
    rw [pow_zero, mul_one] at h
    have h' := Submodule.sub_mem _ (polar_mem_powerSpan (k := k) x y (n + 1)) h
    rw [sub_sub_cancel] at h'
    have h'' := Submodule.smul_mem _ (algebraMap ℚ k ((n + 1 : ℕ) : ℚ)⁻¹) h'
    rwa [smul_smul, ← map_natCast (algebraMap ℚ k), ← map_mul,
      inv_mul_cancel₀ (Nat.cast_ne_zero.2 n.succ_ne_zero), map_one, one_smul] at h''

/-- **`U(L)` is spanned by the powers of elements of `L`.** -/
theorem mem_powerSpan (a : U) : a ∈ powerSpan k L := by
  have hl : ∀ a b : U, b ∈ powerSpan k L → a * b ∈ powerSpan k L := by
    intro a
    let S : Subalgebra k U :=
      { carrier := {a | ∀ b ∈ powerSpan k L, a * b ∈ powerSpan k L}
        mul_mem' := fun {a a'} ha ha' b hb => by rw [mul_assoc]; exact ha _ (ha' _ hb)
        add_mem' := fun {a a'} ha ha' b hb => by
          rw [add_mul]; exact Submodule.add_mem _ (ha _ hb) (ha' _ hb)
        algebraMap_mem' := fun r b hb => by
          rw [← Algebra.smul_def]; exact Submodule.smul_mem _ _ hb }
    refine mem_of_ι S (fun y => ?_) a
    intro b hb
    induction hb using Submodule.span_induction with
    | mem b hb => obtain ⟨⟨x, n⟩, rfl⟩ := hb; exact ι_mul_pow_mem n x y
    | zero => rw [mul_zero]; exact Submodule.zero_mem _
    | add b c _ _ hb hc => rw [mul_add]; exact Submodule.add_mem _ hb hc
    | smul r b _ hb => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hb
  have h1 : (1 : U) ∈ powerSpan k L := by simpa using pow_mem_powerSpan (k := k) (0 : L) 0
  simpa using hl a 1 h1

/-- Two linear maps on `U(L)` that agree on powers are equal. -/
theorem powers_ext {M : Type*} [AddCommMonoid M] [Module k M] {f g : U →ₗ[k] M}
    (h : ∀ (x : L) (n : ℕ), f ((ιU x) ^ n) = g ((ιU x) ^ n)) (a : U) : f a = g a := by
  have ha := mem_powerSpan a
  induction ha using Submodule.span_induction with
  | mem b hb => obtain ⟨⟨x, n⟩, rfl⟩ := hb; exact h x n
  | zero => rw [map_zero, map_zero]
  | add b c _ _ hb hc => rw [map_add, map_add, hb, hc]
  | smul r b _ hb => rw [map_smul, map_smul, hb]

/-! ## The first Eulerian projection and the weight -/

omit [Algebra ℚ k] in
/-- `Δ(x^n) = Σ C(n, i) x^i ⊗ x^(n-i)`, inside a pair of linear maps followed by the product. -/
theorem mul_map_comul_pow (f g : U →ₗ[k] U) (x : L) (n : ℕ) :
    LinearMap.mul' k U (TensorProduct.map f g (comul k L ((ιU x) ^ n))) =
      ∑ m ∈ Finset.range (n + 1), (n.choose m : k) • (f ((ιU x) ^ m) * g ((ιU x) ^ (n - m))) := by
  have hc : Commute ((ιU x : U) ⊗ₜ[k] (1 : U)) ((1 : U) ⊗ₜ[k] (ιU x : U)) := by
    simp [commute_iff_eq, -UniversalEnvelopingAlgebra.ι_apply]
  rw [map_pow, comul_ι, hc.add_pow, map_sum, map_sum]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow, one_pow, one_pow,
    Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, ← nsmul_eq_mul', map_nsmul, map_nsmul,
    TensorProduct.map_tmul, LinearMap.mul'_apply, Nat.cast_smul_eq_nsmul]

/-- The Adams operation `x^n ↦ j^n x^n`: the `j`-th convolution power of the identity. -/
noncomputable def adams : ℕ → (U →ₗ[k] U)
  | 0 => (Algebra.linearMap k U) ∘ₗ (counit k L).toLinearMap
  | j + 1 => LinearMap.mul' k U ∘ₗ TensorProduct.map (adams j) LinearMap.id ∘ₗ (comul k L).toLinearMap

omit [Algebra ℚ k] in
theorem adams_pow (x : L) (n j : ℕ) : adams j ((ιU x : U) ^ n) = ((j : k) ^ n) • (ιU x : U) ^ n := by
  induction j generalizing n with
  | zero =>
    simp only [adams, LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_pow, counit_ι,
      Algebra.linearMap_apply, Nat.cast_zero, map_zero]
    rcases n with _ | n
    · simp
    · simp
  | succ j ih =>
    rw [adams, LinearMap.comp_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply,
      mul_map_comul_pow, Nat.cast_add, Nat.cast_one, add_pow, Finset.sum_smul]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [ih, LinearMap.id_apply, smul_mul_assoc, ← pow_add,
      Nat.add_sub_cancel' (Nat.lt_succ_iff.1 (Finset.mem_range.1 hm)), smul_smul, one_pow, mul_one,
      mul_comm]

/-- Approximations of `eul`. -/
noncomputable def eulAux (N : ℕ) : U →ₗ[k] U :=
  ∑ j ∈ Finset.range (N + 1), algebraMap ℚ k (linWeight N j) • adams j

theorem eulAux_pow (x : L) {n N : ℕ} (hn : n ≤ N) :
    eulAux N ((ιU x : U) ^ n) = if n = 1 then (ιU x : U) else 0 := by
  have h := congrArg (algebraMap ℚ k) (sum_linWeight hn)
  simp only [map_sum, map_mul, map_pow, map_natCast] at h
  rw [eulAux, LinearMap.sum_apply]
  simp only [LinearMap.smul_apply, adams_pow, smul_smul]
  rw [← Finset.sum_smul, h]
  split_ifs with h1
  · rw [map_one, one_smul, h1, pow_one]
  · rw [map_zero, zero_smul]

theorem exists_eul (a : U) : ∃ b : U, ∃ N₀ : ℕ, ∀ N ≥ N₀, eulAux N a = b := by
  have ha := mem_powerSpan a
  induction ha using Submodule.span_induction with
  | mem b hb => obtain ⟨⟨x, n⟩, rfl⟩ := hb; exact ⟨_, n, fun N hN => eulAux_pow x hN⟩
  | zero => exact ⟨0, 0, fun N _ => map_zero _⟩
  | add b c _ _ hb hc =>
    obtain ⟨b', M, hb⟩ := hb
    obtain ⟨c', M', hc⟩ := hc
    exact ⟨b' + c', max M M', fun N hN => by
      rw [map_add, hb N (le_trans (le_max_left _ _) hN), hc N (le_trans (le_max_right _ _) hN)]⟩
  | smul r b _ hb =>
    obtain ⟨b', M, hb⟩ := hb
    exact ⟨r • b', M, fun N hN => by rw [map_smul, hb N hN]⟩

theorem eul_unique {a b b' : U} (h : ∃ N₀ : ℕ, ∀ N ≥ N₀, eulAux N a = b)
    (h' : ∃ N₀ : ℕ, ∀ N ≥ N₀, eulAux N a = b') : b = b' := by
  obtain ⟨M, h⟩ := h
  obtain ⟨M', h'⟩ := h'
  exact (h _ (le_max_left M M')).symm.trans (h' _ (le_max_right M M'))

variable (k L) in
/-- **The first Eulerian projection** of `U(L)`: `x ↦ x` and `x^n ↦ 0` for `n ≠ 1`. -/
noncomputable def eul : U →ₗ[k] U where
  toFun a := (exists_eul a).choose
  map_add' a b := by
    refine eul_unique (exists_eul (a + b)).choose_spec ?_
    obtain ⟨M, hb⟩ := (exists_eul a).choose_spec
    obtain ⟨M', hc⟩ := (exists_eul b).choose_spec
    exact ⟨max M M', fun N hN => by
      rw [map_add, hb N (le_trans (le_max_left _ _) hN), hc N (le_trans (le_max_right _ _) hN)]⟩
  map_smul' r a := by
    refine eul_unique (exists_eul (r • a)).choose_spec ?_
    obtain ⟨M, hb⟩ := (exists_eul a).choose_spec
    exact ⟨M, fun N hN => by rw [map_smul, hb N hN, RingHom.id_apply]⟩

theorem eul_pow (x : L) (n : ℕ) :
    eul k L ((ιU x) ^ n) = if n = 1 then (ιU x : U) else 0 :=
  eul_unique (exists_eul _).choose_spec ⟨n, fun _ hN => eulAux_pow x hN⟩

theorem eul_one : eul k L 1 = 0 := by simpa using eul_pow (k := k) (0 : L) 0

variable (k L) in
/-- **The weight** `Σ eul(a') a''`, which multiplies `x^n` by `n`. -/
noncomputable def wt : U →ₗ[k] U :=
  LinearMap.mul' k U ∘ₗ TensorProduct.map (eul k L) LinearMap.id ∘ₗ (comul k L).toLinearMap

theorem wt_pow (x : L) (n : ℕ) : wt k L ((ιU x) ^ n) = (n : k) • (ιU x : U) ^ n := by
  rw [wt, LinearMap.comp_apply, LinearMap.comp_apply, AlgHom.toLinearMap_apply, mul_map_comul_pow]
  rcases n with _ | n
  · simp [eul_one]
  · rw [Finset.sum_eq_single 1 (fun m _ hm => by rw [eul_pow, if_neg hm, zero_mul, smul_zero])
      (fun h => absurd (Finset.mem_range.2 (by omega)) h), eul_pow, if_pos rfl, Nat.choose_one_right,
      LinearMap.id_apply, Nat.add_sub_cancel, ← pow_succ']

theorem wt_one : wt k L 1 = 0 := by simpa using wt_pow (k := k) (0 : L) 0

theorem counit_wt (a : U) : counit k L (wt k L a) = 0 := by
  refine powers_ext (f := (counit k L).toLinearMap ∘ₗ wt k L) (g := 0) (fun x n => ?_) a
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, AlgHom.toLinearMap_apply, wt_pow, map_smul,
    map_pow, counit_ι]
  rcases n with _ | n <;> simp

/-- The values of `eul` are primitive. -/
theorem comul_eul (a : U) : comul k L (eul k L a) = eul k L a ⊗ₜ[k] 1 + 1 ⊗ₜ[k] eul k L a := by
  refine powers_ext (f := (comul k L).toLinearMap ∘ₗ eul k L)
    (g := (TensorProduct.mk k U U).flip 1 ∘ₗ eul k L + TensorProduct.mk k U U 1 ∘ₗ eul k L)
    (fun x n => ?_) a
  simp only [LinearMap.comp_apply, LinearMap.add_apply, AlgHom.toLinearMap_apply, eul_pow,
    LinearMap.flip_apply, TensorProduct.mk_apply]
  split_ifs with h
  · rw [comul_ι]
  · simp

theorem counit_eul (a : U) : counit k L (eul k L a) = 0 := by
  refine powers_ext (f := (counit k L).toLinearMap ∘ₗ eul k L) (g := 0) (fun x n => ?_) a
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, AlgHom.toLinearMap_apply, eul_pow]
  split_ifs with h
  · rw [counit_ι]
  · simp

/-- `wt` is a coderivation. -/
theorem comul_wt (a : U) : comul k L (wt k L a) =
    TensorProduct.map (wt k L) LinearMap.id (comul k L a) +
      TensorProduct.map LinearMap.id (wt k L) (comul k L a) := by
  refine powers_ext (f := (comul k L).toLinearMap ∘ₗ wt k L)
    (g := TensorProduct.map (wt k L) LinearMap.id ∘ₗ (comul k L).toLinearMap +
      TensorProduct.map LinearMap.id (wt k L) ∘ₗ (comul k L).toLinearMap) (fun x n => ?_) a
  have hc : Commute ((ιU x : U) ⊗ₜ[k] (1 : U)) ((1 : U) ⊗ₜ[k] (ιU x : U)) := by
    simp [commute_iff_eq, -UniversalEnvelopingAlgebra.ι_apply]
  simp only [LinearMap.comp_apply, LinearMap.add_apply, AlgHom.toLinearMap_apply, wt_pow, map_smul,
    map_pow, comul_ι, hc.add_pow, map_sum, Finset.smul_sum]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun m hm => ?_
  rw [Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow, one_pow, one_pow,
    Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, ← nsmul_eq_mul', map_nsmul, map_nsmul,
    TensorProduct.map_tmul, TensorProduct.map_tmul, wt_pow, wt_pow, LinearMap.id_apply,
    LinearMap.id_apply, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', ← smul_add, ← add_smul,
    ← Nat.cast_add, Nat.add_sub_cancel' (Nat.lt_succ_iff.1 (Finset.mem_range.1 hm)), smul_comm]

/-- `eul` commutes with the adjoint action of `L`. -/
theorem eul_ad (y : L) (a : U) :
    eul k L (ιU y * a - a * ιU y) = ιU y * eul k L a - eul k L a * ιU y := by
  refine powers_ext
    (f := eul k L ∘ₗ (LinearMap.mulLeft k (ιU y : U) - LinearMap.mulRight k (ιU y : U)))
    (g := (LinearMap.mulLeft k (ιU y : U) - LinearMap.mulRight k (ιU y : U)) ∘ₗ eul k L)
    (fun x n => ?_) a
  simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.mulLeft_apply,
    LinearMap.mulRight_apply, eul_pow]
  have h := polar_eq_sum (k := k) (ιU x : U) (ιU ⁅y, x⁆) (Nat.le_succ n) (Nat.succ_pos n)
  have h' := polar_bracket (ιU x : U) (ιU y) n
  rw [← LieRing.of_associative_ring_bracket, ← LieHom.map_lie] at h'
  rw [← h']
  by_cases hn : n = 1
  · subst hn
    have := eul_pow (k := k) ⁅y, x⁆ 1
    rw [pow_one, if_pos rfl] at this
    rw [if_pos rfl, polar, polar, zero_mul, zero_add, pow_zero, one_mul, this, LieHom.map_lie,
      LieRing.of_associative_ring_bracket]
  · rw [if_neg hn, mul_zero, zero_mul, sub_zero, h, map_sum]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [map_smul, ← map_smul (UniversalEnvelopingAlgebra.ι k), ← map_add, eul_pow, if_neg hn, smul_zero]

/-- `wt` commutes with the adjoint action of `L`. -/
theorem wt_ad (y : L) (a : U) :
    wt k L (ιU y * a - a * ιU y) = ιU y * wt k L a - wt k L a * ιU y := by
  refine powers_ext
    (f := wt k L ∘ₗ (LinearMap.mulLeft k (ιU y : U) - LinearMap.mulRight k (ιU y : U)))
    (g := (LinearMap.mulLeft k (ιU y : U) - LinearMap.mulRight k (ιU y : U)) ∘ₗ wt k L)
    (fun x n => ?_) a
  simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.mulLeft_apply,
    LinearMap.mulRight_apply, wt_pow, mul_smul_comm, smul_mul_assoc, ← smul_sub]
  have h := polar_eq_sum (k := k) (ιU x : U) (ιU ⁅y, x⁆) (Nat.le_succ n) (Nat.succ_pos n)
  have h' := polar_bracket (ιU x : U) (ιU y) n
  rw [← LieRing.of_associative_ring_bracket, ← LieHom.map_lie] at h'
  rw [← h', h, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul, ← map_smul (UniversalEnvelopingAlgebra.ι k), ← map_add, wt_pow, smul_comm]

end Envelope

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
