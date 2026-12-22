---
# qou-mgib
$schema: bean/1.0.0
title: 'Formalise hoefsmit1974 in Lean (prop:hoefsmit-seminormal-form, provedIn)'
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

`prop:hoefsmit-seminormal-form` (`folio/quantum-observable-universe/braids-and-knots/hoefsmit-seminormal-form.ts`) is provedIn **hoefsmit1974**: Ch. 2, Thm. 2.2.14 (seminormal matrix representation of Iwahori–Hecke algebras of type A on standard Young tableaux; see also wenzl1988, §2).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidsAndKnots.hoefsmit_seminormal_form`
- Block caveat: The Lean declaration hoefsmit_seminormal_form proves the case description of the matrix entries for the matrices supplied by the context class HoefsmitSeminormalContext; that the Hoefsmit formulas for $a_\rho$ and $b$ define a representation of $H_n(R,q)$ on standard tableaux is not formalised.

## Done when

Lean proves the statement hoefsmit1974 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): duplicate of qou-jyax (in progress), the block's tracking bean: the representation is proved (`hoefsmit_seminormal_form_rep`), irreducibility and completeness stay with qou-jyax.
