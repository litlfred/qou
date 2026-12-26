import MathlibExt.PimsnerPopa.Inequality
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.Complex.Module

/-!
# Hermitian kernels over `R[i]`

`R` is an ordered commutative ring and `C` is a commutative ring with an involution and real and
imaginary parts in `R` (`ReIm R C`), for example `ℂ` over `ℝ`.

A complex `a × n` array is also a real `2a × 2n` array: each entry `z` becomes the `2 × 2` block of
the multiplication by `z` (`block`). Two facts about real arrays carry over.

* `normSq_trace_pairing_le`: `|tr(X Y*)|² ≤ min(a, n) ‖X Y*‖²`. The real inequality is about the
  real part of the trace. Multiply `Y` by `tr(X Y*)`: then the trace is real.
* `kernel_factor_hermitian`: a positive semidefinite Hermitian kernel is, up to a factor `c > 0`,
  a sum of kernels `ξ ξ*` with nonnegative weights. -/

namespace MathlibExt.PimsnerPopa

open Finset

/-- Real and imaginary parts of `C` in `R`: the ring `C` is `R ⊕ R i` with the conjugation as
involution. -/
structure ReIm (R C : Type*) [CommRing R] [CommRing C] [StarRing C] [Algebra R C] where
  re : C →ₗ[R] R
  im : C →ₗ[R] R
  I : C
  ext : ∀ {z w : C}, re z = re w → im z = im w → z = w
  re_mul : ∀ z w, re (z * w) = re z * re w - im z * im w
  im_mul : ∀ z w, im (z * w) = re z * im w + im z * re w
  re_star : ∀ z, re (star z) = re z
  im_star : ∀ z, im (star z) = -im z
  re_coe : ∀ r : R, re (algebraMap R C r) = r
  im_coe : ∀ r : R, im (algebraMap R C r) = 0
  re_I : re I = 0
  im_I : im I = 1

/-- The complex numbers over the real numbers. -/
def ReIm.complex : ReIm ℝ ℂ where
  re := Complex.reLm
  im := Complex.imLm
  I := Complex.I
  ext h1 h2 := Complex.ext h1 h2
  re_mul := Complex.mul_re
  im_mul := Complex.mul_im
  re_star := Complex.conj_re
  im_star := Complex.conj_im
  re_coe := Complex.ofReal_re
  im_coe := Complex.ofReal_im
  re_I := Complex.I_re
  im_I := Complex.I_im

variable {R C : Type*} [CommRing R] [CommRing C] [StarRing C] [Algebra R C]

namespace ReIm

variable (T : ReIm R C)

/-- The number `x + y i`. -/
def num (x y : R) : C := algebraMap R C x + algebraMap R C y * T.I

@[simp] theorem re_num (x y : R) : T.re (T.num x y) = x := by
  simp [num, T.re_mul, T.re_coe, T.im_coe, T.re_I]

@[simp] theorem im_num (x y : R) : T.im (T.num x y) = y := by
  simp [num, T.im_mul, T.re_coe, T.im_coe, T.im_I]

/-- The square of the absolute value. -/
def normSq (z : C) : R := T.re z ^ 2 + T.im z ^ 2

theorem normSq_mul (z w : C) : T.normSq (z * w) = T.normSq z * T.normSq w := by
  simp only [normSq, T.re_mul, T.im_mul]; ring

theorem normSq_star (z : C) : T.normSq (star z) = T.normSq z := by
  simp only [normSq, T.re_star, T.im_star]; ring

theorem re_star_mul_self (z : C) : T.re (star z * z) = T.normSq z := by
  simp only [normSq, T.re_mul, T.re_star, T.im_star]; ring

theorem re_coe_mul (r : R) (z : C) : T.re (algebraMap R C r * z) = r * T.re z := by
  rw [T.re_mul, T.re_coe, T.im_coe, zero_mul, sub_zero]

theorem im_coe_mul (r : R) (z : C) : T.im (algebraMap R C r * z) = r * T.im z := by
  rw [T.im_mul, T.re_coe, T.im_coe, zero_mul, add_zero]

/-- The `2 × 2` array of the multiplication by `z`. -/
def block (z : C) (s t : Fin 2) : R :=
  if s = t then T.re z else if s = 0 then -T.im z else T.im z

