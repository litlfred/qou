import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.EdgeEvaluationState — which state evaluates the braiding on an edge (Reading class, NO instance claimed)

Audit: `docs/audits/2026-12-06-gibbs-state-two-leg-gap-survey.md` (chip-away round, T6).

Exact facts (generic commutative ring, §7c; no inverse, no ordering): on `V ⊗ V` the braiding `Ř` has diagonal
entries `q, q - qi, 0, q` on `e₁e₁, e₁e₂, e₂e₁, e₂e₂` (`q * qi = 1`).

* The unnormalised Gibbs product weights are `q², 1, 1, qi²` (normaliser `(q + qi)²`), so the Gibbs sum is `q³ + q`,
  and `z_D (q² + 1) = q³` makes it `z_D · (q + qi)²`: **z_D is the Gibbs product-state mean of `Ř`**.
* The uniform mean is `(3q - qi)/4`, and `4 (z_D - u) q (q² + 1) = (q² - 1)²`: the uniform and Gibbs means differ by
  an exact square and agree only at `q² = 1`.

The class `EdgeEvaluatedInState` states the reading and nothing else: a lone edge is evaluated in the Gibbs state, a shared
edge keeps the bulk value. It does not derive why. Nothing here is Derived; no measured value enters.
-/

set_option linter.unusedSectionVars false

namespace QOU.Core

variable {R : Type*} [CommRing R]

/-- Unnormalised Gibbs product sum of the diagonal of `Ř` (weights `q², 1, 1, qi²`). -/
def gibbsSum (q qi : R) : R := q ^ 2 * q + 1 * (q - qi) + 1 * 0 + qi ^ 2 * q

theorem gibbsSum_eq {q qi : R} (hq : q * qi = 1) : gibbsSum q qi = q ^ 3 + q := by
  unfold gibbsSum
  linear_combination (qi) * hq

/-- `z_D` is the Gibbs product-state mean of `Ř`: `gibbsSum = z_D · (q + qi)²`. -/
theorem gibbsMean_eq_zD {q qi zD : R} (hq : q * qi = 1) (hz : zD * (q ^ 2 + 1) = q ^ 3) :
    gibbsSum q qi = zD * (q + qi) ^ 2 := by
  rw [gibbsSum_eq hq]
  have h1 : q + qi = qi * (q ^ 2 + 1) := by linear_combination (-q) * hq
  rw [h1]
  linear_combination (-(qi ^ 2 * (q ^ 2 + 1))) * hz + (-(q * (q ^ 2 + 1) * (q * qi + 1))) * hq

/-- Uniform versus Gibbs mean: an exact square. -/
theorem uniform_gap {q qi zD u : R} (hq : q * qi = 1) (hz : zD * (q ^ 2 + 1) = q ^ 3)
    (hu : 4 * u = 3 * q - qi) : 4 * (zD - u) * q * (q ^ 2 + 1) = (q ^ 2 - 1) ^ 2 := by
  linear_combination (4 * q) * hz - (q * (q ^ 2 + 1)) * hu + (q ^ 2 + 1) * hq

/-- Reading (hypothesis class, no instance): a lone edge (at most one cell) is evaluated in the Gibbs state, a shared
edge keeps the bulk value `half`. -/
class EdgeEvaluatedInState (q qi half : R) (cells : ℕ) (share : R) : Prop where
  lone : cells ≤ 1 → share * (q + qi) ^ 2 = gibbsSum q qi
  shared : 2 ≤ cells → share = half

/-- Given the reading, a lone edge carries `z_D` whenever `(q + qi)²` cancels. -/
theorem EdgeEvaluatedInState.lone_eq_zD {q qi half zD share : R} {cells : ℕ}
    (h : EdgeEvaluatedInState q qi half cells share) (hq : q * qi = 1) (hz : zD * (q ^ 2 + 1) = q ^ 3)
    (hc : cells ≤ 1) (hcancel : ∀ a b : R, a * (q + qi) ^ 2 = b * (q + qi) ^ 2 → a = b) : share = zD :=
  hcancel _ _ ((h.lone hc).trans (gibbsMean_eq_zD hq hz))

end QOU.Core
