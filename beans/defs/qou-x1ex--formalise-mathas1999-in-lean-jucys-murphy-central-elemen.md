---
# qou-x1ex
$schema: bean/1.0.0
title: Formalise mathas1999 in Lean (prop:jucys-murphy-central-elements-qou, provedIn)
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

`prop:jucys-murphy-central-elements-qou` (`folio/quantum-observable-universe/mass-theory/jucys-murphy-central-elements-qou.ts`) is provedIn **mathas1999**: Ch. 3, Prop. 3.26, Thm. 3.20 and Cor. 3.29 (commutation and symmetric-polynomial centrality of Jucys–Murphy elements in H_n(q) and their q^{2c(□)} content spectrum on Specht modules; after murphy1992).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.jm_esymm_central_hecke`
- Block caveat: Commutation of the Jucys–Murphy elements and centrality of their elementary symmetric polynomials are derived from the Hecke relations of H_{n+1}(q) over any commutative ring with q·q⁻¹ = 1 (jm_elements_commute_hecke, jm_esymm_central_hecke; multiplicative J_{k+1} = σ_k J_k σ_k). The spectrum on each Wedderburn block (Murphy 1992) is still a field of HeckeJMSpectrum, not derived.

## Done when

Lean proves the statement mathas1999 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed: the spectrum of the elementary symmetric polynomials on each block.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): proved: `QOU.SchurWeyl.JucysMurphySpectrum.jm_esymm_central_and_spectrum` (lean/BraidKnotOctonion/JucysMurphySpectrum.lean), commit 8e0e527b79 on local branch lane2-markov-weights; e_l(J_1..J_n) is central and acts on the seminormal block mu as e_l({q^{2c}}), all n, over a commutative ring with GenericUnits q. Waits for the owner's card on the PR.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:jucys-murphy-central-elements-qou is `QOU.SchurWeyl.JucysMurphySpectrum.jm_esymm_central_and_spectrum`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
