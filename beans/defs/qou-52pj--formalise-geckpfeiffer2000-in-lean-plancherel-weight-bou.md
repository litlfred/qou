---
# qou-52pj
$schema: bean/1.0.0
title: 'Formalise geckpfeiffer2000 in Lean (prop:plancherel-weight-boundedness, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-pcit
---

`prop:plancherel-weight-boundedness` (`folio/quantum-observable-universe/mass-theory/plancherel-weight-boundedness.ts`) is provedIn **geckpfeiffer2000**: Tits deformation theorem: split semisimple H_n has irreducibles V_λ with Σ_λ (dim V_λ)² = dim H_n = n!.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.plancherel_weight_boundedness`
- Block caveat: The Lean declaration `plancherel_weight_boundedness` returns non-negativity, the bound $\leq 1$ and the normalisation as fields of an assumed `PlancherelDistribution`; that $w_\lambda(1) = (\dim V_\lambda)^2/n!$ satisfies them, i.e. $\sum_{\lambda \vdash n} (\dim V_\lambda)^2 = n!$, is not formalised by it.

## Done when

Lean proves the statement geckpfeiffer2000 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:QOU.SchurWeyl.plancherel_weight_boundedness_hecke`, block note 2026-12-15: "d^2 <= n! and sum d^2 = n!"; "This supersedes the 2026-11-29 caveat".
