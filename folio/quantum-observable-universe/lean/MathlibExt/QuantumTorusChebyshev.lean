import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.LinearCombination

/-!
# The Chebyshev polynomial of a three-term quantum trace at a root of unity

Let `a` be a unit and `b` an element of a ring, with `a b = Q b a` for a central `Q`. When `Q` is a root of the `N`-th cyclotomic
polynomial, the normalised Chebyshev polynomial `C_N`, given by `C_N (x + x⁻¹) = x^N + x^(-N)`, satisfies
`C_N (a + a⁻¹ + b) = a^N + a^(-N) + b^N` (`chebyshev_three_terms`). Every other monomial cancels.

The proof is a telescoping of generating functions. Put `G_j = ∑ᵢ g(i,j) xⁱ tⁱ` with Gaussian binomials `g(i,j)`, so that
`G_j (1 - Q^j x t) = G_{j-1}`. The series `∑ⱼ b^j t^j G_j(a) G'_j(a⁻¹)` is then the inverse of `1 - (a + a⁻¹ + b) t + t²`, which is the
generating function of the Chebyshev polynomials `S_n` of the second kind. Then `C_N = S_N - S_(N-2)`, and the coefficient of
`b^j`, `0 < j < N`, is a difference of products of Gaussian binomials that vanishes at a primitive `N`-th root of unity.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumTorusChebyshev

open PowerSeries

section Gauss

variable {K : Type*} [CommRing K]

/-- The Gaussian binomial `[i + j, j]`, by the Pascal rule. -/
def g (Q : K) : ℕ → ℕ → K
  | 0, _ => 1
  | _ + 1, 0 => 1
  | i + 1, j + 1 => Q ^ (j + 1) * g Q i (j + 1) + g Q (i + 1) j

@[simp] theorem g_zero_left (Q : K) (j : ℕ) : g Q 0 j = 1 := by cases j <;> simp [g]
@[simp] theorem g_zero_right (Q : K) (i : ℕ) : g Q i 0 = 1 := by cases i <;> simp [g]
theorem g_succ (Q : K) (i j : ℕ) : g Q (i + 1) (j + 1) = Q ^ (j + 1) * g Q i (j + 1) + g Q (i + 1) j := by rw [g]

theorem map_g {L : Type*} [CommRing L] (f : K →+* L) (Q : K) (i j : ℕ) : f (g Q i j) = g (f Q) i j := by
  induction i generalizing j with
  | zero => simp
  | succ i hi =>
    induction j with
    | zero => simp
    | succ j hj => rw [g_succ, g_succ, map_add, map_mul, map_pow, hi, hj]

/-- The two ratios of neighbouring Gaussian binomials. -/
theorem g_ratio (Q : K) (i : ℕ) : (∀ j, (1 - Q ^ (i + 1)) * g Q (i + 1) j = (1 - Q ^ (i + j + 1)) * g Q i j) ∧
    ∀ j, (1 - Q ^ (j + 1)) * g Q i (j + 1) = (1 - Q ^ (i + j + 1)) * g Q i j := by
  have step : ∀ i, (∀ j, (1 - Q ^ (j + 1)) * g Q i (j + 1) = (1 - Q ^ (i + j + 1)) * g Q i j) →
      ∀ j, (1 - Q ^ (i + 1)) * g Q (i + 1) j = (1 - Q ^ (i + j + 1)) * g Q i j := fun i h j => by
    induction j with
    | zero => simp
    | succ j hj => rw [g_succ]; linear_combination hj - h j
  induction i with
  | zero => exact ⟨step 0 (by simp), by simp⟩
  | succ i hi =>
    have h2 : ∀ j, (1 - Q ^ (j + 1)) * g Q (i + 1) (j + 1) = (1 - Q ^ (i + 1 + j + 1)) * g Q (i + 1) j := fun j => by
      rw [g_succ]; linear_combination Q ^ (j + 1) * hi.2 j - Q ^ (j + 1) * hi.1 j
    exact ⟨step _ h2, h2⟩