theorem block_sum {X : Type*} [Fintype X] (f : X → C) (s t : Fin 2) :
    T.block (∑ x, f x) s t = ∑ x, T.block (f x) s t := by
  fin_cases s <;> fin_cases t <;> simp [block]

theorem sum_block_mul (z w : C) (s t : Fin 2) :
    ∑ r, T.block z s r * T.block w t r = T.block (z * star w) s t := by
  fin_cases s <;> fin_cases t <;>
    simp [block, Fin.sum_univ_two, T.re_mul, T.im_mul, T.re_star, T.im_star] <;> ring

end ReIm

variable [LinearOrder R] [IsStrictOrderedRing R] (T : ReIm R C)

theorem ReIm.normSq_nonneg (z : C) : 0 ≤ T.normSq z := add_nonneg (sq_nonneg _) (sq_nonneg _)

theorem re_trace_pairing_le (a n : ℕ) (X Y : Fin a → Fin n → C) :
    T.re (∑ j, ∑ x, X j x * star (Y j x)) ^ 2
      ≤ (min a n : ℕ) * ∑ j, ∑ i, T.normSq (∑ x, X j x * star (Y i x)) := by
  let ea := (finProdFinEquiv (m := a) (n := 2)).symm
  let en := (finProdFinEquiv (m := n) (n := 2)).symm
  have hrow : ∀ (p q : Fin a × Fin 2), ∑ y : Fin (n * 2),
      T.block (X p.1 (en y).1) p.2 (en y).2 * T.block (Y q.1 (en y).1) q.2 (en y).2
        = T.block (∑ x, X p.1 x * star (Y q.1 x)) p.2 q.2 := fun p q => by
    rw [Equiv.sum_comp en fun y : Fin n × Fin 2 =>
      T.block (X p.1 y.1) p.2 y.2 * T.block (Y q.1 y.1) q.2 y.2, Fintype.sum_prod_type, T.block_sum]
    exact sum_congr rfl fun x _ => T.sum_block_mul _ _ _ _
  have h := sq_trace_pairing_le (a * 2) (n * 2)
    (fun j y => T.block (X (ea j).1 (en y).1) (ea j).2 (en y).2)
    (fun j y => T.block (Y (ea j).1 (en y).1) (ea j).2 (en y).2)
  simp only [hrow] at h
  rw [Equiv.sum_comp ea fun p : Fin a × Fin 2 =>
      T.block (∑ x, X p.1 x * star (Y p.1 x)) p.2 p.2,
    Equiv.sum_comp ea fun p : Fin a × Fin 2 => ∑ i,
      T.block (∑ x, X p.1 x * star (Y (ea i).1 x)) p.2 (ea i).2 ^ 2] at h
  have h1 : ∑ p : Fin a × Fin 2, T.block (∑ x, X p.1 x * star (Y p.1 x)) p.2 p.2
      = 2 * T.re (∑ j, ∑ x, X j x * star (Y j x)) := by
    rw [Fintype.sum_prod_type, map_sum, mul_sum]
    exact sum_congr rfl fun j _ => by simp only [ReIm.block, if_true, Fin.sum_univ_two]; ring
  have h2 : ∑ p : Fin a × Fin 2, ∑ i, T.block (∑ x, X p.1 x * star (Y (ea i).1 x)) p.2 (ea i).2 ^ 2
      = 2 * ∑ j, ∑ i, T.normSq (∑ x, X j x * star (Y i x)) := by
    rw [Fintype.sum_prod_type, mul_sum]
    refine sum_congr rfl fun j _ => ?_
    have : ∀ s : Fin 2, ∑ i, T.block (∑ x, X j x * star (Y (ea i).1 x)) s (ea i).2 ^ 2
        = ∑ i, T.normSq (∑ x, X j x * star (Y i x)) := fun s => by
      rw [Equiv.sum_comp ea fun q : Fin a × Fin 2 =>
        T.block (∑ x, X j x * star (Y q.1 x)) s q.2 ^ 2, Fintype.sum_prod_type]
      refine sum_congr rfl fun i _ => ?_
      fin_cases s <;> simp [ReIm.block, ReIm.normSq, Fin.sum_univ_two, add_comm]
    simp only [this, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat]
  rw [h1, h2, show min (a * 2) (n * 2) = min a n * 2 by omega, Nat.cast_mul, Nat.cast_two] at h
  linarith

