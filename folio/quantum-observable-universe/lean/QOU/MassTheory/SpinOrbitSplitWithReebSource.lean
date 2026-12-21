import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N43: the Lorentz-split factor 2 survives a Reeb source only when the source is zero

In the Dirac reduction (Ginocchio, nucl-th/9710019; PR #14181, `SpinOrbitLorentzChannel`) the
leading `σ·L` coefficient of the upper component is, after dropping the common `1/(4m²)`,
`c = -A + (k - s)`: `A` is the channel-blind Reeb (tensor) source and `k - s` the well-borne
part (vector slope `k`, scalar slope `s`). With the polynomial Reeb lift `M = p(W)` of
`SpinOrbitReebLiftPolynomial`, at a point where the well value is `w`, `A = a · p'(w)`.

Over any commutative ring:

* `total_balanced_eq_two_mul_iff`: the balanced well (`s = -k`) gives exactly twice the
  vector-only value iff `A = 0`;
* `total_split_ratio`: for a split `s = σ k`, the total is `r` times the vector-only value iff
  `(r - 1) A = (r - 1 + σ) k`; so a non-scalar well changes the ratio only through `σ`, and
  a nonzero Reeb source pulls the ratio away from `1 - σ`;
* `poly_balanced_eq_two_mul_iff`: with `A = a · p'(w)` and `a` a non-zero-divisor, the factor 2
  holds iff `p'(w) = 0`, the point where the polynomial lift has no `l·s` source.

So N43's factor 2 can be the Lorentz split of the total strength only where the Reeb lift is
locally constant; where the Reeb term carries `κ = q - 1` (PR #14181, P4), the split does not
give an exact 2.
-/

namespace QOU.MassTheory.SpinOrbitSplitWithReebSource

open Polynomial

variable {R : Type*} [CommRing R]

/-- Leading total `σ·L` coefficient (times `4m²`): Reeb source `A`, scalar slope `s`, vector slope `k`. -/
def totalLS (A s k : R) : R := -A + (k - s)

/-- Balanced channels double the vector-only total iff the Reeb source vanishes. -/
theorem total_balanced_eq_two_mul_iff (A k : R) :
    totalLS A (-k) k = 2 * totalLS A 0 k ↔ A = 0 := by
  unfold totalLS
  constructor
  · intro h; linear_combination h
  · intro h; rw [h]; ring

/-- General split `s = σ k`: the total is `r` times the vector-only total iff
`(r - 1) A = (r - 1 + σ) k`. -/
theorem total_split_ratio (A σ k r : R) :
    totalLS A (σ * k) k = r * totalLS A 0 k ↔ (r - 1) * A = (r - 1 + σ) * k := by
  unfold totalLS
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-- Without a Reeb source the ratio is exactly `1 - σ` (balanced `σ = -1` gives `2`). -/
theorem split_ratio_no_source (σ k : R) :
    totalLS 0 (σ * k) k = (1 - σ) * totalLS 0 0 k := by
  unfold totalLS; ring

/-- With the polynomial lift, `A = a · p'(w)`: the factor 2 holds iff `p'(w) = 0`
(for `a` a non-zero-divisor). -/
theorem poly_balanced_eq_two_mul_iff (a w k : R) (p : R[X])
    (ha : ∀ x : R, a * x = 0 → x = 0) :
    totalLS (a * (derivative p).eval w) (-k) k = 2 * totalLS (a * (derivative p).eval w) 0 k ↔
      (derivative p).eval w = 0 := by
  rw [total_balanced_eq_two_mul_iff]
  constructor
  · exact ha _
  · intro h; rw [h, mul_zero]

end QOU.MassTheory.SpinOrbitSplitWithReebSource
