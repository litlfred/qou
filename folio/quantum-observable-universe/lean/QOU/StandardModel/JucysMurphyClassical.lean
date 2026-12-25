import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.GroupTheory.Perm.Basic

/-!
# The leading symbol of the Jucys–Murphy departure is the additive JM element (bean qou-wlkl)

`JucysMurphyDeparture.jm_departure` writes `J_{m+1} − 1 = h·X_{m+1}` with the recursion
`X_{m+1} = T_m + T_m X_m T_m`. Setting `h = 0` sends each `T_i` to the transposition
`s_i = (i, i+1)`. This file proves that the specialised recursion produces the classical additive
Jucys–Murphy element `L_{m+1} = Σ_{i ≤ m} (i, m+1)` (Jucys 1974, Murphy 1981): the leading symbol
of the derivative word is exactly the sum of transpositions, for every `m`.

Integer group algebra of `Equiv.Perm ℕ`; no archimedean input, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.JucysMurphyClassical

open Finset MonoidAlgebra

/-- The classical additive Jucys–Murphy element `L_m = Σ_{i < m} (i, m)`. -/
noncomputable def addJM (m : ℕ) : MonoidAlgebra ℤ (Equiv.Perm ℕ) :=
  ∑ i ∈ range m, single (Equiv.swap i m) 1

/-- Conjugating `(i, m)` by `(m, m+1)` gives `(i, m+1)` for `i < m`. -/
theorem conj_swap (i m : ℕ) (hi : i < m) :
    Equiv.swap m (m + 1) * Equiv.swap i m * Equiv.swap m (m + 1) = Equiv.swap i (m + 1) := by
  rw [Equiv.swap_mul_swap_mul_swap (by omega) (by omega), Equiv.swap_comm]

/-- The `h = 0` shadow of `X_{m+1} = T_m + T_m X_m T_m` is `L_{m+1}`. -/
theorem jm_leading_symbol (m : ℕ) :
    single (Equiv.swap m (m + 1)) (1 : ℤ)
      + single (Equiv.swap m (m + 1)) 1 * addJM m * single (Equiv.swap m (m + 1)) 1
      = addJM (m + 1) := by
  unfold addJM
  rw [Finset.mul_sum, Finset.sum_mul, Finset.sum_range_succ, add_comm]
  congr 1
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [single_mul_single, single_mul_single, conj_swap i m (Finset.mem_range.mp hi)]
  simp

end QOU.StandardModel.JucysMurphyClassical
