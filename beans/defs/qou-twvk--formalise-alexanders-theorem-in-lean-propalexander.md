---
# qou-twvk
$schema: bean/1.0.0
title: Formalise Alexander's theorem in Lean (prop:alexander-theorem, provedIn alexander1923)
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:31Z
updated_at: 2026-12-22T12:34:01Z
parent: qou-pcit
---

prop:alexander-theorem is case (c): provedIn alexander1923 (modern account birman1974 Ch. 2). Its lean.ref QOU.LinkCarrier.AlexanderTheorem is the statement as a `def … : Prop` (surjectivity of the closure map of a LinkModel); it is a wrapper and proves nothing. Needs a geometric link carrier (PL links up to isotopy) with a closure map from braids.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/braids-and-knots/alexander-theorem.

## Done when

A Lean proof that every PL link is isotopic to a closed braid, on a geometric link carrier; lean.ref of prop:alexander-theorem points at the theorem.


## 2026-12-22, backlog lane 2 (evening)

Scrapped as a duplicate of qou-1js9: the same block (prop:alexander-theorem), the same citation and the same missing Lean proof. Nothing is lost: qou-1js9 carries the work. That one is kept because the block's caveat names qou-1js9. qou-xkvn, scrapped earlier in favour of this bean, also continues there.
