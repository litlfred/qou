---
# qou-vunr
$schema: bean/1.0.0
title: 'Formalise kassel1995 in Lean (prop:bn-mtc-action, provedIn)'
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

`prop:bn-mtc-action` (`folio/quantum-observable-universe/fluid-dynamics/bn-mtc-action.ts`) is provedIn **kassel1995**: Ch. XIII, §XIII.2, Prop. XIII.2.2 (braid-group representation on V^{⊗n} in a braided monoidal category; factors through S_n iff c_{V,V}² = id).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.bnAction`
- Block caveat: The Lean declaration bnAction proves that a representation sending $\sigma$ to the braiding $c_{V,V}$ does not factor through a group in which the image of $\sigma$ squares to $1$, assuming $c_{V,V}^2 \neq \mathrm{id}$; the case $n > 2$ and the non-triviality of $c_{V,V}^2$ for a simple object of $\mathbf{C}_{\mathrm{any}}(N)$ are not formalised.

## Done when

Lean proves the statement kassel1995 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
