---
# qou-egf3
$schema: bean/1.0.0
title: 'Formalise lewin1981 in Lean (prop:jonquiere-cyclotomic-tate-rationality, provedIn)'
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

`prop:jonquiere-cyclotomic-tate-rationality` (`folio/quantum-observable-universe/mass-theory/jonquiere-cyclotomic-tate-rationality.ts`) is provedIn **lewin1981**: Jonquière's inversion relation for Li_n(z), evaluated at z = ζ_K.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.JonquiereCyclotomicTateRationality.jonquiere_tate_rationality`
- Block caveat: The Lean declaration `jonquiere_tate_rationality` states the inversion formula $\mathrm{Li}_n(\zeta_K) - (-1)^{n-1}\mathrm{Li}_n(\zeta_K^{-1}) = -\tfrac{(2\pi i)^n}{n!} B_n(1/K)$ over $\mathbb{C}$, with $\mathrm{Li}_n$ the series $\sum_{m \ge 1} z^m/m^n$; its proof is deferred (`sorry`, cited to Lewin), and the conclusions about the Beilinson regulator are not formalised. It replaces a reflexivity `def` that asserted nothing.

## Done when

Lean proves the statement lewin1981 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
