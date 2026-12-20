/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.RingTheory.Ideal.Nonunits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# Conventions C and D are separated by the range of the Markov kernel (ordered ring)

The algebraic half of `QOU.Transcendental.HeckeTemperleyLieb.MarkovConventionSeparation`
(bean `qou-tnz3`, `qou-lean-rules` §7e.5), ring-first: over an ordered commutative ring,
with `Ring.inverse` in place of division.

* `markovKernel u = u · (u² + 1)⁻¹` (convention C's shape) satisfies `2 · g u ≤ 1` and
  `-1 ≤ 2 · g u` whenever `u² + 1` is a unit;
* convention D, `markovZD q = q³ · (q² + 1)⁻¹`, satisfies `1 < 2 · z_D q` for `q > 1`;
* hence for `q > 1` no `u` sends the kernel to convention D
  (`no_kernel_instantiation_is_conventionD`), and `z_D q = q² · g q`.
-/

namespace QOU.Core.MarkovConventionKernel

section Ring

variable {R : Type*} [CommRing R]

/-- The rational kernel both conventions are built from: `g u = u · (u² + 1)⁻¹`. Convention C,
kept for comparison only; `markovZD` is canonical (owner ruling R1, 2026-08-15). -/
noncomputable def markovKernel (u : R) : R := u * Ring.inverse (u ^ 2 + 1)

/-- Convention **D**, the canonical one (owner ruling R1, 2026-08-15). -/
noncomputable def markovZD (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Convention D is the kernel at `q`, **rescaled by `q²`**. -/
theorem markovZD_eq_sq_mul_kernel (q : R) : markovZD q = q ^ 2 * markovKernel q := by
  rw [markovZD, markovKernel, ← mul_assoc, ← pow_succ]

/-- At `q = 1` convention D is `1/2`: `2 · z_D 1 = 1`, when `2` is a unit. -/
theorem two_mul_markovZD_one (h2 : IsUnit (2 : R)) : 2 * markovZD (1 : R) = 1 := by
  rw [markovZD, one_pow, one_pow, one_mul, show (1 : R) + 1 = 2 by norm_num,
    Ring.mul_inverse_cancel _ h2]

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The denominator is positive. -/
theorem sq_add_one_pos (u : R) : 0 < u ^ 2 + 1 := by positivity

/-- The inverse of a positive unit is positive. -/
theorem inverse_pos {d : R} (hd : 0 < d) (hu : IsUnit d) : 0 < Ring.inverse d := by
  have h1 : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  by_contra h
  push_neg at h
  nlinarith

/-- **The kernel is bounded above by `1/2`**: `2 · g u ≤ 1`, from `0 ≤ (u - 1)²`. -/
theorem two_mul_markovKernel_le_one {u : R} (hu : IsUnit (u ^ 2 + 1)) :
    2 * markovKernel u ≤ 1 := by
  have hv := inverse_pos (sq_add_one_pos u) hu
  have h1 : (u ^ 2 + 1) * Ring.inverse (u ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hu
  rw [markovKernel]
  nlinarith [sq_nonneg (u - 1), mul_nonneg (sq_nonneg (u - 1)) hv.le]

/-- The kernel is bounded below by `-1/2`: `-1 ≤ 2 · g u`. -/
theorem neg_one_le_two_mul_markovKernel {u : R} (hu : IsUnit (u ^ 2 + 1)) :
    -1 ≤ 2 * markovKernel u := by
  have hv := inverse_pos (sq_add_one_pos u) hu
  have h1 : (u ^ 2 + 1) * Ring.inverse (u ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hu
  rw [markovKernel]
  nlinarith [sq_nonneg (u + 1), mul_nonneg (sq_nonneg (u + 1)) hv.le]

/-- **Convention D exceeds `1/2` for every `q > 1`**: `1 < 2 · z_D q`. -/
theorem one_lt_two_mul_markovZD {q : R} (hq : 1 < q) (hu : IsUnit (q ^ 2 + 1)) :
    1 < 2 * markovZD q := by
  have hv := inverse_pos (sq_add_one_pos q) hu
  have h1 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hu
  have hpos : 0 < (q - 1) * (2 * q ^ 2 + q + 1) := by
    apply mul_pos (by linarith); nlinarith [sq_nonneg q]
  rw [markovZD]
  nlinarith [mul_pos hpos hv]

/-- **The separation**: for `q > 1` no `u` with `u² + 1` a unit sends the kernel to
convention D. -/
theorem no_kernel_instantiation_is_conventionD {q : R} (hq : 1 < q) (hqu : IsUnit (q ^ 2 + 1)) :
    ¬ ∃ u : R, IsUnit (u ^ 2 + 1) ∧ markovKernel u = markovZD q := by
  rintro ⟨u, hu, h⟩
  have h1 := two_mul_markovKernel_le_one hu
  rw [h] at h1
  exact absurd h1 (not_le.mpr (one_lt_two_mul_markovZD hq hqu))

end Ordered

end QOU.Core.MarkovConventionKernel
