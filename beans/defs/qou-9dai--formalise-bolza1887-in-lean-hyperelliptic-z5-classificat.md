---
# qou-9dai
$schema: bean/1.0.0
title: Formalise bolza1887 in Lean (thm:hyperelliptic-z5-classification, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-23T00:40:00Z
parent: qou-pcit
---

`thm:hyperelliptic-z5-classification` (`folio/quantum-observable-universe/brings-surface/hyperelliptic-z5-classification.ts`) is provedIn **bolza1887**: §6, pp. 66–69 (classification of genus-2 hyperelliptic Riemann surfaces admitting an order-5 automorphism commuting with the hyperelliptic involution: unique isomorphism class y^2 = x^5 - 1, minimal genus g = 2 since hyperellipticity requires g ≥ 2).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:BraidKnotOctonion.minimal_z5_classification`
- Block caveat: The Lean declaration minimal_z5_classification takes $g = 2$ as a hypothesis and proves that the branch count $2g + 2$ is then $6$; the minimality of genus $2$ and the isomorphism with $y^2 = x^5 - 1$ are not formalised.

## Done when

Lean proves the statement bolza1887 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening): the minimal genus and the uniqueness of y^2 = x^5 - 1, through branch sets of six points stable under an order-5 Moebius map.


## 2026-12-22, backlog lane 2 (evening)

Proved in Lean over any algebraically closed field with 2 and 5 nonzero: BraidKnotOctonion/HyperellipticZ5Uniqueness.lean, hyperelliptic_z5_classification (least genus 2; x^5 z - z^6 is a genus-2 curve with a faithful Z5-symmetry; every such curve is isomorphic to it). Axioms propext, Classical.choice, Quot.sound. Written proof rewritten to match. Out of reach and still cited to bolza1887, recorded in the block note: that an abstract hyperelliptic Riemann surface has an equation y^2 = F(x,z) and its automorphisms commuting with the involution the form (M, e). On branch lane2-markov-weights, stays in progress until merged.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of thm:hyperelliptic-z5-classification is `BraidKnotOctonion.HyperellipticZ5.hyperelliptic_z5_classification`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.



## 2026-12-23: abstract function field to equation, in Lean (not yet in the repo)
Files H1–H8 in the project folder weil-riemann-roch/ (thread 'Prove the curve zeta function's rationality'). bolza_equation: k algebraically closed, 2 ≠ 0 ≠ 5, F of degree 2 over k(x), genus 2, σ⁵ = 1 ≠ σ preserving k(x) ⇒ F = k(x', y'), y'² = x'⁵ − 1. Uses HyperellipticZ5Uniqueness.hyperelliptic_z5_classification unchanged. Still cited: genus 2 ⇒ double cover of the line, and every automorphism preserves k(x). Porting into qou waits on the owner's card.



## 2026-12-23: no cited step left (Lean, project folder, not yet in the repo)
weil-riemann-roch/V1–V5: bolza_of_genus_two — k algebraically closed, 2 ≠ 0 ≠ 5, F any function field of genus 2, σ ∈ Aut_k(F) with σ⁵ = 1 ≠ σ ⇒ F = k(x', y'), y'² = x'⁵ − 1. The double cover is the canonical pencil and σ preserves it by Riemann–Roch. Port waits on the owner's card.
