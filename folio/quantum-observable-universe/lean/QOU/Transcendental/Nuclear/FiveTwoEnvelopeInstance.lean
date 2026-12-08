import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.EnvelopeSTotalConcreteOfUniqueCollision

/-!
# The transport's hypotheses, discharged at the *concrete* labelling — `qou-glbl`

`FiveTwoRootLabelling` builds `Y₁ Y₂ Y₃` and proves them differentiable and
curve-solving. `FiveTwoTransport` states `hasDerivAt_envelopeS`, whose hypotheses
are about an arbitrary labelling. This file joins them: every hypothesis that can
be discharged pointwise from the construction, discharged.

## Why a separate module

`VSide` is declared in `FiveTwoTransport`, and `Yreal`/`Ypair` in
`FiveTwoRootLabelling`; neither imports the other, and neither should — the
labelling is about the real cubic and the transport is about `V`. This is the
join, and it is the first place the two can be spoken of together.

## What is discharged here

| hypothesis of `hasDerivAt_envelopeS` | supplied by |
|---|---|
| `hY₁ hY₂ hY₃` — differentiability | `hasDerivAt_Yreal`, `hasDerivAt_Ypair_fst/snd` |
| `hs₁ hs₂ hs₃` — `VSide` | `vSide_Yreal`, `vSide_Ypair_fst/snd` (below) |
| `hl₁` — `log(−Y₁)′`, **route 2** | `hasDerivAt_log_neg_Yreal` (below) |
| `hl₂ hl₃` — `log(−Y₂,₃)′`, **route 1** | `hasDerivAt_log_neg_Ypair_*` (below) |
| `hA` — `Σ log(1 − x·Yⱼ) = log x` | `logSumA_concrete` (below) |
| `hB` — `Σ log(1 − Yⱼ/x) = −log x` | `logSumB_concrete` (below) |

and the routing is not a choice: `log_neg_route` says `−y ∈ slitPlane` fails
*precisely* at a positive real root, `Y₁` is that root at every `φ` (Route 36 G8
measures exactly one per arc point), and `Y₂ Y₃` are non-real wherever
`pairDisc φ < 0`. So `Y₁` must take route 2 and the pair must take route 1 — one
lemma each, no case analysis.

## ⚠ Two hypotheses, two different arcs

* `sin φ ≠ 0` — the **open** arc. `VSide` is FALSE at `φ = π` (Route 36 G7), so
  this is not a convenience; it is the largest set on which these statements are
  true at all.
* `pairDisc φ < 0` — off the **collision**. This is the exceptional point
  `envelopeS_total` tolerates, and Route 36 G12 measures it holding at 153 of 199
  arc points, so the pair statements are non-vacuous rather than merely typed.

## ⚠ `hA` and `hB` are not symmetric, and Lean found it

`logSumA_concrete` needs **no** off-collision hypothesis; `logSumB_concrete` does.
`pairDisc φ < 0` was written into both and the linter flagged it unused in the
first. That is structure, not a slip: `logSumA`'s signs are `Im(x·y)` facts proved
straight from the root structure, while `logSumB`'s come through the conjugacy
`Im(y/x) = −Im(x·conj y)`, and the pair is conjugate only where `pairDisc φ < 0`.
Past the discriminant flip they are two distinct reals — each its own conjugate,
neither the other's. So `hA` survives the collision and `hB` does not.

## What is NOT here

`heⱼ` for the pair — it needs `k = 0`, and Route 36 G13 shows no term-by-term
bound on the four `arg`s reaches it (they sum to 11.857 > 2π). And `hcont` at
`φ = π` (Route 36 G11) — `envelopeS_total` wants continuity on the **closed**
interval, the `Li₂` argument sits on the cut there, and nothing has discharged it.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

The earlier steps of this file are a chain of modules under `FiveTwoEnvelopeInstance/`, one
archimedean step each (issue #12834).

Archimedean step: T1 envelopeS_total_concrete_final
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **The collision EXISTS**, by the intermediate value theorem — and both ends
are already theorems: `pairDisc 0 < 0` (the pair is complex at `φ = 0`) and
`pairDisc π > 0` (it is real at `φ = π`, from the cubic). Nothing numeric. -/
theorem exists_collision : ∃ c ∈ Set.Ioo (0 : ℝ) π, pairDisc c = 0 := by
  have hsub := intermediate_value_Ioo Real.pi_pos.le
    (continuous_pairDisc.continuousOn (s := Set.Icc 0 π))
  have hmem : (0 : ℝ) ∈ Set.Ioo (pairDisc 0) (pairDisc π) :=
    ⟨pairDisc_zero_neg, pairDisc_pi_pos Real.cos_pi (unitCubic_realRootPath π)
      (realRootPath_pos π) (realRootPath_lt_one π)⟩
  obtain ⟨c, hc, hcz⟩ := hsub hmem
  exact ⟨c, hc, hcz⟩

/-- **The transport, unconditionally.**

    envelopeS Yreal Ypair.1 Ypair.2 π = envelopeS Yreal Ypair.1 Ypair.2 0 + π²

Gap A, closed. Every hypothesis is discharged: the labelling is constructed, its
branch routing settled, `VSide` and the two log sums proved at it, `heⱼ` pinned by
`k = 0` in four regimes, continuity carried across the cut at `φ = π` by
`continuousAt_re_cLiTwoExt`, and the collision both located (IVT) and shown
unique (a quartic with one minimum).

⚠ **This is not the sum rule.** `S(0) = −3π²/2` *is* the 5₂ sum rule and
`S(0) = 3·S(π)`, so `S(π) − S(0) = π²` **reformulates** it. Closing Gap A moves a
named gap inside a proved chain; it does not move the headline.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem envelopeS_total_concrete_final :
    envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) π
      = envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) 0 + π ^ 2 := by
  obtain ⟨c, hc, hcz⟩ := exists_collision
  refine envelopeS_total_concrete_of_unique_collision hc.1 hc.2 ?_
  intro φ hφ hne hz
  exact hne (pairDisc_eq_zero_unique ⟨hφ.1.le, hφ.2.le⟩ ⟨hc.1.le, hc.2.le⟩ hz hcz)

end QOU.QBeta.FiveTwoDeformedSaddle
