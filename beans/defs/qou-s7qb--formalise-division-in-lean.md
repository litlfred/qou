---
# qou-s7qb
$schema: bean/1.0.0
title: Formalise in Lean the cited result thm:division (provedIn leitnerpawloski2004)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-22T18:35:30Z
parent: qou-pcit
---

Block `thm:division` (folio/leitner2005-formal-groups/groebner-shirshov-bases/division-theorem.ts) is provedIn `leitnerpawloski2004` (§2, Thm. 2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-s7qb"]`.

The block's lean.ref today is `ugb:UGB.UnitalGroebner.MainTheorem.theorem2_free`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"), measured on main 9676a20141: open. `theorem2_free` covers the free algebra k<G> with a unital system whose S-polynomials reduce to zero. Missing: an arbitrary algebra A with an admissible system, as Theorem 3.1.2 states it.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): correction to the note above: the general theorem is already on main, `UGB.UnitalGroebner.NormalFormsRing.isCompl_of_isUnital_of_isGroebnerBasis` with `quotientBasis`. Only the lean.ref was too narrow; it is repointed on the same branch. Local branch lane2-cited-results, patch in /mnt/project-files/cited-results-2026-12-22/; waiting for the owner's card before a PR.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): the owner tapped "Open it" (DR-1163), issue #17098. The PR opens after #17092 merges.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of thm:division is `UGB.UnitalGroebner.NormalFormsRing.isCompl_of_isUnital_of_isGroebnerBasis`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