/-- **`|tr(X Y*)|² ≤ min(a, n) · ‖X Y*‖²`** for `a × n` arrays over `C`. -/
theorem normSq_trace_pairing_le (a n : ℕ) (X Y : Fin a → Fin n → C) :
    T.normSq (∑ j, ∑ x, X j x * star (Y j x))
      ≤ (min a n : ℕ) * ∑ j, ∑ i, T.normSq (∑ x, X j x * star (Y i x)) := by
  set u := ∑ j, ∑ x, X j x * star (Y j x) with hu
  have hsum : ∀ (j i : Fin a), ∑ x, X j x * star (u * Y i x) = star u * ∑ x, X j x * star (Y i x) :=
    fun j i => by rw [mul_sum]; exact sum_congr rfl fun x _ => by rw [star_mul']; ring
  have h := re_trace_pairing_le T a n X fun i x => u * Y i x
  simp only [hsum, T.normSq_mul, T.normSq_star, ← mul_sum, ← hu, T.re_star_mul_self] at h
  have h0 : 0 ≤ ∑ j, ∑ i, T.normSq (∑ x, X j x * star (Y i x)) :=
    sum_nonneg fun _ _ => sum_nonneg fun _ _ => T.normSq_nonneg _
  rcases (T.normSq_nonneg u).eq_or_lt with h1 | h1
  · rw [← h1]; exact mul_nonneg (Nat.cast_nonneg _) h0
  · exact le_of_mul_le_mul_left (h.trans' (le_of_eq (sq _).symm) |>.trans (le_of_eq (by ring))) h1

/-- **Completing the square for Hermitian kernels.** -/
theorem kernel_factor_hermitian {J : Type*} [Fintype J] [DecidableEq J] (Z : J → J → C)
    (hsym : ∀ p q, Z q p = star (Z p q))
    (hpos : ∀ y : J → C, 0 ≤ T.re (∑ p, ∑ q, star (y p) * y q * Z p q)) :
    ∃ (m : ℕ) (c : R) (d : Fin m → R) (B : Fin m → J → C), 0 < c ∧ (∀ i, 0 ≤ d i) ∧
      ∀ p q, algebraMap R C c * Z p q
        = ∑ i, algebraMap R C (d i) * (B i p * star (B i q)) := by
  obtain ⟨m, c, d, B, hc, hd, hB⟩ := kernel_factor (univ : Finset (J × Fin 2))
    (fun p q => T.block (Z p.1 q.1) p.2 q.2) (fun p q => by
      obtain ⟨p, s⟩ := p; obtain ⟨q, t⟩ := q
      simp only [hsym p q]
      fin_cases s <;> fin_cases t <;> simp [ReIm.block, T.re_star, T.im_star])
    (fun y => by
      refine (hpos fun p => T.num (y (p, 0)) (y (p, 1))).trans (le_of_eq ?_)
      simp only [Fintype.sum_prod_type, map_sum]
      refine sum_congr rfl fun p _ => ?_
      rw [sum_comm]
      refine sum_congr rfl fun q _ => ?_
      simp [Fin.sum_univ_two, ReIm.block, T.re_mul, T.im_mul, T.re_star, T.im_star]
      ring)
    fun p q hp => absurd (mem_univ p) hp
  refine ⟨m, 2 * c, d, fun i p => T.num (B i (p, 0)) (B i (p, 1)), by linarith, hd, fun p q => ?_⟩
  have h00 := hB (p, 0) (q, 0)
  have h11 := hB (p, 1) (q, 1)
  have h01 := hB (p, 0) (q, 1)
  have h10 := hB (p, 1) (q, 0)
  simp [ReIm.block] at h00 h11 h01 h10
  apply T.ext
  · rw [T.re_coe_mul, map_sum, mul_assoc, two_mul]
    nth_rewrite 1 [h00]
    rw [h11, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => by
      rw [T.re_coe_mul]; simp [T.re_mul, T.re_star, T.im_star]; ring
  · rw [T.im_coe_mul, map_sum, mul_assoc, two_mul]
    nth_rewrite 1 [h10]
    rw [show c * T.im (Z p q) = -∑ i, d i * (B i (p, 0) * B i (q, 1)) by linarith,
      ← sub_eq_add_neg, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by
      rw [T.im_coe_mul]; simp [T.im_mul, T.re_star, T.im_star]; ring

end MathlibExt.PimsnerPopa
