import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Gaussian binomials over `ℤ`

`gaussG n k = [n+k choose n]_x ∈ ℤ[x]`, built from the q-Pascal recurrence, and the identity
`∏_{j<n}(1 − x^{j+1}) · G_{n,k}(x) = ∏_{j<n}(1 − x^{k+j+1})` over any commutative ring, and its
consequence `clasp_prod_eq` for a unit of any commutative ring. Nothing here uses the complex numbers or an ordering.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. IV.2 (Gaussian binomials)
-/

namespace QOU.MathlibExt

open Polynomial Finset

/-! ### The Gaussian binomial -/

/-- The Gaussian binomial `G_{n,k} = [n+k choose n]_x ∈ ℤ[x]`, by the q-Pascal recurrence
`G_{n+1,k+1} = G_{n,k+1} + x^{n+1} G_{n+1,k}`. -/
noncomputable def gaussG : ℕ → ℕ → ℤ[X]
  | 0, _ => 1
  | _ + 1, 0 => 1
  | n + 1, k + 1 => gaussG n (k + 1) + X ^ (n + 1) * gaussG (n + 1) k

/-- **The Gaussian binomial clears the clasp denominators**, over any commutative ring:
`∏_{j<n}(1 − x^{j+1}) · G_{n,k}(x) = ∏_{j<n}(1 − x^{k+j+1})`. -/
theorem prod_mul_gaussG {R : Type*} [CommRing R] (x : R) :
    ∀ n k : ℕ, (∏ j ∈ range n, (1 - x ^ (j + 1))) * (gaussG n k).eval₂ (Int.castRingHom R) x
      = ∏ j ∈ range n, (1 - x ^ (k + j + 1))
  | 0, k => by simp [gaussG]
  | n + 1, 0 => by simp [gaussG]
  | n + 1, k + 1 => by
    have h1 := prod_mul_gaussG x n (k + 1)
    have h2 := prod_mul_gaussG x (n + 1) k
    have hP : ∏ j ∈ range (n + 1), (1 - x ^ (j + 1))
        = (∏ j ∈ range n, (1 - x ^ (j + 1))) * (1 - x ^ (n + 1)) := prod_range_succ _ _
    have hB : ∏ j ∈ range (n + 1), (1 - x ^ (k + j + 1))
        = (∏ j ∈ range n, (1 - x ^ (k + 1 + j + 1))) * (1 - x ^ (k + 1)) := by
      rw [prod_range_succ']
      congr 1
      exact prod_congr rfl fun j _ => by rw [show k + (j + 1) + 1 = k + 1 + j + 1 by omega]
    have hT : ∏ j ∈ range (n + 1), (1 - x ^ (k + 1 + j + 1))
        = (∏ j ∈ range n, (1 - x ^ (k + 1 + j + 1))) * (1 - x ^ (k + 1 + n + 1)) :=
      prod_range_succ _ _
    rw [hP, hB] at h2
    simp only [gaussG, eval₂_add, eval₂_mul, eval₂_X_pow]
    rw [hP, hT]
    linear_combination (1 - x ^ (n + 1)) * h1 + x ^ (n + 1) * h2

/-! ### The clasp product as a Laurent polynomial -/

/-- The clasp product of van der Veen's formula is a Laurent monomial product times the
Gaussian binomial at `t = s²`, multiplied through by its denominators, for a unit `s` of any
commutative ring. -/
theorem clasp_prod_eq {R : Type*} [CommRing R] (s : Rˣ) (N n k : ℕ) :
    ∏ j ∈ range n, ((1 - ↑(s ^ (2 * ((N : ℤ) - ((j : ℤ) + 1) - k)))) *
        (1 - ↑(s ^ (2 * ((j : ℤ) + 1 + k)))) : R)
      = (∏ j ∈ range n, (1 - ↑(s ^ (2 * ((j : ℤ) + 1))) : R)) *
        ((∏ j ∈ range n, (1 - ↑(s ^ (2 * ((N : ℤ) - ((j : ℤ) + 1) - k))) : R))
          * (gaussG n k).eval₂ (Int.castRingHom R) ((s : R) ^ 2)) := by
  have hpow (a : ℕ) : ((s ^ (2 * (a : ℤ)) : Rˣ) : R) = ((s : R) ^ 2) ^ a := by
    rw [zpow_mul]; norm_cast
  have hl (j : ℕ) : ((s ^ (2 * ((j : ℤ) + 1 + k)) : Rˣ) : R) = ((s : R) ^ 2) ^ (k + j + 1) := by
    rw [← hpow]; push_cast; ring_nf
  have hr (j : ℕ) : ((s ^ (2 * ((j : ℤ) + 1)) : Rˣ) : R) = ((s : R) ^ 2) ^ (j + 1) := by
    rw [← hpow]; push_cast; ring_nf
  simp only [prod_mul_distrib, hl, hr]
  rw [← prod_mul_gaussG]
  ring

end QOU.MathlibExt
