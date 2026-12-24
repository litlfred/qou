---
# qou-6k88
$schema: bean/1.0.0
title: 'Formalise fulton-harris1991 in Lean (prop:sym2-adjoint-traceless-spin-two, provedIn)'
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

`prop:sym2-adjoint-traceless-spin-two` (`folio/quantum-observable-universe/quantum-observable-universes/sym2-adjoint-traceless-spin-two.ts`) is provedIn **fulton-harris1991**: Lecture 11, §11.2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Eightfold.Sym2AdjointSpinTwo.adjoint_sym2_traceless_is_spin_two`
- Block caveat: The Lean declaration adjoint_sym2_traceless_is_spin_two proves the label computation: the spins in $\mathrm{Sym}^2$ of spin $1$ are $0$ and $2$, with $6 = 1 + 5$; the isomorphism $\mathrm{Sym}^2(V_1) \cong V_0 \oplus V_2$ of representations is not formalised.

Beans the block already names: qou-d4kh (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement fulton-harris1991 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:Sl2Mod.sym2_adjoint_iso`; caveat reads "Resolved 2026-12-15: lean.ref now points at Sl2Mod.sym2_adjoint_iso, which proves the isomorphism".
