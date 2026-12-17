---
# qou-lpa6
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:chirality-writhe-ribbon-derivation (provedIn mathas1999)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-14T17:41:19Z
parent: qou-pcit
---

Block `prop:chirality-writhe-ribbon-derivation` (folio/quantum-observable-universe/mass-endomorphism/chirality-writhe-ribbon-derivation.ts) is provedIn `mathas1999` (Ch. 3, Cor. 3.29 (central full twist Δ_n² = J_2⋯J_n acts on V_λ by q^{2κ_λ}, giving ribbon-twist eigenvalue q^{2κ_λ/n}); ribbon-category framing twist under writhe w in kassel1995, Ch. XIV). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-lpa6"]`.

The block's lean.ref today is `qou:QOU.BraidKnot.ChiralityWritheRibbon.chirality_writhe_ribbon`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.


2026-12-14 (batch 4 of qou-6q2c): the h-expansion is now proved ring-first in QOU/BraidsAndKnots/RibbonTwistRemainder.lean (explicit second-order remainder). What stays cited, and is this bean's remaining scope: the full-twist eigenvalue Δ_n² ↦ q^{2κ_λ} on V_λ (Mathas Ch. 3, Cor. 3.29). Formalise that, ring-first, no sorry.


2026-12-14: claimed by thread 'Add more sibling to proof drain' on branch claude/formalize-cited-1214 (owner: "Do the formalizations").


2026-12-14: full twist acts by q^{2κ_λ} proved for every shape (QOU/BraidsAndKnots/SeminormalFullTwist.lean). The block's remaining cited input (seminormal modules are the irreducibles) is tracked by qou-jyax.
