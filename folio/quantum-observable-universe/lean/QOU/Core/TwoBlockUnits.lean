/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.
-/
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Polynomial.AlgebraMap

/-!
# Two-by-two matrix-unit systems over an algebra, ring-first

A doubling of an `R`-algebra `A` is an `R`-algebra `B` with an algebra map `ι : A →ₐ[R] B` and
four elements `uᵢⱼ` that commute with `ι A`, multiply as matrix units and add up to `1` on the
diagonal; additive entry maps `eᵢⱼ : B →+ A` read an element back. This is the Peirce
decomposition of `B` along the idempotents `u₀₀, u₁₁` [Jacobson, *Basic Algebra II*, §3.7], stated
without a basis: `End_A(A²)`, `A ⊗ End(V)` for `V` free of rank two, and `2 × 2` blocks are all
instances.

Every element is `blk a₀₀ a₀₁ a₁₀ a₁₁ = Σ ι(aᵢⱼ) uᵢⱼ`, and these multiply by the block rule
(`blk_mul`). The rest of the file is the bookkeeping that the rule needs: sums, scalars, the unit,
powers and polynomials of block-diagonal elements, and the block trace.
-/

namespace QOU.Core.TwoBlock

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- A doubling of `A`: matrix units `uᵢⱼ` over `ι A`, with entry maps. -/
structure Doubling (A : Type*) [Ring A] [Algebra R A] (B : Type*) [Ring B] [Algebra R B] where
  ι : A →ₐ[R] B
  u00 : B
  u01 : B
  u10 : B
  u11 : B
  c00 : ∀ a, ι a * u00 = u00 * ι a
  c01 : ∀ a, ι a * u01 = u01 * ι a
  c10 : ∀ a, ι a * u10 = u10 * ι a
  c11 : ∀ a, ι a * u11 = u11 * ι a
  m0000 : u00 * u00 = u00
  m0001 : u00 * u01 = u01
  m0010 : u00 * u10 = 0
  m0011 : u00 * u11 = 0
  m0100 : u01 * u00 = 0
  m0101 : u01 * u01 = 0
  m0110 : u01 * u10 = u00
  m0111 : u01 * u11 = u01
  m1000 : u10 * u00 = u10
  m1001 : u10 * u01 = u11
  m1010 : u10 * u10 = 0
  m1011 : u10 * u11 = 0
  m1100 : u11 * u00 = 0
  m1101 : u11 * u01 = 0
  m1110 : u11 * u10 = u10
  m1111 : u11 * u11 = u11
  sum_one : u00 + u11 = 1
  e00 : B →+ A
  e01 : B →+ A
  e10 : B →+ A
  e11 : B →+ A
  decomp : ∀ x, x = ι (e00 x) * u00 + ι (e01 x) * u01 + ι (e10 x) * u10 + ι (e11 x) * u11
  e00_blk : ∀ a b c d, e00 (ι a * u00 + ι b * u01 + ι c * u10 + ι d * u11) = a
  e01_blk : ∀ a b c d, e01 (ι a * u00 + ι b * u01 + ι c * u10 + ι d * u11) = b
  e10_blk : ∀ a b c d, e10 (ι a * u00 + ι b * u01 + ι c * u10 + ι d * u11) = c
  e11_blk : ∀ a b c d, e11 (ι a * u00 + ι b * u01 + ι c * u10 + ι d * u11) = d

variable {B : Type*} [Ring B] [Algebra R B] (S : Doubling (R := R) A B)

namespace Doubling

/-- The element with blocks `a b; c d`. -/
def blk (a b c d : A) : B := S.ι a * S.u00 + S.ι b * S.u01 + S.ι c * S.u10 + S.ι d * S.u11

theorem eq_blk (x : B) : x = S.blk (S.e00 x) (S.e01 x) (S.e10 x) (S.e11 x) := S.decomp x

@[simp] theorem e00_blk' (a b c d : A) : S.e00 (S.blk a b c d) = a := S.e00_blk a b c d
@[simp] theorem e01_blk' (a b c d : A) : S.e01 (S.blk a b c d) = b := S.e01_blk a b c d
@[simp] theorem e10_blk' (a b c d : A) : S.e10 (S.blk a b c d) = c := S.e10_blk a b c d
@[simp] theorem e11_blk' (a b c d : A) : S.e11 (S.blk a b c d) = d := S.e11_blk a b c d

/-- Block elements are equal when their blocks are. -/
theorem blk_inj {a b c d a' b' c' d' : A} (h : S.blk a b c d = S.blk a' b' c' d') :
    a = a' ∧ b = b' ∧ c = c' ∧ d = d' := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simpa using congrArg S.e00 h
  · simpa using congrArg S.e01 h
  · simpa using congrArg S.e10 h
  · simpa using congrArg S.e11 h

