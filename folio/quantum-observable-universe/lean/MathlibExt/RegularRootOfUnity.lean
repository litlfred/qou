import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

/-!
# Roots of unity over a commutative ring with zero divisors

Over an integral domain a primitive `N`-th root of unity `ζ` has `Σ_{c<N} ζ^{mc} = 0` for `N ∤ m`,
and `N ≠ 0`. Over a commutative ring both fail for a primitive root: in `ℤ/8` the element `3` has
order `2` and `1 + 3 = 4`. What the proofs use is that `ζ^j - 1` is not a zero divisor for
`0 < j < N` (`RegularRoot`). In a domain this is the same as primitivity
(`IsPrimitiveRoot.regularRoot`).

* `RegularRoot.zpow_regular` — `ζ^m - 1` is not a zero divisor when `N ∤ m`;
* `RegularRoot.natCast_regular` — `N` is not a zero divisor. A multiple `x·(1 + T + ⋯ + T^{N-1})`
  that vanishes at the `N` points `ζ^j` is divisible by `∏ (T - ζ^j)`, which has larger degree, so
  it is zero;
* `RegularRoot.pow_half` — `ζ^ℓ = -1` when `N = 2ℓ`;
* `RegularRoot.pow`, `RegularRoot.inv` — powers `ζ^d` with `N = d·M`, and `ζ⁻¹`;
* `RegularRoot.zpow_of_primitive` — powers that still have order `N`.
-/

set_option autoImplicit false

open Polynomial Finset

namespace MathlibExt

variable {R : Type*} [CommRing R]

/-- A polynomial that vanishes at finitely many points whose differences are not zero divisors is
divisible by the product of the linear factors. -/
theorem prod_X_sub_C_dvd {ι : Type*} [DecidableEq ι] (s : Finset ι) (v : ι → R)
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → v i - v j ∈ nonZeroDivisors R) (P : R[X])
    (hP : ∀ i ∈ s, P.eval (v i) = 0) : (∏ i ∈ s, (X - C (v i))) ∣ P := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert b s hb ih =>
    obtain ⟨Q, rfl⟩ := ih (fun i hi j hj => hv i (mem_insert_of_mem hi) j (mem_insert_of_mem hj))
      fun i hi => hP i (mem_insert_of_mem hi)
    have h := hP b (mem_insert_self b s)
    rw [eval_mul, eval_prod, mul_comm] at h
    have hreg : ∏ i ∈ s, eval (v b) (X - C (v i)) ∈ nonZeroDivisors R := prod_mem fun i hi => by
      rw [eval_sub, eval_X, eval_C]
      exact hv b (mem_insert_self b s) i (mem_insert_of_mem hi) fun e => hb (e ▸ hi)
    have hQ : IsRoot Q (v b) := mem_nonZeroDivisors_iff_right.1 hreg _ h
    rw [prod_insert hb, mul_comm (X - C (v b))]
    exact mul_dvd_mul_left _ (dvd_iff_isRoot.2 hQ)

/-- An `N`-th root of unity `ζ` of order `N` such that `ζ^j - 1` is not a zero divisor for
`0 < j < N`. -/
structure RegularRoot (ζ : Rˣ) (N : ℕ) : Prop where
  primitive : IsPrimitiveRoot ζ N
  regular : ∀ j, 0 < j → j < N → (ζ : R) ^ j - 1 ∈ nonZeroDivisors R

/-- In a domain every primitive root of unity is regular. -/
theorem _root_.IsPrimitiveRoot.regularRoot [NoZeroDivisors R] {ζ : Rˣ} {N : ℕ}
    (h : IsPrimitiveRoot ζ N) : RegularRoot ζ N where
  primitive := h
  regular j h0 hj := by
    have hne : (ζ : R) ^ j - 1 ≠ 0 := sub_ne_zero.2 fun e => h.pow_ne_one_of_pos_of_lt h0.ne' hj
      (Units.ext (by rw [Units.val_pow_eq_pow_val, e, Units.val_one]))
    rw [mem_nonZeroDivisors_iff_right]
    exact fun x hx => (mul_eq_zero.1 hx).resolve_right hne

namespace RegularRoot

variable {ζ : Rˣ} {N : ℕ}

theorem zpow_regular (h : RegularRoot ζ N) (hN : 0 < N) {m : ℤ} (hm : ¬ (N : ℤ) ∣ m) :
    ((ζ ^ m : Rˣ) : R) - 1 ∈ nonZeroDivisors R := by
  have hN' : (0 : ℤ) < N := by exact_mod_cast hN
  obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le (Int.emod_nonneg m hN'.ne')
  have hjN : j < N := by have := Int.emod_lt_of_pos m hN'; omega
  have hj0 : 0 < j := Nat.pos_of_ne_zero fun e => hm (Int.dvd_of_emod_eq_zero (by rw [hj, e]; rfl))
  have e : ζ ^ m = ζ ^ j := by
    conv_lhs => rw [← Int.emod_add_mul_ediv m N, zpow_add, zpow_mul, zpow_natCast,
      h.primitive.pow_eq_one, one_zpow, mul_one, hj]
    exact zpow_natCast ζ j
  rw [e, Units.val_pow_eq_pow_val]
  exact h.regular j hj0 hjN

