---
# qou-oudp
$schema: bean/1.0.0
title: 'Formalise cardona2021 in Lean (prop:reeb-turing-completeness-classical, provedIn)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T15:26:23Z
parent: qou-pcit
---

`prop:reeb-turing-completeness-classical` (`folio/quantum-observable-universe/information-theory/reeb-turing-completeness-classical.ts`) is provedIn **cardona2021**: main theorem (Turing-complete Reeb flow on a closed contact 3-manifold with undecidable trajectory reachability); Riemannian 3-sphere steady-Euler realization in cardona2023.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Information.ReebTuringClassical`

Beans the block already names: qou-d4kh (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement cardona2021 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22, claimed (round 5, lane N7)

Claimed by thread "Prove cited information and knot results in Lean" (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).
