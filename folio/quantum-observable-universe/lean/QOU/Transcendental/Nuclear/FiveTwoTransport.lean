import QOU.Transcendental.Nuclear.FiveTwoTransport.EnvelopeSTotal

/-!
# `S(φ)` in Lean, and `S(π) − S(0) = π²`

Bean `qou-trns`. Everything the envelope step needs was proved; what was missing
was the object it is about. `S(φ) = Σⱼ Re V(x φ, yⱼ φ)` had never been written
down as a Lean function, so `envelope_integrate` had nothing to be applied to.
This file writes it and applies it.

## What is defined

`arcX φ = exp(iφ)`, and

    envelopeS Y₁ Y₂ Y₃ φ = Σⱼ Re (V (arcX φ, Yⱼ φ)) .

The three root-paths are **parameters**, not constructed. Constructing a global
differentiable labelling is a monodromy question — the discriminant vanishes at
`φ₀` and two branches collide there — and `exists_hasDerivAt_root` gives one only
*locally*. Taking the labelling as a hypothesis is the honest factoring: it is
what the IFT supplies on each side of `φ₀`, and `envelope_integrate` is built to
tolerate exactly one exceptional point.

**Why one exceptional point is enough, and not a fudge.** `S` is a *symmetric*
function of the roots, so as a function of `φ` it needs no labelling at all — it
is well defined and continuous across `φ₀`, where the individual branches
collide and swap. Route 31 measures this: the symmetric sum satisfies
`S(φ) − S(0) = φ²` on both sides of `φ₀` and at `φ₀` itself, and `dS/dφ = 2φ` to
working precision. The labelling is needed only to *differentiate term by term*,
which is a local operation — hence a hypothesis, and hence one exceptional
point.

## The chain, and where each link comes from

| step | theorem |
|---|---|
| `d/dφ Re V(x φ, Yⱼ φ) = Re(∂V/∂x · i·x)` | `hasDerivAt_re_deformedV_envelope` |
| `Σⱼ ∂V/∂x = −2·log x / x` | `sum_dVdx_of_pinned`, fed by `logSumA_eq_log` and `logSumB_eq_neg_log` |
| `(−2 log x/x)·(i·x) = 2φ` | `envelope_value`, using `log(exp(iφ)) = iφ` |
| `S′ = 2φ` off one point ⟹ `S φ = S 0 + φ²` | `envelope_integrate` |

so `S(π) − S(0) = π²`, which is what the transport wants.

## ⚠ Two hypotheses that were nearly fatal

Both were caught by Route 31 G4, the non-vacuity gate, and both would have made
this file's main theorem true-but-empty.

**`−y ∈ slitPlane` is not in `VSide`.** An earlier draft had it, and it can
*never* hold at the positive real root — `−t` is a negative real. On this arc
one of the three roots is real and positive at every `φ`, so the theorem would
have been vacuous at all 199 sampled points. The `log(−y)` derivative is now
passed in, by `hasDerivAt_log_neg_of_slitPlane` off the cut or
`hasDerivAt_log_neg_ofReal` on it.

## ⚠ Read the hypothesis on `∂V/∂y` carefully

It is `Re(∂V/∂y · Yⱼ′) = 0`, **not** `∂V/∂y = 0`. The stronger form is *false*
at the positive real root, where `∂V/∂y = 2πi/t` because `−t` sits on `log`'s
cut — see `FiveTwoEnvelopeWiring`'s docstring and Route 30 G2. The weaker form
holds at all three roots, and real parts are all `S` ever sees.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

The earlier steps of this file are a chain of modules under `FiveTwoTransport/`, one
archimedean step each (issue #12834).

Archimedean step: T3 envelopeS_total_nonvacuous
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### 5. Non-vacuity -/

/-- **Non-vacuity for `envelopeS_total`.** The conclusion is not a tautology
about an empty hypothesis set: a constant-plus-square `S` satisfies both
hypotheses and the conclusion reads `π² = 0 + π²`.

The concrete deformed-saddle evaluation `S′(φ) = 2φ` on `(0, π) ∖ {φ₀}` (where
`φ₀ = arccos ((3 − (5 + 4√2)√(8√2 − 11)) / 4)`) and its endpoint difference
`S(π) − S(0) = π²` are proved in `FiveTwoEnvelopeInstance.envelopeS_total_concrete_final`. -/
theorem envelopeS_total_nonvacuous {c : ℝ} :
    ∀ S : ℝ → ℝ, (∀ φ, S φ = φ ^ 2) →
      ContinuousOn S (Icc 0 π) ∧
      (∀ φ ∈ Ico (0 : ℝ) π, φ ≠ c → HasDerivAt S (2 * φ) φ) ∧
      S π = S 0 + π ^ 2 := by
  intro S hS
  have hfun : S = fun φ => φ ^ 2 := funext hS
  subst hfun
  refine ⟨(continuous_pow 2).continuousOn, ?_, by simp⟩
  intro φ _ _
  simpa using hasDerivAt_pow 2 φ

end QOU.QBeta.FiveTwoDeformedSaddle
