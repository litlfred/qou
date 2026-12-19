import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The degenerate quark crossing is not a rescaled gl₅ `Λ²` braiding

With Hecke normalisation (eigenvalues `q, −qi` per strand, `q * qi = 1`):

* the Deligne quark crossing `R_W ⊗ R_V` at equal parameters has eigenvalues `q², −1, qi²`
  (`QuarkCrossingMixedChannels`, `w = u = q`);
* the gl₅ braiding of `Λ²5` past `Λ²5` has eigenvalues `q², −1, qi⁴`. On the totally antisymmetric
  summand it is the product of four crossings, each acting by `−qi`. The values were computed exactly
  in `computations/probes/quark_crossing_lambda2/` at `q = 2` and `q = 3/2`.

`no_rescaling`: no overall scalar `κ` carries the second set to the first with `−1 ↦ −1` and
`qi⁴ ↦ qi²`, unless `qi² = 1`. So the degenerate quark crossing is not the `Λ²` braiding of one gl₅
Hecke tower restricted to `Q = W ⊗ V`, even up to normalisation. Scope (a): this rules out that one
mechanism and says nothing about others.

-- Ref: [leitner2026] computations/probes/quark_crossing_lambda2/PREREGISTRATION.md
-/

namespace QOU.StandardModel.QuarkCrossingVsLambdaTwo

variable {R : Type*} [CommRing R]

/-- Each crossing acts by `−qi` on the antisymmetric channel, so four of them give `qi⁴`. -/
theorem four_antisym_crossings (qi : R) : (-qi) * (-qi) * (-qi) * (-qi) = qi ^ 4 := by ring

/-- At `w = u = q` the fully antisymmetric Deligne eigenvalue is `qi²`. -/
theorem deligne_antisym (qi : R) : (-qi) * (-qi) = qi ^ 2 := by ring

/-- A common rescaling matching `−1 ↦ −1` and `qi⁴ ↦ qi²` forces `qi² = 1` (given `q * qi = 1`). -/
theorem no_rescaling (q qi κ : R) (hqi : q * qi = 1) (h1 : κ * (-1) = -1)
    (h2 : κ * qi ^ 4 = qi ^ 2) : qi ^ 2 = 1 := by
  have hκ : κ = 1 := by linear_combination -h1
  subst hκ
  linear_combination (q ^ 2) * h2 - (q * qi + 1) * (qi ^ 2 - 1) * hqi

end QOU.StandardModel.QuarkCrossingVsLambdaTwo
