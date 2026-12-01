/-
F12g (bean qou-uptl): finite identities behind "the slot is the framed one-strand gas".

K_m = q^{-(2m+1)}. Proved here (sorry-free, any field, q ≠ 0):
* `prod_levels`   ∏_{m<j} K_m = q^{-j²}: the cumulative slot weight is the abelian (Gaussian) twist.
* `level_twist_ratio`  K_{m+1} = q⁻¹ · θ_m / θ_{m+1}, with θ_m = q^{m(m+1)}: each slot is one
                  step of the ribbon eigenvalue (the colour-m to colour-(m+1) framing change).
* `symmetriser_two`    On the Hecke relation σ² = hσ + 1 with h = q − q⁻¹, y = 1 + qσ satisfies
                  y² = (1 + q²)·y. So y/(1 + q²) is the j = 2 symmetric idempotent, with
                  normaliser P_{S₂}(q²) = 1 + q², the weight 1/P_{S_j}(q²) that Euler's
                  identity attaches to the j-cable term of E.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases

namespace F12g

open Finset

variable {R : Type*} [Field R]

theorem prod_levels (q : R) (j : ℕ) :
    ∏ m ∈ range j, (q ^ (2 * m + 1))⁻¹ = (q ^ (j ^ 2))⁻¹ := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [prod_range_succ, ih, ← mul_inv, ← pow_add]
    congr 2
    ring

theorem level_twist_ratio (q : R) (hq : q ≠ 0) (m : ℕ) :
    (q ^ (2 * (m + 1) + 1))⁻¹ = q⁻¹ * (q ^ (m * (m + 1)) / q ^ ((m + 1) * (m + 2))) := by
  have h1 : q ^ ((m + 1) * (m + 2)) = q ^ (m * (m + 1)) * q ^ (2 * (m + 1)) := by
    rw [← pow_add]; congr 1; ring
  have h2 : q ^ (2 * (m + 1) + 1) = q ^ (2 * (m + 1)) * q := by rw [pow_succ]
  have hA : q ^ (m * (m + 1)) ≠ 0 := pow_ne_zero _ hq
  have hB : q ^ (2 * (m + 1)) ≠ 0 := pow_ne_zero _ hq
  rw [h1, h2]
  field_simp

/-- The j = 2 symmetriser on the Hecke block σ = [[0,1],[1,h]], h = q − q⁻¹ (σ² = hσ + 1). -/
theorem symmetriser_two (q : R) (hq : q ≠ 0) :
    (1 + q • !![(0 : R), 1; 1, q - q⁻¹]) * (1 + q • !![(0 : R), 1; 1, q - q⁻¹])
      = (1 + q ^ 2) • (1 + q • !![(0 : R), 1; 1, q - q⁻¹]) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> field_simp <;> ring

end F12g
