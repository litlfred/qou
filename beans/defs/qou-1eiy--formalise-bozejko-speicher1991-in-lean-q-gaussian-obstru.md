---
# qou-1eiy
$schema: bean/1.0.0
title: 'Formalise bozejko-speicher1991 in Lean (prop:q-gaussian-obstruction-at-q0, provedIn)'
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

`prop:q-gaussian-obstruction-at-q0` (`folio/quantum-observable-universe/quantum-observable-universes/q-gaussian-obstruction-at-q0.ts`) is provedIn **bozejko-speicher1991**: Thm. 1–2 (Fock-space positivity of the q-commutation relations holds iff −1 ≤ q ≤ 1; Touchard crossing moments and q-Hermite three-term Jacobi coefficients [k]_q; Hamburger Hankel criterion in simon1998).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.MassTheory.qGaussianObstructionAtQ0`
- Block caveat: The Lean declaration qGaussianObstructionAtQ0 proves that for $q > 1$ a sequence bounded below by $q^{m(m-1)/2}$ is unbounded; the lower bound on the crossing moments, the positivity of the Hankel determinants and the non-existence of the $q$-Fock construction are not formalised.

## Done when

Lean proves the statement bozejko-speicher1991 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
