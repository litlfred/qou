import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.EnvelopeSTotalConcreteOfUniqueCollision
import QOU.Core.FiveTwoCollisionAlgebra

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

## The two hypotheses that need more than a pointwise argument

* `heⱼ` for the pair needs `k = 0`, and no term-by-term bound on the four `arg`s
  reaches it (they sum to 11.857 > 2π, Route 36 G13). It is proved in
  `FiveTwoEnvelopeInstance/HeYpair` and `HeYpairReal`.
* `hcont` on the **closed** interval: at `φ = π` the `Li₂` argument sits on the
  cut. It is proved in `FiveTwoEnvelopeInstance/ContinuousOnEnvelopeSConcrete`.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

The earlier steps of this file are a chain of modules under `FiveTwoEnvelopeInstance/`, one
archimedean step each (issue #12834).

Archimedean step: T1 envelopeS_total_concrete_final
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **The collision EXISTS at the exact closed-form root
`arccos ((3 − (5 + 4√2)√(8√2 − 11)) / 4)`**: at `t* = (1 + √(8√2 − 11)) / 2 ∈ (1/2, 1)`,
`collQuartic t* = 0` and `unitCubic c* t* = 0` (`QOU.Core.FiveTwoCollisionAlgebra`),
so `realRootPath (arccos c*) = t*` and `pairDisc (arccos c*) = 0`. -/
theorem exists_collision : ∃ c ∈ Set.Ioo (0 : ℝ) π, pairDisc c = 0 := by
  set s : ℝ := Real.sqrt 2
  have hs0 : 0 ≤ s := Real.sqrt_nonneg 2
  have hs : s ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h11 : (11 : ℝ) < 8 * s := by nlinarith [hs0, hs]
  have h12 : 8 * s < (12 : ℝ) := by nlinarith [hs0, hs]
  set r : ℝ := Real.sqrt (8 * s - 11)
  have hr0 : 0 < r := Real.sqrt_pos.mpr (by linarith)
  have hr : r ^ 2 = 8 * s - 11 := Real.sq_sqrt (by linarith)
  have hr1 : r < 1 := by nlinarith [hr0, hr, h12]
  set t0 : ℝ := (1 + r) / 2
  set c0 : ℝ := (3 - (5 + 4 * s) * r) / 4
  have hT : 2 * t0 = 1 + r := by ring
  have hC : 4 * c0 = 3 - (5 + 4 * s) * r := by ring
  have hc0_lt : c0 < 1 := by nlinarith [hr0, hs0]
  have hc0_gt : -1 < c0 := by
    have hprod : ((5 + 4 * s) * r) ^ 2 < 49 := by
      have hsq : ((5 + 4 * s) * r) ^ 2 = 13 + 16 * s := by
        linear_combination ((5 + 4 * s) ^ 2) * hr + (128 * s + 144) * hs
      nlinarith [hs0, hs, hsq]
    have hpos : 0 ≤ (5 + 4 * s) * r := by positivity
    have hlt7 : (5 + 4 * s) * r < 7 := by nlinarith [hprod, hpos]
    linarith
  have hcos : Real.cos (Real.arccos c0) = c0 := Real.cos_arccos hc0_gt.le hc0_lt.le
  have harc0 : 0 < Real.arccos c0 := by
    rcases eq_or_lt_of_le (Real.arccos_nonneg c0) with heq | hlt
    · exfalso; rw [← heq, Real.cos_zero] at hcos; linarith
    · exact hlt
  have harcpi : Real.arccos c0 < π := by
    rcases lt_or_eq_of_le (Real.arccos_le_pi c0) with hlt | heq
    · exact hlt
    · exfalso; rw [heq, Real.cos_pi] at hcos; linarith
  refine ⟨Real.arccos c0, ⟨harc0, harcpi⟩, ?_⟩
  have hcub : unitCubic c0 t0 = 0 := by
    have hrel := collCos_relation hs hr hT hC
    unfold unitCubic
    linear_combination -hrel
  have ht_eq : realRootPath (Real.arccos c0) = t0 := by
    unfold realRootPath
    rw [hcos]
    exact (eq_realRoot hc0_lt.le (by linarith : 0 < t0) hcub).symm
  have hpm : pairDisc (Real.arccos c0) * realRootPath (Real.arccos c0) ^ 2
      * (realRootPath (Real.arccos c0) - 1) ^ 2 =
        collQuartic (realRootPath (Real.arccos c0)) :=
    pairDisc_mul_eq_collQuartic (unitCubic_realRootPath (Real.arccos c0))
  have hq0 : collQuartic t0 = 0 := by
    have := collQuarticG_of hs hr hT
    unfold collQuartic collQuarticG at *
    exact this
  rw [ht_eq, hq0] at hpm
  have hpos_fac : 0 < t0 ^ 2 * (t0 - 1) ^ 2 :=
    mul_pos (sq_pos_of_pos (by linarith)) (sq_pos_of_neg (by linarith))
  have hzero : pairDisc (Real.arccos c0) * (t0 ^ 2 * (t0 - 1) ^ 2) = 0 := by
    linear_combination hpm
  rcases mul_eq_zero.mp hzero with hz | hfac
  · exact hz
  · exfalso; linarith

/-- **The transport, unconditionally.**

    envelopeS Yreal Ypair.1 Ypair.2 π = envelopeS Yreal Ypair.1 Ypair.2 0 + π²

Gap A, closed. Every hypothesis is discharged: the labelling is constructed, its
branch routing settled, `VSide` and the two log sums proved at it, `heⱼ` pinned by
`k = 0` in four regimes, continuity carried across the cut at `φ = π` by
`continuousAt_re_cLiTwoExt`, and the collision both exhibited in closed form at
`arccos ((3 − (5 + 4√2)√(8√2 − 11)) / 4)` and shown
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
