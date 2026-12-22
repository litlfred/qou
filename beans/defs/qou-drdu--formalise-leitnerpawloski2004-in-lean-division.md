---
# qou-drdu
$schema: bean/1.0.0
title: Formalise leitnerpawloski2004 in Lean (thm:division, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T18:35:29Z
parent: qou-pcit
---

`thm:division` (`folio/leitner2005-formal-groups/groebner-shirshov-bases/division-theorem.ts`) is provedIn **leitnerpawloski2004**: §2, Thm. 2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `ugb:UGB.UnitalGroebner.MainTheorem.theorem2_free`

## Done when

Lean proves the statement leitnerpawloski2004 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): same block as qou-s7qb. The general theorem is on main; the lean.ref is repointed on local branch lane2-cited-results (issue #17098). Close when that PR merges.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of thm:division is `UGB.UnitalGroebner.NormalFormsRing.isCompl_of_isUnital_of_isGroebnerBasis`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
