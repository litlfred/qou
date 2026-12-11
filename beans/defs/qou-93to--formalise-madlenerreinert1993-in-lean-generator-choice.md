---
# qou-93to
$schema: bean/1.0.0
title: 'Formalise madlenerreinert1993 in Lean (lem:generator-choice, provedIn)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-11T14:40:00Z
parent: qou-pcit
---

`lem:generator-choice` (`folio/unital-groebner-bases/unital-groebner-bases-chapter/generator-choice-lemma.ts`) is provedIn **madlenerreinert1993**: §3 (reduction by unital Gröbner generators).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: **Formal status: no formal proof.** No Lean statement formalizes Lemma 6, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.generator_choice` and `UGB.UnitalGroebner.lemma_generator_choice`, removed on 2026-11-28 because no block linked them, stated that a reduction step by a rewriting system uses one of its rules; that is not the lemma's claim that the divisor $h_i \in I$ may be taken to be a generator $g_{\gamma_i}$.

## Done when

Lean proves the statement madlenerreinert1993 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
