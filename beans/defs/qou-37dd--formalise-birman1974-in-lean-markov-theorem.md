---
# qou-37dd
$schema: bean/1.0.0
title: Formalise birman1974 in Lean (prop:markov-theorem, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T12:34:02Z
parent: qou-pcit
---

`prop:markov-theorem` (`folio/quantum-observable-universe/braids-and-knots/markov-theorem.ts`) is provedIn **birman1974**: Ch. 2 (Markov's theorem, first complete proof).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.LinkCarrier.MarkovTheorem`
- Block caveat: Lean pending: the statement is formalised (easy direction proved); the hard direction needs a geometric link carrier (PL links up to isotopy) with a closure map from braids, beyond the braid-closure and Markov-move types (F14). Tracked in bean 37dd.

The block's caveat already says "Tracked in bean 37dd", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement birman1974 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

qou-b44n was a duplicate and is scrapped; the work continues here. Its acceptance test, kept here: a Lean proof that braids with isotopic closures are Markov equivalent, on a geometric link carrier; lean.ref points at it. The easy direction is already proved in LinkCarrier.lean.

- 2026-12-22 claimed by thread "Build knot-theory Lean layer" (round 5, knot-layer cited).
- 2026-12-22 sizing (thread "Build knot-theory Lean layer", main 25651c4f38): the repo has a braid carrier (`QOU/BraidsAndKnots/LinkCarrier.lean`: Braid, MarkovEquiv, BraidClosure, statements `AlexanderTheorem`/`MarkovTheorem` as Props over an abstract `LinkModel`) and a combinatorial diagram layer (`MathlibExt/LinkDiagramCode.lean`, Reidemeister moves; `HeckeTemperleyLieb/LinkDiagramMarkov.lean`). Mathlib has no PL topology, no isotopy of links, no Seifert surfaces. Markov hard direction on a diagram model: Traczyk's or Morton's threading proof, after Alexander/Vogel. Size: larger than Alexander, multi-month; not started. Kept in-progress for the owner card.

## 2026-12-23, hard direction in progress

Threads "Complete the mass theory results, I–P" (branch `claude/project-thread-e5cdx0-markov`), T3 braid thread and lane 3. Proved, standard axioms only: the geometric half, stabilisation adds one letter, the one-corner move, independence of the cutting (`QOU.MathlibExt.PL.independent`), and `library_markov_of_isotopyInvariant` (`QOU/BraidsAndKnots/GenBraid/MarkovHard.lean`), which is the theorem for the library's Artin braid groups with one hypothesis. The hypothesis follows from `DeltaTransport`, which lane 3 is proving. No PR yet; an owner card comes first.


## Summary of Changes
PR #18180 merged 2026-12-23 13:36Z (closes #18146, DR-2095): Markov's theorem is proved in Lean on polygonal links and the block's lean.ref points at the theorem.
