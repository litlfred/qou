import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# QOU.QBeta.LadderCoeffNormalisation — `c₂` and `c̃₂` are different quantities,
# and the offset between them is exactly `1/8`.

Bean `qou-f09n` recorded a symbol collision: three distinct quantities in the
Q_β channel are all written `c₂`. Two of them come from the *same* model read
two ways, and the owner ruled (2026-08-16) that they get short distinct names,
following the register's existing `w_λ` / `w̃_λ` convention:

| name | value | what it is |
|---|---|---|
| `c₂` | `−1` | coefficient of the explicit ladder factor `(1 + c₂ x²)` |
| `c̃₂` | `−9/8` | `x²` coefficient of the normalised series |

This file proves the relation that makes those *two names for one model*
legitimate rather than a contradiction:

    c̃₂ = c₂ − 1/8      (`normalisedQuadCoeff_eq`)

so at `c₂ = −1` the normalised coefficient is `−9/8` (`normalisedQuadCoeff_at_neg_one`).
Neither number is wrong; they are related by an exact offset contributed by
the cosine factor, not by anything about `c₂`.

**Why the offset is `1/8` and not `1/2`.** The model's cosine factor is
`cos(A − x/2)`, and the half-argument is what supplies it: the second
derivative at `0` is `−cos A / 4`, so the quadratic Taylor coefficient is
`−cos A / 8`, i.e. `−1/8` after normalising by `cos A`. The value is
independent of `A` — the `A`-dependence cancels in the normalisation, which is
why the offset is a clean rational and not a function of the anchor.

**Scope.** This is a statement about reading one model two ways. It gives no
`c₂` value, no derivation of `A` (the ladder's phase `α`, un-derived in both
Markov conventions), and no accuracy claim. It exists so that the naming
decision rests on a theorem rather than on a symbolic run.

Base ring `ℝ`, per §7c: `Real.cos` is genuinely archimedean, so this belongs
on the real side of the substrate/archimedean wall.

-- Ref: [leitner2026] bean `qou-f09n` (owner naming ruling, 2026-08-16);
-- `computations/qbeta/qbeta_ck_cache.py` (the `c₂ = −1` factor);
-- `computations/qbeta/qbeta_alpha_eff_ladder_reconciliation_probe.py`
-- (which measured the `−9/8` and reported it as a discrepancy).

Archimedean step: T3 `hasDerivAt_cosFactor`. The remaining 7 statement(s) of this file are one per module in the `LadderCoeffNormalisation/` chain; import `QOU.Transcendental.Nuclear.LadderCoeffNormalisation.NormalisedQuadCoeffAtNegOne` for all of them.
-/

namespace QOU.QBeta

open Real

/-- The ladder's cosine factor as a function of the ladder variable, with the
phase `A` held fixed. In the producer this is `cos(α − u/2)` with `A = α`. -/
noncomputable def cosFactor (A x : ℝ) : ℝ := Real.cos (A - x / 2)

/-- The committed one-rung model: the cosine factor times the explicit
quadratic factor `(1 + c x²)`. In the producer, `c = c₂ = −1`. -/
noncomputable def ladderModel (A c x : ℝ) : ℝ :=
  cosFactor A x * (1 + c * x ^ 2)

/-- `d/dx cos(A − x/2) = sin(A − x/2)/2`. -/
theorem hasDerivAt_cosFactor (A x : ℝ) :
    HasDerivAt (cosFactor A) (Real.sin (A - x / 2) / 2) x := by
  have hin : HasDerivAt (fun t : ℝ => A - t / 2) (-(1 / 2)) x := by
    simpa using ((hasDerivAt_id x).div_const 2).const_sub A
  have := (Real.hasDerivAt_cos (A - x / 2)).comp x hin
  convert this using 1
  · rfl
  ring

/-- The normalised quadratic (Taylor) coefficient of the model: the second
derivative at `0`, divided by `2!` and by the model's own value at `0`. This
is the `c̃₂` of the naming ruling. -/
noncomputable def normalisedQuadCoeff (A c : ℝ) : ℝ :=
  deriv (deriv (ladderModel A c)) 0 / (2 * ladderModel A c 0)

end QOU.QBeta
  · rfl
