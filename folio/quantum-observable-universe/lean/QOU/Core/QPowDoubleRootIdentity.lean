import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The double-root identity for `q^{2n}` (any commutative ring)

`q^{2n} − 1 − n (q − q⁻¹)` vanishes to second order at `q = 1`. Cleared of the
denominator `q`, this is the polynomial identity

  `q (q^{2n} − 1) − n (q² − 1) = (q − 1)² (S_n(q) − n)`,
  `S_n(q) = Σ_{i < 2n} Σ_{j ≤ i} q^j`,

proved here over any commutative ring from the two geometric sums
`(q − 1) Σ_{i<2n} q^i = q^{2n} − 1` and `(q − 1) Σ_{j≤i} q^j = q^{i+1} − 1`.

It is the algebraic half of the first-order writhe expansion of the ribbon-framed
chirality factor (`prop:chirality-writhe-ribbon-derivation`); the archimedean half
(continuity of the remainder at `q = 1`) is
`QOU.Transcendental.BraidsAndKnots.ChiralityWritheRibbonFirstOrder`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.Core.QPowDoubleRoot

open Finset

/-- `S_n(q) = Σ_{i < 2n} Σ_{j ≤ i} q^j`. -/
def dblSum {R : Type*} [CommRing R] (n : ℕ) (q : R) : R :=
  ∑ i ∈ range (2 * n), ∑ j ∈ range (i + 1), q ^ j

/-- `(q − 1) S_n(q) = q Σ_{i<2n} q^i − 2n`. -/
theorem sub_one_mul_dblSum {R : Type*} [CommRing R] (n : ℕ) (q : R) :
    (q - 1) * dblSum n q = q * ∑ i ∈ range (2 * n), q ^ i - (2 * n : ℕ) := by
  unfold dblSum
  rw [Finset.mul_sum, Finset.mul_sum]
  have h : ∀ i ∈ range (2 * n), (q - 1) * ∑ j ∈ range (i + 1), q ^ j = q * q ^ i - 1 := by
    intro i _
    rw [mul_comm, geom_sum_mul, pow_succ, mul_comm]
  rw [Finset.sum_congr rfl h, Finset.sum_sub_distrib]
  simp

/-- **The double-root identity**, over any commutative ring:
    `q (q^{2n} − 1) − n (q² − 1) = (q − 1)² (S_n(q) − n)`. -/
theorem double_root_identity {R : Type*} [CommRing R] (n : ℕ) (q : R) :
    q * (q ^ (2 * n) - 1) - (n : R) * (q ^ 2 - 1) = (q - 1) ^ 2 * (dblSum n q - n) := by
  have hA := sub_one_mul_dblSum n q
  have hB : (∑ i ∈ range (2 * n), q ^ i) * (q - 1) = q ^ (2 * n) - 1 := geom_sum_mul q (2 * n)
  push_cast at hA
  linear_combination (-(q - 1)) * hA + (-q) * hB

end QOU.Core.QPowDoubleRoot
