---
# qou-vzfb
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result thm:hyperelliptic-z5-classification (provedIn bolza1887)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-12T01:15:00Z
---

Block `thm:hyperelliptic-z5-classification` (folio/quantum-observable-universe/brings-surface/hyperelliptic-z5-classification.ts) is provedIn `bolza1887` (§6, pp. 66–69 (classification of genus-2 hyperelliptic Riemann surfaces admitting an order-5 automorphism commuting with the hyperelliptic involution: unique isomorphism class y^2 = x^5 - 1, minimal genus g = 2 since hyperellipticity requires g ≥ 2)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-vzfb"]`.

The block's lean.ref today is `qou:QOU.X5Classification.minimal_z5_classification_core`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.
