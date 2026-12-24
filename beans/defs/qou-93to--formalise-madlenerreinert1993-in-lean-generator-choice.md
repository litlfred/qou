---
# qou-93to
$schema: bean/1.0.0
title: Formalise madlenerreinert1993 in Lean (lem:generator-choice, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T13:26:32Z
parent: qou-pcit
---

`lem:generator-choice` (`folio/unital-groebner-bases/unital-groebner-bases-chapter/generator-choice-lemma.ts`) is provedIn **madlenerreinert1993**: §3 (reduction by unital Gröbner generators).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: **Formal status: no formal proof.** No Lean statement formalizes Lemma 6, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.generator_choice` and `UGB.UnitalGroebner.lemma_generator_choice`, removed on 2026-11-28 because no block linked them, stated that a reduction step by a rewriting system uses one of its rules; that is not the lemma's claim that the divisor $h_i \in I$ may be taken to be a generator $g_{\gamma_i}$.

## Done when

Lean proves the statement madlenerreinert1993 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## Claimed 2026-12-22 (Bragg/FCC thread, A2 drain)

Lean proof drafted on branch claude/ugb-generator-choice-1797936982: `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (applies the Gröbner property to u·h·v itself; no S-polynomial minimisation needed), with a non-vacuity witness over ℤ. Awaiting the owner card before a PR.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed; same block as qou-v62n; proved on local branch lane2-markov-weights at 16f2c7352e, waiting for the owner card. `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (folio/unital-groebner-bases/lean/UGB/UnitalGroebner/GeneratorChoice.lean), any commutative ring R, any algebra with a well-ordered R-basis: a divisor h in I in one division step can be replaced by a generator. Axioms propext, Classical.choice, Quot.sound. lean.ref added, provedIn removed. Close with qou-v62n when merged.

2026-12-22 (moved here from the front-matter field updated_at, which it had broken; text as written): `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (folio/unital-groebner-bases/lean/UGB/UnitalGroebner/GeneratorChoice.lean), any commutative ring R, any algebra with a well-ordered R-basis: a divisor h in I in one division step can be replaced by a generator. Axioms propext, Classical.choice, Quot.sound. lean.ref added, provedIn removed.

## Completed 2026-12-22: PR #17213 merged; lem:generator-choice lean.ref = UGB.UnitalGroebner.GeneratorChoice.generator_choice.


## 2026-12-22, backlog lane 2 (evening)

Closed: met on main, same block as v62n. PR 17213 (merge f19ef1a893): lem:generator-choice on main has lean.ref ugb:UGB.UnitalGroebner.GeneratorChoice.generator_choice, validation leanok.
