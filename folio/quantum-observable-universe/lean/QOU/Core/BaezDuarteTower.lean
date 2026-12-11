import Mathlib.NumberTheory.Bernoulli
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.BigOperators

/-!
# QOU.Core.BaezDuarteTower — the Báez-Duarte coefficients as a polynomial tower

Owner, 2026-12-04 (Carl, 21:33Z): "is [there a] better formulation of
transcendentals from RH and P≠NP that is not contrived but natural to the
problems and can be formulated in growth of coefficients?"

L. Báez-Duarte, *A sequential Riesz-like criterion for the Riemann hypothesis*,
Int. J. Math. Math. Sci. 2005:21, 3527–3537: with
`c_k = Σ_{j=0}^{k} (−1)^j C(k,j) / ζ(2j+2)`, RH holds iff `c_k = O(k^{−3/4+ε})`
for every `ε > 0`.

Since `1/ζ(2m) = (2m)! / ((−1)^{m+1} 2^{2m−1} B_{2m}) · π^{−2m}`, each `c_k` is a
polynomial with rational coefficients evaluated at `x = 1/π²`. This file is the
algebraic half: the polynomial tower, over `ℚ` and over any `ℚ`-algebra. The
real place (evaluation at `1/π²` and the identification with `ζ`) is the
Periods bridge `QOU/Transcendental/Bridges/Periods/BaezDuarte.lean`.

## Human-readable statements

* `invZetaCoeff m = (2m)! / ((−1)^{m+1} · 2^{2m−1} · B_{2m})` (Mathlib
  `bernoulli`), the rational number with `1/ζ(2m) = invZetaCoeff m · π^{−2m}`
  for `m ≥ 1`.
* `bdPoly k = Σ_{j ≤ k} (−1)^j C(k,j) · invZetaCoeff (j+1) · X^{j+1} ∈ ℚ[X]`,
  so that `c_k = bdPoly k (1/π²)`.
* `bdTower x k = bdPoly k (x)` in any `ℚ`-algebra `R`; it is the `k`-th forward
  difference of `m ↦ invZetaCoeff (m+1) x^{m+1}` up to sign
  (`bdTower_eq_sum`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.BaezDuarteTower

open Polynomial

/-- `(2m)! / ((−1)^{m+1} · 2^{2m−1} · B_{2m})`. -/
def invZetaCoeff (m : ℕ) : ℚ :=
  (2 * m).factorial / ((-1) ^ (m + 1) * 2 ^ (2 * m - 1) * bernoulli (2 * m))

/-- The Báez-Duarte polynomial `Σ_{j ≤ k} (−1)^j C(k,j) a_{j+1} X^{j+1}`. -/
noncomputable def bdPoly (k : ℕ) : ℚ[X] :=
  ∑ j ∈ Finset.range (k + 1),
    C ((-1) ^ j * (k.choose j : ℚ) * invZetaCoeff (j + 1)) * X ^ (j + 1)

/-- The tower evaluated at a point `x` of any `ℚ`-algebra. -/
noncomputable def bdTower {R : Type*} [CommRing R] [Algebra ℚ R] (x : R) (k : ℕ) : R :=
  aeval x (bdPoly k)

theorem bdTower_eq_sum {R : Type*} [CommRing R] [Algebra ℚ R] (x : R) (k : ℕ) :
    bdTower x k = ∑ j ∈ Finset.range (k + 1),
      algebraMap ℚ R ((-1) ^ j * (k.choose j : ℚ) * invZetaCoeff (j + 1)) * x ^ (j + 1) := by
  simp [bdTower, bdPoly, map_sum, aeval_C, aeval_X_pow]

end QOU.Core.BaezDuarteTower
