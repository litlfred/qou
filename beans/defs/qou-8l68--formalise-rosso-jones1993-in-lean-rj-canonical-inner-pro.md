---
# qou-8l68
$schema: bean/1.0.0
title: Formalise rosso-jones1993 in Lean (prop:rj-canonical-inner-product, provedIn)
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T12:34:03Z
parent: qou-pcit
---

`prop:rj-canonical-inner-product` (`folio/quantum-observable-universe/predicted-spectra/rj-canonical-inner-product.ts`) is provedIn **rosso-jones1993**: Thm. 1 & §3 (torus-knot Adams-operation hook formula for general coprime (r, s)); Markov trace character weights w_λ = d_λ(q)/[2]_q^r, two-row radical, and Schur orthogonality on R(H_r(q)) in wenzl1988, §2–§3, Thm. 3.4 & jones1987, §5–§6.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Archimedean.rj_canonical_inner_product`
- Block caveat: The Lean declaration rj_canonical_inner_product proves that the Markov parameter is $q^2/[2]_q$, the hook-product identity $\prod_{i<r}[2+i] = [r+1]\prod_{i<r}[r-i]$, and part (iii) at $r = 2$; the descent of $\mathrm{tr}_M$ to the form $d_\lambda(q)\,\delta_{\lambda\mu}$ on $R(H_r(q))$ for general $r$ is not formalised.

Beans the block already names: qou-q425 (todo), qou-x60n (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement rosso-jones1993 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Scrapped as a duplicate of qou-rxun: the same block (prop:rj-canonical-inner-product), the same citation and the same missing Lean proof. Nothing is lost: qou-rxun carries the work. That one states precisely what is missing.
