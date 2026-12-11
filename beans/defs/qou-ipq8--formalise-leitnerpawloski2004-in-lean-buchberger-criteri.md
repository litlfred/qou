---
# qou-ipq8
$schema: bean/1.0.0
title: 'Formalise leitnerpawloski2004 in Lean (thm:buchberger-criterion, provedIn)'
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

`thm:buchberger-criterion` (`folio/leitner2005-formal-groups/groebner-shirshov-bases/buchberger.ts`) is provedIn **leitnerpawloski2004**: §2, Thm. 8.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `leitner2005:Leitner2005.DistPresentation.compositionDiamond_of_unit_lc`

## Done when

Lean proves the statement leitnerpawloski2004 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
