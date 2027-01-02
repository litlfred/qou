import BraidKnotOctonion.AJFiveTwoAnnihilation
import QCalculus.TwistSumRootOfUnity

/-!
# The coloured Jones polynomial of `5₂` at a root of unity

If `q ^ N = 1`, the colour products of Masbaum's formula become `(q)_n²`. So the value of the `N`-dimensional polynomial is the sum
`Σ_n qⁿ (q)_n² Σ_j q^{j²+j} [n, j]_q`, which is Kashaev's invariant. This holds in every commutative ring.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AJFiveTwo

open Finset QCalculus.Rogers QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist

variable {R : Type*} [CommRing R]

/-- **Kashaev's sum for `5₂`.** -/
theorem coloredJones52_root {q : R} {N : ℕ} (hN : q ^ N = 1) (h0 : N ≠ 0) :
    coloredJones52 q N = ∑ n ∈ range N, q ^ n * poch q q n ^ 2 * ∑ j ∈ range (n + 1), q ^ (j ^ 2 + j) * gaussBinom q n j := by
  have hu : IsUnit q := IsUnit.of_pow_eq_one hN h0
  have hi : Ring.inverse q ^ N = 1 := by rw [Ring.inverse_pow, hN, Ring.inverse_one]
  rw [coloredJones52_eq_sum]
  refine sum_congr rfl fun n _ => ?_
  have h1 : ∏ j ∈ range n, ((1 - q ^ N * q ^ (j + 1)) * (1 - Ring.inverse q ^ N * q ^ (j + 1))) = poch q q n ^ 2 := by
    rw [hN, hi, poch, ← prod_pow]
    exact prod_congr rfl fun j _ => by rw [pow_succ']; ring
  have h2 : masbaumU q n = ∑ j ∈ range (n + 1), q ^ (j ^ 2 + j) * gaussBinom q n j := by
    rw [masbaumU, twistS]
    exact sum_congr rfl fun j _ => by rw [one_mul, sq]
  rw [h1, h2]; ring

end QOU.BraidKnot.AJFiveTwo
