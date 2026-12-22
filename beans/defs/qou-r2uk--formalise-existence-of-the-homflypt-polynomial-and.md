---
# qou-r2uk
$schema: bean/1.0.0
title: Formalise existence of the HOMFLYPT polynomial and freeness of Sk(S³) on the unknot in Lean (prop:skein-generation, provedIn lickorish1997)
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:44Z
updated_at: 2026-12-22T12:34:04Z
parent: qou-pcit
---

prop:skein-generation is case (c): provedIn lickorish1997 Ch. 15 Thm 15.2 (existence and uniqueness of HOMFLYPT). Its lean.ref QOU.LiftingDescent.skein_generation proves abstract subalgebra generation from the complexity data of the context class SkeinGenerationContext; it is a wrapper and does not prove freeness. Related: qou-skgn (self-assuming projection).

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/skein-generation.

## Done when

Lean proves that Sk(S³) over Q(a,q) is free of rank one on the unknot (spanning by crossing changes plus the HOMFLYPT functional), on a link-diagram model; lean.ref points at it.


## 2026-12-22, backlog lane 2 (evening)

qou-ynv6 was a duplicate and is scrapped; the work continues here. Its acceptance test, kept here: the statement in the form the block uses, no empirical values, no new axioms, lean.ref pointing at it, and the block's caveat updated.

- 2026-12-22 claimed by thread "Build knot-theory Lean layer" (round 5, knot-layer cited).
