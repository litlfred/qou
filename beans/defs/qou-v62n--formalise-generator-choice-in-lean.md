---
# qou-v62n
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result lem:generator-choice (provedIn madlenerreinert1993)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T12:45:00Z
---

Block `lem:generator-choice` (folio/unital-groebner-bases/unital-groebner-bases-chapter/generator-choice-lemma.ts) is provedIn `madlenerreinert1993` (§3 (reduction by unital Gröbner generators)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-v62n"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## Claimed 2026-12-22 (Bragg/FCC thread, A2 drain)

Lean proof drafted on branch claude/ugb-generator-choice-1797936982: `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (applies the Gröbner property to u·h·v itself; no S-polynomial minimisation needed), with a non-vacuity witness over ℤ. Awaiting the owner card before a PR.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed; proved on local branch lane2-markov-weights at 16f2c7352e, waiting for the owner card. `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (folio/unital-groebner-bases/lean/UGB/UnitalGroebner/GeneratorChoice.lean), any commutative ring R, any algebra with a well-ordered R-basis: a divisor h in I in one division step can be replaced by a generator. Axioms propext, Classical.choice, Quot.sound. lean.ref added, provedIn removed. Close when merged.

2026-12-22 (moved here from the front-matter field updated_at, which it had broken; text as written): `UGB.UnitalGroebner.GeneratorChoice.generator_choice` (folio/unital-groebner-bases/lean/UGB/UnitalGroebner/GeneratorChoice.lean), any commutative ring R, any algebra with a well-ordered R-basis: a divisor h in I in one division step can be replaced by a generator. Axioms propext, Classical.choice, Quot.sound. lean.ref added, provedIn removed.

## Completed 2026-12-22: PR #17213 merged; lem:generator-choice lean.ref = UGB.UnitalGroebner.GeneratorChoice.generator_choice.
