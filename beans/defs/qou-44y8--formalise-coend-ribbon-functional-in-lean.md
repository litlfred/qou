---
# qou-44y8
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:coend-ribbon-functional (provedIn majid1995)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-17T01:32:18Z
---

Block `prop:coend-ribbon-functional` (folio/quantum-observable-universe/quantum-universes/coend-ribbon-functional.ts) is provedIn `majid1995` (Ch. 9 (Representation theory, pp. 436-526: reconstruction of a dual-quasitriangular Hopf algebra from a braided fibre functor); Ch. 10 (braided groups, the coend in the category itself). Section numbers unverified.). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-44y8"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-17 — Closed in PR #15323
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15323`.
