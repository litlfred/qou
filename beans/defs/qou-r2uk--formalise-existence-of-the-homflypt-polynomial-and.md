---
# qou-r2uk
$schema: bean/1.0.0
title: 'Formalise existence of the HOMFLYPT polynomial and freeness of Sk(S³) on the unknot in Lean (prop:skein-generation, provedIn lickorish1997)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:44Z
updated_at: 2026-12-14T23:39:12Z
parent: qou-pcit
---

prop:skein-generation is case (c): provedIn lickorish1997 Ch. 15 Thm 15.2 (existence and uniqueness of HOMFLYPT). Its lean.ref QOU.LiftingDescent.skein_generation proves abstract subalgebra generation from the complexity data of the context class SkeinGenerationContext; it is a wrapper and does not prove freeness. Related: qou-skgn (self-assuming projection).

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/skein-generation.

## Done when

Lean proves that Sk(S³) over Q(a,q) is free of rank one on the unknot (spanning by crossing changes plus the HOMFLYPT functional), on a link-diagram model; lean.ref points at it.