/-- The order of a regular root of unity is not a zero divisor. -/
theorem natCast_regular (h : RegularRoot ζ N) (hN : 0 < N) : (N : R) ∈ nonZeroDivisors R := by
  rw [mem_nonZeroDivisors_iff_right]
  intro x hx
  by_contra hx0
  have : Nontrivial R := ⟨x, 0, hx0⟩
  set P : R[X] := C x * ∑ i ∈ range N, X ^ i with hP
  have hroot : ∀ j ∈ range N, P.eval ((ζ : R) ^ j) = 0 := by
    intro j hj
    rw [hP, eval_mul, eval_C, eval_finset_sum]
    simp only [eval_pow, eval_X]
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · simpa using hx
    · have hs := geom_sum_mul ((ζ : R) ^ j) N
      have h1 : ((ζ : R) ^ j) ^ N = 1 := by
        rw [← pow_mul, mul_comm, pow_mul, ← Units.val_pow_eq_pow_val, h.primitive.pow_eq_one,
          Units.val_one, one_pow]
      rw [h1, sub_self] at hs
      rw [mem_nonZeroDivisors_iff_right.1 (h.regular j hj0 (mem_range.1 hj)) _ hs, mul_zero]
  have hdiff : ∀ i ∈ range N, ∀ j ∈ range N, i ≠ j →
      (ζ : R) ^ i - (ζ : R) ^ j ∈ nonZeroDivisors R := by
    have key : ∀ i j, i < j → j < N → (ζ : R) ^ j - (ζ : R) ^ i ∈ nonZeroDivisors R := by
      intro i j hij hj
      have e : (ζ : R) ^ j - (ζ : R) ^ i = (ζ : R) ^ i * ((ζ : R) ^ (j - i) - 1) := by
        rw [mul_sub, ← pow_add, mul_one, Nat.add_sub_cancel' hij.le]
      rw [e]
      exact mul_mem ((ζ.isUnit.pow i).mem_nonZeroDivisors)
        (h.regular (j - i) (by omega) (by omega))
    intro i hi j hj hij
    rw [mem_range] at hi hj
    rcases lt_or_gt_of_ne hij with hl | hl
    · rw [← neg_sub, ← neg_one_mul]
      exact mul_mem (isUnit_one.neg.mem_nonZeroDivisors) (key i j hl hj)
    · exact key j i hl hi
  obtain ⟨Q, hQ⟩ := prod_X_sub_C_dvd (range N) (fun j => (ζ : R) ^ j) hdiff P hroot
  have hmon : (∏ j ∈ range N, (X - C ((ζ : R) ^ j))).Monic := monic_prod_X_sub_C _ _
  have hPc : P.coeff 0 = x := by
    rw [hP, coeff_C_mul, finset_sum_coeff]
    simp only [coeff_X_pow]
    rw [sum_ite_eq (range N) 0, if_pos (mem_range.2 hN), mul_one]
  have hP0 : P ≠ 0 := fun e => hx0 (by rw [← hPc, e, coeff_zero])
  have hQ0 : Q ≠ 0 := fun e => hP0 (by rw [hQ, e, mul_zero])
  have hdeg : P.natDegree = N + Q.natDegree := by
    conv_lhs => rw [hQ, hmon.natDegree_mul' hQ0]
    rw [natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, sum_const, card_range, smul_eq_mul, mul_one]
  have hle : P.natDegree ≤ N - 1 := by
    rw [hP]
    refine (natDegree_C_mul_le _ _).trans (natDegree_sum_le_of_forall_le _ _ fun i hi => ?_)
    exact (natDegree_X_pow_le i).trans (by have := mem_range.1 hi; omega)
  omega

/-- `ζ^ℓ = -1` for a regular root of order `2ℓ`. -/
theorem pow_half {ℓ : ℕ} (hℓ : 0 < ℓ) (h : RegularRoot ζ (2 * ℓ)) : ζ ^ ℓ = -1 := by
  have hsq : (ζ : R) ^ ℓ * (ζ : R) ^ ℓ = 1 := by
    rw [← pow_add, ← two_mul, ← Units.val_pow_eq_pow_val, h.primitive.pow_eq_one, Units.val_one]
  refine Units.ext ?_
  rw [Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one]
  have := mem_nonZeroDivisors_iff_right.1 (h.regular ℓ hℓ (by omega)) ((ζ : R) ^ ℓ + 1)
    (by linear_combination hsq)
  linear_combination this

theorem pow {d M : ℕ} (hd : 0 < d) (hM : 0 < M) (h : RegularRoot ζ (d * M)) :
    RegularRoot (ζ ^ d) M where
  primitive := h.primitive.pow (Nat.mul_pos hd hM) rfl
  regular j h0 hj := by
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact h.regular (d * j) (Nat.mul_pos hd h0) (Nat.mul_lt_mul_of_pos_left hj hd)

/-- A power of a regular root that still has order `N` is regular. -/
theorem zpow_of_primitive (h : RegularRoot ζ N) {m : ℤ} (hp : IsPrimitiveRoot (ζ ^ m) N) :
    RegularRoot (ζ ^ m) N where
  primitive := hp
  regular j h0 hj := by
    rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]
    refine h.zpow_regular (h0.trans hj) fun hd => hp.pow_ne_one_of_pos_of_lt h0.ne' hj ?_
    rw [← zpow_natCast, ← zpow_mul]
    exact (h.primitive.zpow_eq_one_iff_dvd _).2 hd

theorem inv (h : RegularRoot ζ N) : RegularRoot ζ⁻¹ N where
  primitive := h.primitive.inv
  regular j h0 hj := by
    have e : ((ζ⁻¹ : Rˣ) : R) ^ j - 1 = -((ζ⁻¹ : Rˣ) : R) ^ j * ((ζ : R) ^ j - 1) := by
      have : ((ζ⁻¹ : Rˣ) : R) ^ j * (ζ : R) ^ j = 1 := by
        rw [← mul_pow, Units.inv_mul, one_pow]
      linear_combination this
    rw [e]
    exact mul_mem ((ζ⁻¹.isUnit.pow j).neg.mem_nonZeroDivisors) (h.regular j h0 hj)

end RegularRoot

end MathlibExt
