---
# qou-kl31
$schema: bean/1.0.0
title: 'Kim-Lee 2018, Proposition 3.1: the Groebner-Shirshov basis of the Temperley-Lieb algebra'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T22:35:20Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"). Claim id `fd58d8e182edda805fed0946606c5ab82f81#proposition:3.1`, cited in `HeckeTemperleyLieb/TemperleyLiebNormalForm.lean`.

Main has the basis of Jones normal forms over every commutative ring (`TLRectBridge.linearIndependent_elt`) and their number.

## Done when
- [x] The four families of relations define TL, the words without a leading word of them are a basis and are the products of descending runs of the source, and their number is the Catalan number; over every commutative ring, with the claim id, no sorry.

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `fd58d8e182edda805fed0946606c5ab82f81#proposition:3.1`: `kim_lee_proposition_3_1`, `HeckeTemperleyLieb/TemperleyLiebGrobnerBasis.lean`
