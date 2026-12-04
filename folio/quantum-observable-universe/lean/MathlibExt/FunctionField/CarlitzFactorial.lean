import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Data.Nat.Digits.Defs

/-!
# The Carlitz factorial

Archimedean step: none (∞-adic completion of F_q(θ))

Over `A = R[X]` (in the application `R = F_q`, `X = θ`), Carlitz's

* `[i] = X^{q^i} − X`,
* `D_i = ∏_{j<i} (X^{q^i} − X^{q^j})`, the product of the monic polynomials of degree `i`
  (Carlitz 1935),
* `Π(n) = ∏_i D_i^{n_i}` for `n = Σ n_i q^i` in base `q`,

the function-field factorial of Carlitz ("On certain functions connected with polynomials in a
Galois field", Duke Math. J. 1 (1935)) and Goss (*Basic Structures of Function Field Arithmetic*,
Springer 1996, Ch. 9). Proved here, by algebra only:

* `carlitzD_succ'`: `D_{i+1} = [i+1] · D_i^q` when `q = p^n` and `R` has characteristic `p`
  (Frobenius on differences);
* `D_i` is monic of degree `i q^i`; `Π(n)` is monic of degree `Σ n_i i q^i`;
* `Π(n) = 1` for `n < q`.

Sorry-free, axiom-free.
-/

open Polynomial

namespace QOU.MathlibExt.FunctionField

variable {R : Type*} [CommRing R]

/-- `[i] = X^{q^i} − X`. -/
noncomputable def carlitzBracket (q i : ℕ) : R[X] := X ^ (q ^ i) - X

/-- `D_i = ∏_{j<i} (X^{q^i} − X^{q^j})`. -/
noncomputable def carlitzD (q i : ℕ) : R[X] :=
  ∏ j ∈ Finset.range i, (X ^ (q ^ i) - X ^ (q ^ j))

@[simp] theorem carlitzD_zero (q : ℕ) : carlitzD (R := R) q 0 = 1 := by simp [carlitzD]

/-- Frobenius form of the Carlitz recursion. -/
theorem carlitzD_succ (p n i : ℕ) [Fact p.Prime] [CharP R p] :
    carlitzD (R := R) (p ^ n) (i + 1) =
      (∏ j ∈ Finset.range i, (X ^ ((p ^ n) ^ i) - X ^ ((p ^ n) ^ j))) ^ (p ^ n) *
        carlitzBracket (p ^ n) (i + 1) := by
  unfold carlitzD carlitzBracket
  rw [Finset.prod_range_succ', ← Finset.prod_pow]
  congr 1
  · refine Finset.prod_congr rfl fun j _ => ?_
    rw [sub_pow_expChar_pow]; simp only [← pow_mul, ← pow_add, mul_add, mul_one]
  · simp

/-- **Carlitz recursion** `D_{i+1} = [i+1] · D_i^q`. -/
theorem carlitzD_succ' (p n i : ℕ) [Fact p.Prime] [CharP R p] :
    carlitzD (R := R) (p ^ n) (i + 1) =
      carlitzBracket (p ^ n) (i + 1) * carlitzD (p ^ n) i ^ (p ^ n) := by
  rw [carlitzD_succ, mul_comm]; rfl

theorem monic_X_pow_sub_X_pow [Nontrivial R] {a b : ℕ} (h : b < a) :
    (X ^ a - X ^ b : R[X]).Monic :=
  monic_X_pow_sub (by rw [degree_X_pow]; exact_mod_cast h)

theorem natDegree_X_pow_sub_X_pow [Nontrivial R] {a b : ℕ} (h : b < a) :
    (X ^ a - X ^ b : R[X]).natDegree = a := by
  rw [natDegree_sub_eq_left_of_natDegree_lt] <;> simp [h]

theorem carlitzD_monic [Nontrivial R] {q : ℕ} (hq : 1 < q) (i : ℕ) :
    (carlitzD (R := R) q i).Monic :=
  monic_prod_of_monic _ _ fun _ hj =>
    monic_X_pow_sub_X_pow (Nat.pow_lt_pow_right hq (Finset.mem_range.mp hj))

theorem carlitzD_natDegree [Nontrivial R] {q : ℕ} (hq : 1 < q) (i : ℕ) :
    (carlitzD (R := R) q i).natDegree = i * q ^ i := by
  unfold carlitzD
  rw [natDegree_prod_of_monic _ _ fun j hj =>
    monic_X_pow_sub_X_pow (Nat.pow_lt_pow_right hq (Finset.mem_range.mp hj))]
  rw [Finset.sum_congr rfl fun j hj =>
    natDegree_X_pow_sub_X_pow (R := R) (Nat.pow_lt_pow_right hq (Finset.mem_range.mp hj))]
  simp

/-- **Carlitz factorial** `Π(n) = ∏_i D_i^{n_i}`, `n_i` the base-`q` digits of `n`. -/
noncomputable def carlitzFactorial (q n : ℕ) : R[X] :=
  ∏ i ∈ Finset.range (Nat.digits q n).length, carlitzD q i ^ ((Nat.digits q n).getD i 0)

theorem carlitzFactorial_monic [Nontrivial R] {q : ℕ} (hq : 1 < q) (n : ℕ) :
    (carlitzFactorial (R := R) q n).Monic :=
  monic_prod_of_monic _ _ fun i _ => (carlitzD_monic hq i).pow _

theorem carlitzFactorial_natDegree [Nontrivial R] {q : ℕ} (hq : 1 < q) (n : ℕ) :
    (carlitzFactorial (R := R) q n).natDegree =
      ∑ i ∈ Finset.range (Nat.digits q n).length, (Nat.digits q n).getD i 0 * (i * q ^ i) := by
  unfold carlitzFactorial
  rw [natDegree_prod_of_monic _ _ fun i _ => (carlitzD_monic hq i).pow _]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [(carlitzD_monic hq i).natDegree_pow, carlitzD_natDegree hq]

theorem carlitzFactorial_of_lt {q n : ℕ} (hn : n < q) :
    carlitzFactorial (R := R) q n = 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hpos
  · simp [carlitzFactorial]
  · rw [carlitzFactorial, Nat.digits_of_lt q n hpos.ne' hn]
    simp

end QOU.MathlibExt.FunctionField
