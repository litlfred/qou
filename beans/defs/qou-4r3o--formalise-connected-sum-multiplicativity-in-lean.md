---
# qou-4r3o
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:connected-sum-multiplicativity (provedIn lickorish1997)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-23T16:54:23Z
---

Block `prop:connected-sum-multiplicativity` (folio/quantum-observable-universe/braids-and-knots/connected-sum-multiplicativity.ts) is provedIn `lickorish1997` (Ch. 15, Prop. 15.3 (and Ch. 3 for the Jones specialisation)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-4r3o"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-17 — Closed in PR #15323
Ring-first Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`) merged onto `main` in PR `#15323`.

2026-12-23: prop:connected-sum-multiplicativity is proved in Lean with no citation: `QOU.MathlibExt.PL.GeomBraid.connected_sum_multiplicativity`, branch `claude/connected-sum-product-2026-12-23` (9bea48e6ed), any commutative ring with q and q - q^-1 invertible. Axioms propext, Classical.choice, Quot.sound. PR waits for the owner's card.

## 2026-12-23 merged
PR 18220 is on main (with 18175 and 18269). Issue 18219.
