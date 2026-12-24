---
# qou-rvi0
$schema: bean/1.0.0
title: Formalise jones1987 in Lean (thm:jones-markov-trace, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T18:35:33Z
parent: qou-pcit
---

`thm:jones-markov-trace` (`folio/quantum-observable-universe/quantum-observable-universes/jones-markov-trace.ts`) is provedIn **jones1987**: Thm 5.1 (Ocneanu trace: existence and uniqueness); (5.4) (weights on irreducibles); §11 (Temperley–Lieb quotient and the V polynomial).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Braiding.jonesMarkov_H3_conventionD`
- Block caveat: Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` constructs `rankOneMarkov` (`q = 1` over `ℚ`) inhabiting `QOU.Hecke.MarkovTrace` and `QOU.Shared.MarkovTraceContext`.

Beans the block already names: qou-d4kh (todo), qou-x60n (completed), qou-z9ws (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement jones1987 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed: existence, uniqueness, weights and their vanishing for every n.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): proved: `QOU.SchurWeyl.JonesMarkovTrace.jones_markov_trace` plus tr_loop, tr_stabilise, tr_stabilise_neg, tr_skein (lean/BraidKnotOctonion/JonesMarkovTraceAllStrands.lean), commit 8e0e527b79 on local branch lane2-markov-weights. Not formalised: Markov's theorem (braids to links) and uniqueness of V(t) from the skein relation. Waits for the owner's card on the PR.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of thm:jones-markov-trace is `QOU.SchurWeyl.JonesMarkovTrace.jones_markov_trace`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