/-- The coefficient of `b^j a^i a⁻^i'` in `S_N - S_(N-2)`. -/
def cf (Q Q' : K) (j i i' : ℕ) : K :=
  g Q i j * g Q' i' j - if i = 0 ∨ i' = 0 then 0 else g Q (i - 1) j * g Q' (i' - 1) j

/-- In a domain with a primitive root of unity the coefficient vanishes. -/
theorem cf_domain [IsDomain K] {Q Q' : K} {N : ℕ} (hQ : IsPrimitiveRoot Q N) (hQ' : Q * Q' = 1) {j i i' : ℕ} (hj : 0 < j) (hjN : j < N)
    (h : i + i' + j = N) : cf Q Q' j i i' = 0 := by
  have hN := hQ.pow_eq_one
  have inv : ∀ n, Q ^ n * Q' ^ n = 1 := fun n => by rw [← mul_pow, hQ', one_pow]
  have hN' : Q' ^ N = 1 := by have := inv N; rwa [hN, one_mul] at this
  have ne : ∀ m, 0 < m → m < N → 1 - Q ^ m ≠ 0 := fun m h0 h1 e => hQ.pow_ne_one_of_pos_of_lt h0.ne' h1 (sub_eq_zero.1 e).symm
  have ne' : ∀ m, 0 < m → m < N → 1 - Q' ^ m ≠ 0 := fun m h0 h1 e => ne m h0 h1 (by
    have := inv m; rw [← sub_eq_zero.1 e, mul_one] at this; rw [this, sub_self])
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · obtain ⟨k, rfl⟩ : ∃ k, i' = k + 1 := ⟨i' - 1, by omega⟩
    have r := (g_ratio Q' k).1 j
    rw [show k + j + 1 = N by omega, hN', sub_self, zero_mul] at r
    simp [cf, (mul_eq_zero.1 r).resolve_left (ne' _ (by omega) (by omega))]
  rcases Nat.eq_zero_or_pos i' with rfl | hi'
  · obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    have r := (g_ratio Q k).1 j
    rw [show k + j + 1 = N by omega, hN, sub_self, zero_mul] at r
    simp [cf, (mul_eq_zero.1 r).resolve_left (ne _ (by omega) (by omega))]
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
  obtain ⟨l, rfl⟩ : ∃ l, i' = l + 1 := ⟨i' - 1, by omega⟩
  have r := (g_ratio Q k).1 j
  have s := (g_ratio Q' l).1 j
  have e1 : Q ^ (k + j + 1) = Q' ^ (l + 1) := by
    have a1 := inv (l + 1)
    have a2 : Q ^ (k + j + 1) * Q ^ (l + 1) = 1 := by rw [← pow_add, show k + j + 1 + (l + 1) = N by omega, hN]
    linear_combination -Q ^ (k + j + 1) * a1 + Q' ^ (l + 1) * a2
  have e2 : Q' ^ (l + j + 1) = Q ^ (k + 1) := by
    have a1 := inv (k + 1)
    have a2 : Q' ^ (l + j + 1) * Q' ^ (k + 1) = 1 := by rw [← pow_add, show l + j + 1 + (k + 1) = N by omega, hN']
    linear_combination -Q' ^ (l + j + 1) * a1 + Q ^ (k + 1) * a2
  rw [e1] at r; rw [e2] at s
  have t : (1 - Q ^ (k + 1)) * (1 - Q' ^ (l + 1)) * cf Q Q' j (k + 1) (l + 1) = 0 := by
    simp only [cf, Nat.succ_ne_zero, or_self, if_false, Nat.add_sub_cancel]
    linear_combination (1 - Q' ^ (l + 1)) * g Q' (l + 1) j * r + (1 - Q' ^ (l + 1)) * g Q k j * s
  exact (mul_eq_zero.1 t).resolve_left (mul_ne_zero (ne _ (by omega) (by omega)) (ne' _ (by omega) (by omega)))

/-- The coefficient vanishes in every commutative ring in which `Q` is a root of the cyclotomic polynomial. -/
theorem cf_eq_zero {Q Q' : K} {N : ℕ} (hQ : (Polynomial.cyclotomic N K).IsRoot Q) (hQ' : Q * Q' = 1) {j i i' : ℕ}
    (hj : 0 < j) (hjN : j < N) (h : i + i' + j = N) : cf Q Q' j i i' = 0 := by
  have hN : 0 < N := by omega
  let P := Polynomial.cyclotomic N ℤ
  haveI : Fact (Irreducible P) := ⟨Polynomial.cyclotomic.irreducible hN⟩
  haveI : IsDomain (AdjoinRoot P) := AdjoinRoot.isDomain_of_prime (Polynomial.cyclotomic.irreducible hN).prime
  have hr : (Polynomial.cyclotomic N (AdjoinRoot P)).IsRoot (AdjoinRoot.root P) := by
    have := AdjoinRoot.eval₂_root P
    rwa [Polynomial.IsRoot, ← Polynomial.map_cyclotomic N (AdjoinRoot.of P), Polynomial.eval_map]
  haveI : NeZero ((N : ℕ) : AdjoinRoot P) := by
    haveI : CharZero (AdjoinRoot P) := by
      refine charZero_of_injective_algebraMap (R := ℤ) (AdjoinRoot.of.injective_of_degree_ne_zero ?_)
      exact (Polynomial.degree_cyclotomic_pos N ℤ hN).ne'
    exact ⟨Nat.cast_ne_zero.2 hN.ne'⟩
  have prim : IsPrimitiveRoot (AdjoinRoot.root P) N := (Polynomial.isRoot_cyclotomic_iff).1 hr
  have hinv : AdjoinRoot.root P * AdjoinRoot.root P ^ (N - 1) = 1 := by
    rw [← pow_succ', Nat.sub_add_cancel hN, prim.pow_eq_one]
  have e := cf_domain prim hinv hj hjN h
  let f : AdjoinRoot P →+* K := AdjoinRoot.lift (Int.castRingHom K) Q (by
    rw [← Polynomial.eval_map, Polynomial.map_cyclotomic]; exact hQ)
  have fQ : f (AdjoinRoot.root P) = Q := AdjoinRoot.lift_root _
  have fQ' : f (AdjoinRoot.root P ^ (N - 1)) = Q' := by
    have t := congrArg f hinv
    rw [map_mul, fQ, map_one] at t
    linear_combination Q' * t - f (AdjoinRoot.root P ^ (N - 1)) * hQ'
  have := congrArg f e
  rw [map_zero, cf, map_sub, map_mul, map_g, map_g, fQ, fQ'] at this
  refine Eq.trans ?_ this
  rw [cf]
  split_ifs
  · rw [map_zero]
  · rw [map_mul, map_g, map_g, fQ, fQ']

end Gauss

section Series

variable {K : Type*} [CommRing K] {L : Type*} [CommRing L] [Algebra K L]

/-- `∑ᵢ [i+j, j] xⁱ tⁱ`. -/
noncomputable def G (Q : K) (x : L) (j : ℕ) : L⟦X⟧ := PowerSeries.mk fun i => algebraMap K L (g Q i j) * x ^ i

theorem G_zero (Q : K) (x : L) : G Q x 0 * (1 - PowerSeries.C x * X) = 1 := by
  ext n
  rw [mul_sub, mul_one, map_sub, ← mul_assoc]
  cases n with
  | zero => simp [G]
  | succ n => rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mul_C]; simp [G, PowerSeries.coeff_one]; ring

theorem G_succ (Q : K) (x : L) (j : ℕ) : G Q x (j + 1) * (1 - PowerSeries.C (algebraMap K L Q ^ (j + 1) * x) * X) = G Q x j := by
  ext n
  rw [mul_sub, mul_one, map_sub, ← mul_assoc]
  cases n with
  | zero => simp [G]
  | succ n =>
    rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mul_C]
    simp only [G, PowerSeries.coeff_mk, g_succ, map_add, map_mul, map_pow]
    ring

/-- The product of the two series. -/
noncomputable def F (Q Q' : K) (x x' : L) (j : ℕ) : L⟦X⟧ := G Q x j * G Q' x' j

/-- The coefficient of `b^j` in degree `j + m`. -/
noncomputable def e (Q Q' : K) (x x' : L) (j m : ℕ) : L := PowerSeries.coeff m (F Q Q' x x' j)

/-- The linear coefficient of the `j`-th denominator. -/
def lin (Q Q' : K) (x x' : L) (j : ℕ) : L := algebraMap K L Q ^ j * x + algebraMap K L Q' ^ j * x'

variable {Q Q' : K} {x x' : L} (hQ : Q * Q' = 1) (hx : x * x' = 1)

theorem e_sum (j m : ℕ) : e Q Q' x x' j m =
    ∑ p ∈ Finset.antidiagonal m, algebraMap K L (g Q p.1 j * g Q' p.2 j) * (x ^ p.1 * x' ^ p.2) := by
  rw [e, F, PowerSeries.coeff_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  simp only [G, PowerSeries.coeff_mk, map_mul]; ring

theorem e_zero_right (j : ℕ) : e Q Q' x x' j 0 = 1 := by simp [e_sum]

include hQ hx in
theorem den (j : ℕ) : (1 - PowerSeries.C (algebraMap K L Q ^ j * x) * X) * (1 - PowerSeries.C (algebraMap K L Q' ^ j * x') * X) =
    1 - PowerSeries.C (lin Q Q' x x' j) * X + X ^ 2 := by
  have h : (algebraMap K L Q ^ j * x) * (algebraMap K L Q' ^ j * x') = 1 := by
    rw [mul_mul_mul_comm, hx, ← mul_pow, ← map_mul, hQ, map_one, one_pow, one_mul]
  have h' := congrArg (PowerSeries.C) h
  rw [map_mul, map_one] at h'
  rw [lin, map_add]
  linear_combination X ^ 2 * h'

/-- `t` times and `t²` times the coefficients, and the coefficients of the series before. -/
noncomputable def p1 (Q Q' : K) (x x' : L) (j : ℕ) : ℕ → L
  | 0 => 0
  | m + 1 => lin Q Q' x x' j * e Q Q' x x' j m
@[inherit_doc p1] noncomputable def p2 (Q Q' : K) (x x' : L) (j : ℕ) : ℕ → L
  | 0 => 0
  | 1 => 0
  | m + 2 => e Q Q' x x' j m
@[inherit_doc p1] noncomputable def p3 (Q Q' : K) (x x' : L) : ℕ → ℕ → L
  | 0, _ => 0
  | j + 1, m => e Q Q' x x' j m

theorem coeff_den (f : L⟦X⟧) (c : L) (m : ℕ) : PowerSeries.coeff (m + 2) (f * (1 - PowerSeries.C c * X + X ^ 2)) =
    PowerSeries.coeff (m + 2) f - c * PowerSeries.coeff (m + 1) f + PowerSeries.coeff m f := by
  rw [mul_add, mul_sub, mul_one, map_add, map_sub, ← mul_assoc, PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mul_C,
    PowerSeries.coeff_mul_X_pow]
  ring

theorem coeff_den_one (f : L⟦X⟧) (c : L) : PowerSeries.coeff 1 (f * (1 - PowerSeries.C c * X + X ^ 2)) =
    PowerSeries.coeff 1 f - c * PowerSeries.coeff 0 f := by
  rw [mul_add, mul_sub, mul_one, map_add, map_sub, ← mul_assoc, PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mul_C,
    PowerSeries.coeff_mul_X_pow']
  simp; ring

include hQ hx in
theorem e_rec (j m : ℕ) (h : j ≠ 0 ∨ m ≠ 0) :
    e Q Q' x x' j m = p1 Q Q' x x' j m - p2 Q Q' x x' j m + p3 Q Q' x x' j m := by
  have hF : F Q Q' x x' j * (1 - PowerSeries.C (lin Q Q' x x' j) * X + X ^ 2) =
      match j with
      | 0 => 1
      | j + 1 => F Q Q' x x' j := by
    rw [← den hQ hx, F]
    cases j with
    | zero =>
      have a := G_zero (L := L) Q x
      have b := G_zero (L := L) Q' x'
      simp only [pow_zero, one_mul]
      linear_combination (G Q' x' 0 * (1 - PowerSeries.C x' * X)) * a + b
    | succ j =>
      have a := G_succ (L := L) Q x j
      have b := G_succ (L := L) Q' x' j
      simp only [F]
      linear_combination (G Q' x' (j + 1) * (1 - PowerSeries.C (algebraMap K L Q' ^ (j + 1) * x') * X)) * a + G Q x j * b
  match m with
  | 0 =>
    obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    simp [p1, p2, p3, e_zero_right]
  | 1 =>
    have t := congrArg (PowerSeries.coeff 1) hF
    rw [coeff_den_one] at t
    cases j with
    | zero => simp only [p1, p2, p3, e]; simp [PowerSeries.coeff_one] at t ⊢; linear_combination t
    | succ j => simp only [p1, p2, p3, e]; simp only at t; linear_combination t
  | m + 2 =>
    have t := congrArg (PowerSeries.coeff (m + 2)) hF
    rw [coeff_den] at t
    cases j with
    | zero => simp only [p1, p2, p3, e]; simp [PowerSeries.coeff_one] at t ⊢; linear_combination t
    | succ j => simp only [p1, p2, p3, e]; simp only at t; linear_combination t

include hx in
/-- The difference `e - t² e` has the coefficients `cf`. -/
theorem e_sub (j m : ℕ) : e Q Q' x x' j m - p2 Q Q' x x' j m =
    ∑ p ∈ Finset.antidiagonal m, algebraMap K L (cf Q Q' j p.1 p.2) * (x ^ p.1 * x' ^ p.2) := by
  have k : p2 Q Q' x x' j m = ∑ p ∈ Finset.antidiagonal m,
      algebraMap K L (if p.1 = 0 ∨ p.2 = 0 then 0 else g Q (p.1 - 1) j * g Q' (p.2 - 1) j) * (x ^ p.1 * x' ^ p.2) := by
    match m with
    | 0 => simp [p2]
    | 1 => simp [p2, Finset.Nat.antidiagonal_succ]
    | m + 2 =>
      rw [Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_succ', p2, e_sum]
      simp only [true_or, or_true, if_true, map_zero, zero_mul, zero_add, Nat.succ_ne_zero, or_self, if_false, Nat.add_sub_cancel]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [pow_succ, pow_succ]
      linear_combination -(algebraMap K L (g Q p.1 j * g Q' p.2 j) * (x ^ p.1 * x' ^ p.2)) * hx
  rw [k, e_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [cf, map_sub]; ring

end Series

section Ring

variable {K : Type*} [CommRing K] {L : Type*} [CommRing L] [Algebra K L] {A : Type*} [Ring A] [Algebra K A]
variable {Q Q' : K} {x x' : L} (hQ : Q * Q' = 1) (hx : x * x' = 1) (φ : L →ₐ[K] A) (b : A)

/-- The expansion of the Chebyshev polynomial of the second kind. -/
noncomputable def u (Q Q' : K) (x x' : L) (φ : L →ₐ[K] A) (b : A) (n : ℕ) : A :=
  ∑ p ∈ Finset.antidiagonal n, b ^ p.1 * φ (e Q Q' x x' p.1 p.2)

variable (h1 : φ x * b = Q • (b * φ x)) (h2 : φ x' * b = Q' • (b * φ x'))

include h1 h2 in
theorem T_mul (j : ℕ) (c : L) : (φ x + φ x' + b) * (b ^ j * φ c) = b ^ j * φ (lin Q Q' x x' j * c) + b ^ (j + 1) * φ c := by
  have key : ∀ (P : K) (y : L), φ y * b = P • (b * φ y) → ∀ j, φ y * b ^ j = P ^ j • (b ^ j * φ y) := by
    intro P y h j
    induction j with
    | zero => simp
    | succ j hj =>
      rw [pow_succ, ← mul_assoc, hj, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, ← mul_assoc, ← pow_succ]
  have l : φ (lin Q Q' x x' j * c) = Q ^ j • (φ x * φ c) + Q' ^ j • (φ x' * φ c) := by
    rw [lin, add_mul, map_add, ← map_pow, ← map_pow, mul_assoc, mul_assoc, ← Algebra.smul_def, ← Algebra.smul_def, map_smul, map_smul,
      map_mul, map_mul]
  rw [l, add_mul, add_mul, ← mul_assoc, key Q x h1, ← mul_assoc, key Q' x' h2, ← mul_assoc, ← pow_succ', mul_add, mul_smul_comm,
    mul_smul_comm, smul_mul_assoc, smul_mul_assoc, mul_assoc, mul_assoc]

theorem sum_p2 (n : ℕ) : ∑ p ∈ Finset.antidiagonal (n + 2), b ^ p.1 * φ (p2 Q Q' x x' p.1 p.2) = u Q Q' x x' φ b n := by
  rw [Finset.Nat.sum_antidiagonal_succ', Finset.Nat.sum_antidiagonal_succ']
  change b ^ (n + 1 + 1) * φ 0 + (b ^ (n + 1) * φ 0 + _) = _
  rw [map_zero, mul_zero, mul_zero, zero_add, zero_add]; rfl

include hQ hx h1 h2 in
theorem u_rec (n : ℕ) : u Q Q' x x' φ b (n + 2) = (φ x + φ x' + b) * u Q Q' x x' φ b (n + 1) - u Q Q' x x' φ b n := by
  have s : u Q Q' x x' φ b (n + 2) = ∑ p ∈ Finset.antidiagonal (n + 2), b ^ p.1 * φ (p1 Q Q' x x' p.1 p.2) -
      ∑ p ∈ Finset.antidiagonal (n + 2), b ^ p.1 * φ (p2 Q Q' x x' p.1 p.2) +
      ∑ p ∈ Finset.antidiagonal (n + 2), b ^ p.1 * φ (p3 Q Q' x x' p.1 p.2) := by
    rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun p hp => ?_
    have := Finset.mem_antidiagonal.1 hp
    rw [e_rec hQ hx p.1 p.2 (by omega), map_add, map_sub, mul_add, mul_sub]
  have t : (φ x + φ x' + b) * u Q Q' x x' φ b (n + 1) = ∑ p ∈ Finset.antidiagonal (n + 1), b ^ p.1 *
      φ (lin Q Q' x x' p.1 * e Q Q' x x' p.1 p.2) + ∑ p ∈ Finset.antidiagonal (n + 1), b ^ (p.1 + 1) * φ (e Q Q' x x' p.1 p.2) := by
    rw [u, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun p _ => T_mul φ b h1 h2 _ _
  have t1 : ∑ p ∈ Finset.antidiagonal (n + 2), b ^ p.1 * φ (p1 Q Q' x x' p.1 p.2) =
      ∑ p ∈ Finset.antidiagonal (n + 1), b ^ p.1 * φ (lin Q Q' x x' p.1 * e Q Q' x x' p.1 p.2) := by
    rw [Finset.Nat.sum_antidiagonal_succ']
    change b ^ (n + 1 + 1) * φ 0 + _ = _
    rw [map_zero, mul_zero, zero_add]; rfl
  have t3 : ∑ p ∈ Finset.antidiagonal (n + 2), b ^ p.1 * φ (p3 Q Q' x x' p.1 p.2) =
      ∑ p ∈ Finset.antidiagonal (n + 1), b ^ (p.1 + 1) * φ (e Q Q' x x' p.1 p.2) := by
    rw [Finset.Nat.sum_antidiagonal_succ]
    change b ^ 0 * φ 0 + _ = _
    rw [map_zero, mul_zero, zero_add]; rfl
  rw [s, t, t1, t3, sum_p2]
  abel

theorem u_zero : u Q Q' x x' φ b 0 = 1 := by simp [u, e_zero_right]

include hQ hx in
theorem u_one : u Q Q' x x' φ b 1 = φ x + φ x' + b := by
  simp [u, Finset.Nat.antidiagonal_succ, e_zero_right, e_rec hQ hx 0 1 (by simp), p1, p2, p3, lin]

include hQ hx h1 h2 in
theorem aeval_S (n : ℕ) : Polynomial.aeval (φ x + φ x' + b) (Polynomial.Chebyshev.S K n) = u Q Q' x x' φ b n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [u_zero]
  | one => simp [u_one hQ hx]
  | more n a c =>
    rw [u_rec hQ hx φ b h1 h2, ← a, ← c]
    push_cast
    rw [Polynomial.Chebyshev.S_add_two]
    simp

/-- `C_n = S_n - S_(n-2)`. -/
theorem C_eq (n : ℤ) : Polynomial.Chebyshev.C K (n + 2) = Polynomial.Chebyshev.S K (n + 2) - Polynomial.Chebyshev.S K n := by
  rw [Polynomial.Chebyshev.C_eq_S_sub_X_mul_S, Polynomial.Chebyshev.S_add_two, show n + 2 - 1 = n + 1 by ring]
  ring

include hQ hx h1 h2 in
/-- **The three-term Chebyshev identity** at a root of the cyclotomic polynomial. -/
theorem chebyshev_aux {N : ℕ} (hN : 0 < N) (hc : (Polynomial.cyclotomic N K).IsRoot Q) :
    Polynomial.aeval (φ x + φ x' + b) (Polynomial.Chebyshev.C K N) = φ x ^ N + φ x' ^ N + b ^ N := by
  have main : Polynomial.aeval (φ x + φ x' + b) (Polynomial.Chebyshev.C K N) =
      ∑ p ∈ Finset.antidiagonal N, b ^ p.1 * φ (e Q Q' x x' p.1 p.2 - p2 Q Q' x x' p.1 p.2) := by
    simp only [map_sub, mul_sub, Finset.sum_sub_distrib]
    match N, hN with
    | 1, _ =>
      have := u_one hQ hx φ b
      rw [u] at this
      rw [this]; simp [Finset.Nat.antidiagonal_succ, p2]
    | n + 2, _ =>
      have := C_eq (K := K) n
      push_cast
      rw [this, map_sub, aeval_S hQ hx φ b h1 h2 n]
      have := aeval_S hQ hx φ b h1 h2 (n + 2)
      push_cast at this
      rw [this, sum_p2]; rfl
  rw [main]
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  rw [Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, Finset.sum_range_succ,
    Finset.sum_eq_zero]
  · have e0 : e Q Q' x x' 0 (n + 1) - p2 Q Q' x x' 0 (n + 1) = x ^ (n + 1) + x' ^ (n + 1) := by
      rw [e_sub hx]
      cases n with
      | zero => simp [Finset.Nat.antidiagonal_succ, cf]; ring
      | succ n =>
        rw [Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_succ']
        simp [cf]; ring
    simp only
    rw [e0, Nat.sub_self, e_zero_right, show p2 Q Q' x x' (n + 1) 0 = 0 from rfl]
    simp
  · intro j hj
    have hj := Finset.mem_range.1 hj
    simp only
    rw [e_sub hx, Finset.sum_eq_zero, map_zero, mul_zero]
    intro p hp
    have := Finset.mem_antidiagonal.1 hp
    rw [cf_eq_zero hc hQ (by omega) (by omega) (by omega), map_zero, zero_mul]

end Ring

/-- **The three-term Chebyshev identity.** `K` is any commutative ring, `A` any `K`-algebra. -/
theorem chebyshev_three_terms {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {N : ℕ} (hN : 0 < N) {Q Q' : K} (hQ : Q * Q' = 1)
    (hc : (Polynomial.cyclotomic N K).IsRoot Q) (a : Aˣ) (b : A) (h : a * b = Q • (b * a)) :
    Polynomial.aeval (a + ↑a⁻¹ + b : A) (Polynomial.Chebyshev.C K N) = (a : A) ^ N + (↑a⁻¹ : A) ^ N + b ^ N := by
  let φ : LaurentPolynomial K →ₐ[K] A := AddMonoidAlgebra.lift K A ℤ ((Units.coeHom A).comp (zpowersHom Aˣ a))
  have f1 : φ (LaurentPolynomial.T 1) = a := by
    exact (AddMonoidAlgebra.lift_single _ _ _).trans (by simp)
  have f2 : φ (LaurentPolynomial.T (-1)) = (↑a⁻¹ : A) := by
    exact (AddMonoidAlgebra.lift_single _ _ _).trans (by simp)
  have h' : (↑a⁻¹ : A) * b = Q' • (b * ↑a⁻¹) := by
    have t := congrArg (fun y => Q' • ((↑a⁻¹ : A) * y * ↑a⁻¹)) h
    simp only [mul_smul_comm, smul_mul_assoc, smul_smul, mul_comm Q' Q, hQ, one_smul] at t
    rw [← mul_assoc, Units.inv_mul, one_mul, mul_assoc, mul_assoc, Units.mul_inv, mul_one] at t
    exact t.symm
  have := chebyshev_aux (L := LaurentPolynomial K) (x := LaurentPolynomial.T 1) (x' := LaurentPolynomial.T (-1)) hQ
    (by rw [← LaurentPolynomial.T_add]; simp) φ b (by rw [f1]; exact h) (by rw [f2]; exact h') hN hc
  rwa [f1, f2] at this

end MathlibExt.QuantumTorusChebyshev
