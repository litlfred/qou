import HeckeTemperleyLieb.WenzlWeightVanishing
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# The `1/[2]_q` spelling sits at no Wenzl level, for generic `Q`

Work item `qou-7d08`. `inv_two_bracket_no_wenzl_level_of_sq_gt_add_one` (`qou-niah`) proves that
`z_W = Q/(Q+1)` satisfies Wenzl's level-`r` relation `z(1 − Q^r) = Q^r(1 − Q)` for **no** `r : ℕ`,
but only at an ordered-field point with `1 + Q < Q²`. Here the same verdict is proved for the
**generic** parameter: `Q` the indeterminate of `ℚ(Q)`, so no inequality, no ordering and no
numerical point enters the statement.

The argument: a solution forces `Q^r(1 + Q − Q²) = Q` (`pow_level_mul_golden_of_inv_two_bracket`),
an identity of polynomials in `ℚ[Q]`; evaluating it at `Q = 2` gives `−2^r = 2`, which is false.

* `golden_ne_X`: `X^r (1 + X − X²) ≠ X` in `ℚ[X]`, for every `r`.
* `inv_two_bracket_no_wenzl_level_generic`: in `ℚ(Q)`, with `z (Q + 1) = Q`, no `r : ℕ` satisfies
  Wenzl's relation.
-/

namespace QOU.QBeta.WenzlWeight

open Polynomial

theorem golden_ne_X (r : ℕ) : (X : ℚ[X]) ^ r * (1 + X - X ^ 2) ≠ X := by
  intro h
  have h2 := congrArg (Polynomial.eval (2 : ℚ)) h
  simp only [eval_mul, eval_pow, eval_X, eval_sub, eval_add, eval_one] at h2
  have hpos : (0 : ℚ) < 2 ^ r := pow_pos (by norm_num) r
  nlinarith

/-- **`z = Q/(Q+1)` is at no Wenzl level, for the generic `Q`.** -/
theorem inv_two_bracket_no_wenzl_level_generic {z : RatFunc ℚ}
    (hz : z * (RatFunc.X + 1) = RatFunc.X) (r : ℕ) :
    z * (1 - RatFunc.X ^ r) ≠ RatFunc.X ^ r * (1 - RatFunc.X) := by
  intro h
  have hgold := pow_level_mul_golden_of_inv_two_bracket hz h
  apply golden_ne_X r
  apply RatFunc.algebraMap_injective ℚ
  simpa [map_mul, map_pow, map_sub, map_add, map_one, RatFunc.algebraMap_X] using hgold

end QOU.QBeta.WenzlWeight
