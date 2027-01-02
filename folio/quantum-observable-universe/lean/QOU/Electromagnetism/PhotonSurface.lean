import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.NoZeroSMulDivisors.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# The photon's relation and the twists of a surface

Algebra only; no topology and no measured value. A Dehn twist acts on the homology of a surface as
`1 + n` with `n * n = 0` and `n` not zero. The photon's letters satisfy `(s - q)(s + 1/q) = 0`.

* `twist_forces_root`: if a multiple of `1 + n` satisfies the photon's relation, then `q * q = -1`.
* `four_vanishes`, `ten_vanishes`: at such a `q` the quantum numbers 4 and 10 are zero.
* `torus_not_in_family`: no `N` gives the torus in `2 g - 2 = (N-2)! (N^2 - 5 N + 2)/2`.
* `five_letters_no_center`: no permutation of five letters except the identity commutes with all.
-/

namespace QOU.Electromagnetism.PhotonSurface

theorem twist_forces_root {R A : Type*} [CommRing R] [IsDomain R] [Ring A] [Algebra R A]
    [Module.IsTorsionFree R A] {n : A} (hn : n ≠ 0) (hnn : n * n = 0) {q p u : R}
    (hqp : q * p = 1) (hu : u ≠ 0)
    (h : (u • (1 + n) - q • (1 : A)) * (u • (1 + n) + p • (1 : A)) = 0) : q * q = -1 := by
  have e1 : ((u - q) * (u + p)) • (1 : A) + (u * (2 * u - q + p)) • n = 0 := by
    rw [← h]
    simp only [smul_add, mul_add, sub_mul, add_mul, smul_mul_smul_comm, mul_one, one_mul, hnn,
      smul_zero]
    module
  have e2 : ((u - q) * (u + p)) • n = 0 := by
    have := congrArg (· * n) e1
    simpa [add_mul, smul_mul_assoc, hnn] using this
  have c0 : (u - q) * (u + p) = 0 := (smul_eq_zero.mp e2).resolve_right hn
  have c1 : u * (2 * u - q + p) = 0 := by
    rw [c0, zero_smul, zero_add] at e1
    exact (smul_eq_zero.mp e1).resolve_right hn
  have c2 : 2 * u - q + p = 0 := (mul_eq_zero.mp c1).resolve_left hu
  rcases mul_eq_zero.mp c0 with h0 | h0
  · linear_combination q * c2 - 2 * q * h0 - hqp
  · linear_combination -q * c2 + 2 * q * h0 - hqp

section Zero
variable {R : Type*} [CommRing R] {q p : R}

theorem inverse_is_minus (hqp : q * p = 1) (h : q * q = -1) : p = -q := by
  linear_combination p * h - q * hqp

theorem four_vanishes (hqp : q * p = 1) (h : q * q = -1) :
    ∑ j ∈ Finset.range 4, q ^ j * p ^ (3 - j) = 0 := by
  rw [inverse_is_minus hqp h]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  ring

theorem ten_vanishes (hqp : q * p = 1) (h : q * q = -1) :
    ∑ j ∈ Finset.range 10, q ^ j * p ^ (9 - j) = 0 := by
  rw [inverse_is_minus hqp h]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  ring

end Zero

theorem torus_not_in_family (N : ℕ) : N ^ 2 + 2 ≠ 5 * N := by
  intro h
  have : N ≤ 5 := by nlinarith
  interval_cases N <;> omega

theorem five_letters_no_center :
    ∀ s : Equiv.Perm (Fin 5), (∀ t : Equiv.Perm (Fin 5), s * t = t * s) → s = 1 := by
  decide +kernel

end QOU.Electromagnetism.PhotonSurface
