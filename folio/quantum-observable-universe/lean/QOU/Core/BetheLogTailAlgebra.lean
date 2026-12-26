import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Algebra of the Bethe-log tail bound

Two ring-level facts behind the proved tail bound for the 1S Bethe-log series
`ln k₀(1S) = 2 + 4 ln 2 + Σ_k (2/k − I_k)` (findings doc, "A proved tail bound for the 1S series").

* `bethe_tail_division`: the exact polynomial division of Lemma 1. Clearing the denominator
  `(k+1) w + k − 1`, the numerator `k (1+w)((k+1) w² − k + 1) − 2 w (1 − w)` is that denominator
  times `k w² + 2 w − k`, so the difference of the two integrands is a polynomial.
* `geom_cut_identity` and `geom_cut_bracket`: the geometric cut of Lemma 2, division-free.
  `1 = (1 − x) Σ_{j<L} x^j + x^L`, and for `0 ≤ ρ ≤ 1`, `0 ≤ s ≤ 1` the cut-off part obeys
  `0 ≤ (ρ s)^L` and `(ρ s)^L (1 − ρ) ≤ ρ^L s^L (1 − ρ s)`, i.e. the remainder
  `(ρ s)^L / (1 − ρ s)` lies between `0` and `ρ^L s^L / (1 − ρ)`.
-/

namespace QOU.Core.BetheLogTail

/-- Lemma 1, exact division (any commutative ring). -/
theorem bethe_tail_division {R : Type*} [CommRing R] (k w : R) :
    k * (1 + w) * ((k + 1) * w ^ 2 - k + 1) - 2 * w * (1 - w)
      = (k * w ^ 2 + 2 * w - k) * ((k + 1) * w + k - 1) := by
  ring

/-- Lemma 2, the geometric cut (any commutative ring). -/
theorem geom_cut_identity {R : Type*} [CommRing R] (x : R) (L : ℕ) :
    (1 - x) * (∑ j ∈ Finset.range L, x ^ j) + x ^ L = 1 := by
  have h := mul_neg_geom_sum x L
  linear_combination h

/-- Lemma 2, the remainder bracket, division-free (any ordered commutative ring). -/
theorem geom_cut_bracket {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (ρ s : R) (L : ℕ) (hρ0 : 0 ≤ ρ) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    0 ≤ (ρ * s) ^ L ∧ (ρ * s) ^ L * (1 - ρ) ≤ ρ ^ L * s ^ L * (1 - ρ * s) := by
  refine ⟨pow_nonneg (mul_nonneg hρ0 hs0) L, ?_⟩
  rw [mul_pow]
  have hp : 0 ≤ ρ ^ L * s ^ L := mul_nonneg (pow_nonneg hρ0 L) (pow_nonneg hs0 L)
  have h : 1 - ρ ≤ 1 - ρ * s := by nlinarith
  exact mul_le_mul_of_nonneg_left h hp

end QOU.Core.BetheLogTail
