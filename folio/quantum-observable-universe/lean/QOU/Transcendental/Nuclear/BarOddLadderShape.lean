import QOU.Transcendental.Nuclear.LeverLogDerivative
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.Calculus.MeanValue

set_option autoImplicit false

/-!
# The bar-odd ladder shape — the c₃ S falsification kit as a class

Machine-checked skeleton of everything the merged probe chain established
about the c₃ bar-odd `S` (PRs #3540/#3562/#3596/#3621 + the q* probes):
`S = A/u³` with `A` smooth, `A(q*) = 0` (q* = the decay-sector determination
of q₀, 80.3 % muon-ward), `A′(q*) ≈ +2.37 > 0`, and `u > 0` (the ladder
lever).  The class fields encode those *hypotheses*; the theorems below
**derive** the observed phenomenology from them, sorry-free:

* the S sign-flip across q* (`eventually_sign_flip_S`) — the "hard fact" of
  the 2026-07-11 S-leak audit, here a consequence, not an observation;
* the un-levered identity `S·u³ = A` (the round-1 `r = S·u³` reframing);
* `hasDerivAt_S_at_qstar`: at q* the S-slope is **exactly** `A′/u(q*)³` —
  the pure static lever with zero log-derivative correction (because
  `A(q*) = 0`), chaining the merged `LeverLogDerivative` decomposition.

The **numerical instance** of this class is witnessed by the committed
probes (`qbeta-c3-phib-mq-logderivative-constraint`, the q* full-precision
witness).  The **geometric instance** — realizing `A/u³` as `Im 𝔙(m(q))` of
a categorical meridian assignment through the (now unconditionally
inhabited) `FaddeevPhi`/`phiBProd` — is the single named open problem
(`conj:algebraic-geometric-dilog-equivalence`).  Per §3b-tax the class
carries content-bearing hypothesis fields and no conclusion projection.

-- Ref: [leitner2026] docs/coordination/1ppq-qbeta.md (Φ_b arc entries, 2026-07-11/12)

Archimedean step: T3 `unlevered`. The remaining 3 statement(s) of this file are one per module in the `BarOddLadderShape/` chain; import `QOU.Transcendental.Nuclear.BarOddLadderShape.HasDerivAtSAtQstar` for all of them.

-/

namespace QOU.QBeta

open Filter

/-- **Bar-odd ladder shape** (hypothesis carrier, §3b): `S = A/u³` with a
positive lever `u`, a simple zero of the numerator at `q*`, and positive
numerator slope `A′` there.  All fields are the *measured/derived inputs*
of the c₃ bar-odd chain; the theorems below are consequences. -/
class BarOddLadderShape (S A u : ℝ → ℝ) (qstar A' : ℝ) : Prop where
  /-- The ladder shape `S = A/u³` (the N=3 rung lever). -/
  ladder : ∀ q, S q = A q / u q ^ 3
  /-- The lever is positive (substrate `u = b·ℏ_q² > 0` for `q > 1`). -/
  u_pos : ∀ q, 0 < u q
  /-- The numerator vanishes at the decay-sector determination `q*`. -/
  zero_at_qstar : A qstar = 0
  /-- The numerator is differentiable at `q*` with derivative `A′`. -/
  deriv_at_qstar : HasDerivAt A A' qstar
  /-- The numerator slope at `q*` is positive (measured `A′ ≈ +2.37`). -/
  slope_pos : 0 < A'

namespace BarOddLadderShape

variable {S A u : ℝ → ℝ} {qstar A' : ℝ}

/-- The un-levered identity `S·u³ = A` — the round-1 `r = S·u³` reframing,
now an algebraic consequence of the class. -/
theorem unlevered [h : BarOddLadderShape S A u qstar A'] (q : ℝ) :
    S q * u q ^ 3 = A q := by
  rw [h.ladder q]
  field_simp [(h.u_pos q).ne']


end BarOddLadderShape
end QOU.QBeta
