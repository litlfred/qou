---
# qou-md0e
$schema: bean/1.0.0
title: Formalise weibel1994 in Lean (cor:hecke-length-limit-page-vanishing, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-23T01:06:11Z
parent: qou-pcit
---

`cor:hecke-length-limit-page-vanishing` (`folio/quantum-observable-universe/mass-endomorphism/hecke-length-limit-page-vanishing.ts`) is provedIn **weibel1994**: §9.2 (separable algebras have HH^k = 0 for k >= 1) and §5.5 (bounded-filtration spectral-sequence convergence), with semisimplicity of H_n(R, q) from dipper-james1986, Thm. 4.3.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.

Beans the block already names: qou-6qbv (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement weibel1994 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed, worked together with qou-tjpl.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Proved on the same branch for q not a root of unity: `hecke_generic_limit_page`. Still open: q a root of unity with [k]_q nonzero for all k <= n, which needs the seminormal representation with only the units it uses at size n.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). `hecke_generic_limit_page` is on main and is the lean.ref. Stays open for q a root of unity.


## 2026-12-22, backlog lane 2 (evening)

Now proved in full on local branch lane2-wave3 (commit 78fb2e49a3): `hecke_centre_and_separability` (BraidKnotOctonion/HeckeSeparable.lean) gives separability of H_n(R,q) over any commutative ring in which q and [1]_q..[n]_q are units, q a root of unity or 1 included; `hecke_length_limit_page_vanishing` is the corollary. provedIn removed there. Waits for the owner's card and its pull request.


## 2026-12-23, backlog lane 2 (evening)

PR 17711 merged into main at 2026-12-23T00:58:58Z (bd6cbc6cb8). Done-when met: lean.ref of cor:hecke-length-limit-page-vanishing is `QOU.BraidKnot.hecke_length_limit_page_vanishing` (lean/BraidKnotOctonion/GBSpectralSequenceSplit.lean:68 on main), over any commutative ring in which q and [1]..[n] are units, so roots of unity with these units are included; provedIn removed.
