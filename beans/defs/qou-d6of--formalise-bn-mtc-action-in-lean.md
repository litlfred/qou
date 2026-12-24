---
# qou-d6of
$schema: bean/1.0.0
title: Formalise in Lean the cited result prop:bn-mtc-action (provedIn kassel1995)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T18:35:30Z
parent: qou-pcit
---

Block `prop:bn-mtc-action` (folio/quantum-observable-universe/fluid-dynamics/bn-mtc-action.ts) is provedIn `kassel1995` (Ch. XIII, §XIII.2, Prop. XIII.2.2 (braid-group representation on V^{⊗n} in a braided monoidal category; factors through S_n iff c_{V,V}² = id)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-d6of"]`.

The block's lean.ref today is `qou:QOU.bnAction`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed: general-n braid action on tensor powers in any braided category.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): proved for every n: `HeckeTemperleyLieb/BraidedTensorPowerAction.lean`, `braidAut_factors_iff` (standard axioms only). Not formalised: a simple object of C_any(N) has the unit as a retract of V x V*. Local branch lane2-cited-results, patch in /mnt/project-files/cited-results-2026-12-22/; waiting for the owner's card before a PR.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): the owner tapped "Open it" (DR-1163), issue #17098. The PR opens after #17092 merges.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:bn-mtc-action is `QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.braidAut_factors_iff`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
