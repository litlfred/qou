---
# qou-qcs9
$schema: bean/1.0.0
title: 'Formalise wenzl1988 in Lean (prop:universal-braid-branching, provedIn)'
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

`prop:universal-braid-branching` (`folio/quantum-observable-universe/mass-endomorphism/universal-braid-branching.ts`) is provedIn **wenzl1988**: §2, Cor. 2.3 (iterated single-step Young-lattice branching V_λ↓_{H_m(q)} = ⊕_{μ⊢m} f^{λ/μ} V_μ for semisimple Iwahori–Hecke algebras, after hoefsmit1974, §2.3).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.universal_braid_branching`
- Block caveat: The Lean declaration universal_braid_branching derives the closed form from two hypotheses, the one-cell-removal recursion for $\chi$ and the three base characters at $k = 3$; that the Frobenius characters of $H_k(R,q)$ satisfy that recursion, and the base-character table, are not formalised.

## Done when

Lean proves the statement wenzl1988 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): duplicate of qou-urho (same block, same source). The formula is proved on local branch lane2-braid-characters; qou-urho carries the state.
