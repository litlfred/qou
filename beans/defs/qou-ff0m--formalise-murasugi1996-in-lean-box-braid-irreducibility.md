---
# qou-ff0m
$schema: bean/1.0.0
title: Formalise murasugi1996 in Lean (prop:box-braid-irreducibility, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T11:34:53Z
parent: qou-pcit
---

`prop:box-braid-irreducibility` (`folio/quantum-observable-universe/nuclear-interactions/box-braid-irreducibility.ts`) is provedIn **murasugi1996**: Thm. 7.5.2 (torus-knot crossing number c(T_{p,q}) = min((p-1)q, p(q-1)), giving c(T_{3,5}) = 10; see also lickorish1997, Cor. 3.6); torus-knot braid index b(T_{p,q}) = min(p, q) = 3 from the Morton–Franks–Williams inequality in franks1987, Cor. 2.4 & morton1986.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.Archimedean.photon_neutrino_requires_T35`
- Block caveat: The Lean declaration `photon_neutrino_requires_T35` proves that $T_{3,5}$ is recorded with crossing number $10$, braid-word length $10$ and braid index $3$; that $\gamma\gamma \to \nu\nu^\sigma$ requires the $T_{3,5}$ topology and that no simpler mediator exists are not formalised.

Beans the block already names: qou-tm3c (todo); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement murasugi1996 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Checked, still open: the lower bounds are proved for `MortonSkeinTree`, a type of skein trees, not for link diagrams; that every diagram gives such a tree is not formalised.

## 2026-12-22 — closed as a duplicate (thread "Probe lattice stiffness and anisotropy")
Same block `prop:box-braid-irreducibility` and same source as qou-i2nx, which is completed. On main 25651c4f38 the block's lean.ref is ref: "qou:QOU.BraidsAndKnots.TorusKnotT35.torus_knot_t35_crossing_ten_and_braid_index_three" with validation "leanok". Nothing left for this twin.
