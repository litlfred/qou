---
# qou-1js9
$schema: bean/1.0.0
title: Formalise alexander1923 in Lean (prop:alexander-theorem, provedIn)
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

`prop:alexander-theorem` (`folio/quantum-observable-universe/braids-and-knots/alexander-theorem.ts`) is provedIn **alexander1923**: the lemma of the paper; modern account in birman1974, Ch. 2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.LinkCarrier.AlexanderTheorem`
- Block caveat: Lean pending: the statement is formalised; the proof needs a geometric link carrier (PL links up to isotopy) with a closure map from braids and the braiding of link diagrams, beyond the braid-closure and Markov-move types (F14). Tracked in bean 1js9.

The block's caveat already says "Tracked in bean 1js9", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement alexander1923 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

qou-twvk was a duplicate and is scrapped; the work continues here. Its acceptance test, kept here: a Lean proof that every PL link is isotopic to a closed braid, on a geometric link carrier; lean.ref of prop:alexander-theorem points at the theorem.

- 2026-12-22 claimed by thread "Build knot-theory Lean layer" (round 5, knot-layer cited).
- 2026-12-22 sizing (thread "Build knot-theory Lean layer", main 25651c4f38): the repo has a braid carrier (`QOU/BraidsAndKnots/LinkCarrier.lean`: Braid, MarkovEquiv, BraidClosure, statements `AlexanderTheorem`/`MarkovTheorem` as Props over an abstract `LinkModel`) and a combinatorial diagram layer (`MathlibExt/LinkDiagramCode.lean`, Reidemeister moves; `HeckeTemperleyLieb/LinkDiagramMarkov.lean`). Mathlib has no PL topology, no isotopy of links, no Seifert surfaces. Smallest honest layer for Alexander: diagrams mod Reidemeister as the link model (Reidemeister's theorem itself is then a further citation), plus Vogel's algorithm (Seifert circles made coherent by Reidemeister II moves) to produce a braid. Size: several thousand lines, multi-week; not started. No proof assistant formalisation of Alexander's theorem is known to me. Kept in-progress for the owner card in that thread.


## Summary of Changes
PR #18180 merged 2026-12-23 13:36Z (closes #18146, DR-2095): Alexander's theorem is proved in Lean on polygonal links and the block's lean.ref points at the theorem.
