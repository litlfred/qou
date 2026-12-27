# Results: least action vs the word-selection rules (issue #16232, bean qou-0fgy)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (commit e4d43cec0f), pushed before the first run.
Producer [`least_action_agreement_probe.py`](least_action_agreement_probe.py), witness
[`least-action-agreement.witness.json`](least-action-agreement.witness.json). Exact integer Laurent
polynomials; run time 0.2 s. Reading-3 pass flags are read from the committed
`h2_ruled_electron` witness (computed at q₀ there). This probe computes no new value at q₀.

## Outcome

| Hypothesis | Result |
|---|---|
| Shift invariance of the Markov trace (all words of length ≤ 4 in σ₁^±, σ₂^±, H₃ vs H₄) | holds exactly |
| G1. Gluon stabilisers: deg_q tr_M = crossing count for all 84 words | **holds** |
| B1. Positive feasible bonds: deg_q = crossing count | **holds** (offset 0 on every positive bond) |
| B2. Least action and fewest crossings pick the same bond on the FULL photon alphabet | **fails**, in all four configurations |
| Calibration: feasible cut-crossing bonds per configuration | 30, 25, 30, 25, matching `h2_ruled_electron/results.md` |

**Gluon stabiliser.** Every letter of the alphabet {σ₀, σ₁, L₊ = σ₀σ₁, L₋ = σ₁σ₀} is positive, so the
dequantised action of a candidate is its crossing count (prop:positive-word-degree, checked here for all
84). On any feasible subset the fewest-crossings rule and least action pick the same words. For this
rule the conjecture holds, as a corollary of a proved result.

**Covalent bond, positive part.** On the feasible bonds built from σ₄, σ₅, σ₆ only, least action picks
σ₅² in every configuration, the same bond as fewest crossings.

**Covalent bond, full photon alphabet.** Bonds with the letters V_s = σ_sσ_{s+1}⁻¹ have degree
offsets −2, −4, −6 and −10 from their crossing count. Their dequantised action falls below that of
σ₅² (degree 2):

| configuration | least action (min deg) | fewest crossings |
|---|---|---|
| order pe (V³ or V⁶) | V₅V₄, deg −2 (4 crossings) | σ₅², deg 2 |
| order ep (V³ or V⁶) | four bonds at deg −1: σ₅V₅, V₄V₅σ₄, V₅σ₆V₅, σ₄V₄V₅ | σ₅², deg 2 |

So on the full feasible set the two rules disagree, and least action is not even unique in order ep.
This matches the conjecture's own scope, which is stated only on positive feasible sets because
inverse letters cancel in the trace. It does not refute the conjecture. It does show that the
open question of the bond under the full photon alphabet (rem:ilp-covalent-bond) is not settled by
least action unless the feasible set is restricted to positive bonds.

**Selection postulate.** Its feasible set (Φ ∈ End(A) on the self-dual curvature subspace) is not
finite; out of scope.

## What this leaves open

- Whether the bond's feasible set should be the positive words. That is a modelling choice of the bond
  rule, not a computation.
- The shortest pure braid of N26 (named in rem:least-action-families) is not tested here.
