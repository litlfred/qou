/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bond counts averaged at fixed isospin: replace `N` by `N + 1`

Put `Z` protons and `N ≥ Z` neutrons on `A = Z + N` sites. Averaging over all placements at fixed `Z, N` gives the
chance `2ZN/(A(A-1))` that two sites are unlike, which has no part linear in `D = N - Z`. The strong force does not
distinguish directions of isospin, so the average has to be taken at fixed total isospin `T = D/2` instead.

`A` sites couple to isospin `T = A/2 - Z` in `C(A,Z) - C(A,Z-1)` ways (`paths`). Splitting off a pair of isospin 0
leaves `A - 2` sites with the same `T`, so the chance of such a pair is a ratio of two of these numbers. Likewise four
sites have two ways to reach isospin 0.

* `pair_ratio`: `A(A-1) · paths (A-2) (Z-1) = Z(N+1) · paths A Z`;
* `quartet_ratio`: `A(A-1)(A-2)(A-3) · paths (A-4) (Z-2) = Z(Z-1)(N+1)N · paths A Z`;
* `linear_twice_quadratic`: `4Z(N+1) = A² + 2A - (D² + 2D)`.

So the fixed-`T` counts are the fixed-`(Z,N)` counts with one factor `N` turned into `N + 1`, and the linear term is
exactly twice the quadratic one. The statements hold in the integers, hence in any commutative ring.

Not proved here: that the count `paths` is the multiplicity of isospin `T` (the standard ballot count), and that
averaging describes the ground state.
-/

set_option autoImplicit false

namespace QOU.Nuclear.IsospinSectorBondCount

/-- Ways to couple `n` isospins one half to total `n/2 - k`: `C(n,k) - C(n,k-1)`. -/
def paths (n : ℕ) : ℕ → ℤ
  | 0 => 1
  | j + 1 => (n.choose (j + 1) : ℤ) - n.choose j

/-- `(j+1) · paths n (j+1) = (n - 2j - 1) · C(n,j)`. -/
theorem succ_mul_paths (n j : ℕ) :
    ((j : ℤ) + 1) * paths n (j + 1) = ((n : ℤ) - 2 * j - 1) * n.choose j := by
  have h : (n.choose (j + 1) : ℤ) * (j + 1) = n.choose j * ((n : ℤ) - j) := by
    rcases le_or_gt j n with hj | hj
    · have h2 := congrArg (Nat.cast : ℕ → ℤ) (Nat.choose_succ_right_eq n j)
      push_cast [Nat.cast_sub hj] at h2
      exact h2
    · simp [Nat.choose_eq_zero_of_lt hj, Nat.choose_eq_zero_of_lt (Nat.lt_succ_of_lt hj)]
  simp only [paths]
  linear_combination h

/-- **Pair.** With `Z = k + 1` protons, `N` neutrons and `A = n + 2` sites,
`A(A-1) · paths (A-2) (Z-1) = Z(N+1) · paths A Z`. -/
theorem pair_ratio (n k N : ℕ) (hA : n + 2 = (k + 1) + N) :
    ((n : ℤ) + 2) * (n + 1) * paths n k = (k + 1) * (N + 1) * paths (n + 2) (k + 1) := by
  rcases k with _ | j
  · obtain rfl : N = n + 1 := by omega
    simp only [paths, zero_add, Nat.choose_one_right, Nat.choose_zero_right]
    push_cast
    ring
  · have hj : j ≤ n + 1 := by omega
    have hN : (N : ℤ) = n - j := by omega
    have a := succ_mul_paths n j
    have b := succ_mul_paths (n + 2) (j + 1)
    have c := congrArg (Nat.cast : ℕ → ℤ) (Nat.add_one_mul_choose_eq (n + 1) j)
    have d := congrArg (Nat.cast : ℕ → ℤ) (Nat.choose_mul_succ_eq n j)
    push_cast [Nat.cast_sub hj] at a b c d
    have hne : ((j : ℤ) + 1) ≠ 0 := by omega
    apply mul_left_cancel₀ hne
    push_cast
    rw [hN]
    linear_combination ((n : ℤ) + 2) * (n + 1) * a - ((j : ℤ) + 1) * (n - j + 1) * b
      + (n - 2 * j - 1) * (n + 2) * d + (n - 2 * j - 1) * (n - j + 1) * c

/-- **Quartet.** With `Z = k + 2`, `N` neutrons and `A = n + 4` sites,
`A(A-1)(A-2)(A-3) · paths (A-4) (Z-2) = Z(Z-1)(N+1)N · paths A Z`. -/
theorem quartet_ratio (n k N : ℕ) (hA : n + 4 = (k + 2) + N) (hN : 1 ≤ N) :
    ((n : ℤ) + 4) * (n + 3) * (n + 2) * (n + 1) * paths n k
      = (k + 2) * (k + 1) * (N + 1) * N * paths (n + 4) (k + 2) := by
  obtain ⟨N, rfl⟩ : ∃ m, N = m + 1 := ⟨N - 1, by omega⟩
  have a := pair_ratio n k N (by omega)
  have b := pair_ratio (n + 2) (k + 1) (N + 1) (by omega)
  push_cast at a b ⊢
  linear_combination ((n : ℤ) + 4) * (n + 3) * a + (k + 1) * (N + 1) * b

/-- The same in any commutative ring. -/
theorem pair_ratio_ring {R : Type*} [CommRing R] (n k N : ℕ) (hA : n + 2 = (k + 1) + N) :
    ((n : R) + 2) * (n + 1) * (paths n k : ℤ) = (k + 1) * (N + 1) * (paths (n + 2) (k + 1) : ℤ) := by
  have h := congrArg (Int.cast : ℤ → R) (pair_ratio n k N hA)
  push_cast at h
  exact h

/-- `4Z(N+1)` in terms of `A` and `D = N - Z`: the coefficient of `D` is twice that of `D²`. -/
theorem linear_twice_quadratic {R : Type*} [CommRing R] (Z N A D : R) (hA : A = Z + N)
    (hD : D = N - Z) : 4 * (Z * (N + 1)) = A ^ 2 + 2 * A - (D ^ 2 + 2 * D) := by
  subst hA hD; ring

end QOU.Nuclear.IsospinSectorBondCount
