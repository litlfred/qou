---
# qou-lkpr
$schema: bean/1.0.0
title: 'Formalise in Lean: the Temperley-Lieb Bratteli walk reverses infinitely often almost surely (prop:tl-bratteli-walk item 4)'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - citation-lean
created_at: 2026-12-11T12:00:00Z
updated_at: 2026-12-15T16:00:00Z
---

Citation-Lean bean from the 2026-12-11 result-completeness drain (owner 2026-12-11: "external citation counts as a proof.... but then needs bean to formalize in lean"). Item 4 of prop:tl-bratteli-walk applies Levy's conditional second Borel-Cantelli lemma (Mathlib MeasureTheory.ae_mem_limsup_atTop_iff, cited as mathlib2020) to the uniform bound p_down(n) >= 1/[2]^2 (Lean p_down_ge). The bound is formalised; the walk as a stochastic process is not.

## Done when

The walk is constructed in Lean as a Markov chain on the two-row Bratteli diagram with the weights p_up, p_down (e.g. via ProbabilityTheory.Kernel / Ionescu-Tulcea), and the almost-sure statement "infinitely many down steps" is proved from p_down_ge and ae_mem_limsup_atTop_iff.

## Fill-lean 2026-12-11 (qou PR #13691, branch claude/fill-lean-D1-2026-12-11)

Proved: QOU/Transcendental/Probability/TLBratteliWalkReversals.lean, tl_bratteli_walk_statement (Kernel.traj walk from vertex 0; a.s. infinitely many down steps via ae_mem_limsup_atTop_iff and p_down_ge).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
