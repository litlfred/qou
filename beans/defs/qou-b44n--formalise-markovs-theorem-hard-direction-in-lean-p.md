---
# qou-b44n
$schema: bean/1.0.0
title: Formalise Markov's theorem (hard direction) in Lean (prop:markov-theorem, provedIn birman1974)
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:38Z
updated_at: 2026-12-22T12:34:02Z
parent: qou-pcit
---

prop:markov-theorem is case (c): provedIn birman1974 Ch. 2 (statement markov1936). Its lean.ref QOU.LinkCarrier.MarkovTheorem is the statement as a `def … : Prop`; the easy direction (Markov moves preserve the closure, Markov-trace invariants descend) is proved in LinkCarrier.lean, the hard direction is not. Needs a geometric link carrier.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/braids-and-knots/markov-theorem.

## Done when

A Lean proof that braids with isotopic closures are Markov equivalent, on a geometric link carrier; lean.ref points at it.


## 2026-12-22, backlog lane 2 (evening)

Scrapped as a duplicate of qou-37dd: the same block (prop:markov-theorem), the same citation and the same missing Lean proof. Nothing is lost: qou-37dd carries the work. That one is kept because the block's caveat names qou-37dd. qou-9aj2, scrapped earlier in favour of this bean, also continues there.