theorem blk_congr {a b c d a' b' c' d' : A} (h1 : a = a') (h2 : b = b') (h3 : c = c')
    (h4 : d = d') : S.blk a b c d = S.blk a' b' c' d' := by rw [h1, h2, h3, h4]

theorem ext' {x y : B} (h1 : S.e00 x = S.e00 y) (h2 : S.e01 x = S.e01 y)
    (h3 : S.e10 x = S.e10 y) (h4 : S.e11 x = S.e11 y) : x = y := by
  rw [S.eq_blk x, S.eq_blk y, h1, h2, h3, h4]

theorem blk_mul (a b c d a' b' c' d' : A) :
    S.blk a b c d * S.blk a' b' c' d' =
      S.blk (a * a' + b * c') (a * b' + b * d') (c * a' + d * c') (c * b' + d * d') := by
  have k : ∀ (x y : A) (u v : B), (∀ z, S.ι z * u = u * S.ι z) →
      S.ι x * u * (S.ι y * v) = S.ι (x * y) * (u * v) := by
    intro x y u v hu
    rw [map_mul, mul_assoc, ← mul_assoc u, ← hu, mul_assoc, mul_assoc]
  simp only [blk, add_mul, mul_add, k _ _ _ _ S.c00, k _ _ _ _ S.c01, k _ _ _ _ S.c10,
    k _ _ _ _ S.c11, S.m0000, S.m0001, S.m0010, S.m0011, S.m0100, S.m0101, S.m0110, S.m0111,
    S.m1000, S.m1001, S.m1010, S.m1011, S.m1100, S.m1101, S.m1110, S.m1111, mul_zero, map_add]
  abel

theorem blk_add (a b c d a' b' c' d' : A) :
    S.blk a b c d + S.blk a' b' c' d' = S.blk (a + a') (b + b') (c + c') (d + d') := by
  simp only [blk, map_add, add_mul]; abel

theorem blk_sub (a b c d a' b' c' d' : A) :
    S.blk a b c d - S.blk a' b' c' d' = S.blk (a - a') (b - b') (c - c') (d - d') := by
  simp only [blk, map_sub, sub_mul]; abel

theorem blk_neg (a b c d : A) : -S.blk a b c d = S.blk (-a) (-b) (-c) (-d) := by
  simp only [blk, map_neg, neg_mul]; abel

theorem blk_smul (r : R) (a b c d : A) :
    r • S.blk a b c d = S.blk (r • a) (r • b) (r • c) (r • d) := by
  simp only [blk, map_smul, smul_add, smul_mul_assoc]

theorem blk_zero : S.blk 0 0 0 0 = 0 := by simp [blk]

theorem blk_one : S.blk 1 0 0 1 = 1 := by simp [blk, S.sum_one]

/-- `ι a` is block-diagonal. -/
theorem ι_eq_blk (a : A) : S.ι a = S.blk a 0 0 a := by
  simp only [blk, map_zero, zero_mul, add_zero, ← mul_add, S.sum_one, mul_one]

theorem algebraMap_eq_blk (r : R) :
    algebraMap R B r = S.blk (algebraMap R A r) 0 0 (algebraMap R A r) := by
  rw [← S.ι_eq_blk, AlgHom.commutes]

theorem zero_eq_blk : (0 : B) = S.blk 0 0 0 0 := S.blk_zero.symm

theorem one_eq_blk : (1 : B) = S.blk 1 0 0 1 := S.blk_one.symm

theorem blkdiag_pow (a d : A) (k : ℕ) : S.blk a 0 0 d ^ k = S.blk (a ^ k) 0 0 (d ^ k) := by
  induction k with
  | zero => simp [S.blk_one]
  | succ k ih => rw [pow_succ, ih, S.blk_mul]; simp [pow_succ]

open Polynomial in
theorem aeval_blkdiag (a d : A) (p : R[X]) :
    aeval (S.blk a 0 0 d) p = S.blk (aeval a p) 0 0 (aeval d p) := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => simp only [map_add, hp, hr, S.blk_add, add_zero]
  | monomial k c =>
    simp only [aeval_monomial, S.algebraMap_eq_blk, S.blkdiag_pow, S.blk_mul, mul_zero, zero_mul,
      add_zero, zero_add]

/-- The block trace `x ↦ e₀₀ x + e₁₁ x`, valued in `A`. -/
def btr : B →+ A := S.e00 + S.e11

theorem btr_blk (a b c d : A) : S.btr (S.blk a b c d) = a + d := by simp [btr]

end Doubling

end QOU.Core.TwoBlock
