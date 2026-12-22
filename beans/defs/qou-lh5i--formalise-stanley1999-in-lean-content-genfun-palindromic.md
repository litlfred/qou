---
# qou-lh5i
$schema: bean/1.0.0
title: 'Formalise stanley1999 in Lean (prop:content-genfun-palindromic, provedIn)'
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

`prop:content-genfun-palindromic` (`folio/quantum-observable-universe/mass-endomorphism/content-genfun-palindromic.ts`) is provedIn **stanley1999**: Ch. 7, §7.13, Cor. 7.13.9 (RSK involution count Σ_{λ⊢n} f^λ = I(n)) and §7.2 (conjugate-partition bijection SYT(λ) ↔ SYT(λ') giving f^{λ'} = f^λ and content(λ') = −content(λ)).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Mass.ContentGenfun.C4_palindromic`
- Block caveat: The Lean declaration C4_palindromic proves $C_4(q) = C_4(q^{-1})$ for the $n = 4$ case only; palindromicity for all $n \ge 1$ and the second-order deviation $C_n(q) - C_n(1) = O((q-1)^2)$ are not formalised.

Beans the block already names: qou-d4kh (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement stanley1999 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:QOU.Mass.ContentGenfun.content_genfun_palindromic`, status 2026-12-14: "Proved for every n ... with no citation left".
