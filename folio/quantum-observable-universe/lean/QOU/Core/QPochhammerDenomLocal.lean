import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

/-!
# The Faddeev partial product, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit`**
(per-theorem transcendental strangler, milestone `qou-tnz0`, bean `qou-tnz8`;
`skills/local/qou-lean-rules.md` §7e). Names and namespace are kept; the transcendental chain
imports this module, so importers are unchanged. The denominator was stated over `ℝ`; it is
stated here over any commutative ring, and `ℝ` is the instance the Archimedean limit uses. Its
inverse, the partial product `partialProductLocal`, stays in the Transcendental module.

* `denomPolyLocal q x n = ∏_{k<n} (1 − x qᵏ)` (`denomPolyLocal_eq_prod`), the q-Pochhammer
  denominator, defined by its recursion;
* `denomPoly_zero`: at `x = 0` it is `1`.

No `sorry`, no axiom, no analysis.

-- Ref: [leitner2026] def:q-pochhammer-partial-product
-/

namespace QPochhammer

/-- The q-Pochhammer denominator `∏_{k<n} (1 − x qᵏ)`, by its recursion. -/
-- Ref: [leitner2026] def:q-pochhammer-partial-product
def denomPolyLocal {R : Type*} [CommRing R] (q x : R) : ℕ → R
  | 0 => 1
  | n + 1 => (1 - x * q ^ n) * denomPolyLocal q x n

variable {R : Type*} [CommRing R]

/-- At `x = 0` every factor `1 − x qᵏ` is `1`, so the denominator is `1`. -/
theorem denomPoly_zero (q : R) (n : ℕ) : denomPolyLocal q 0 n = 1 := by
  induction n with
  | zero => rfl
  | succ k ih => simp [denomPolyLocal, ih]

/-- The recursive denominator is the finite product of the factors `1 − x qᵏ`. -/
theorem denomPolyLocal_eq_prod (q x : R) (n : ℕ) :
    denomPolyLocal q x n = ∏ k ∈ Finset.range n, (1 - x * q ^ k) := by
  induction n with
  | zero => simp [denomPolyLocal]
  | succ m ih => rw [denomPolyLocal, Finset.prod_range_succ, ih]; ring

end QPochhammer
