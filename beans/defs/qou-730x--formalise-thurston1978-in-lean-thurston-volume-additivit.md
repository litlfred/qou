---
# qou-730x
$schema: bean/1.0.0
title: 'Formalise thurston1978 in Lean (prop:thurston-volume-additivity, provedIn)'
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

`prop:thurston-volume-additivity` (`folio/quantum-observable-universe/mass-theory/thurston-volume-additivity.ts`) is provedIn **thurston1978**: Ch. 4 and Ch. 7 (Milnor's appendix: ideal-tetrahedron hyperbolic volume via the Lobachevsky/Bloch–Wigner function, unique maximum at regular shape e^{iπ/3}, and Vol(S³ \ 4_1) = 2 v_3); triangulation-independence via Gromov simplicial volume in francaviglia2003, §2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.ParticleInteractions.thurstonVolumeAdditivity`

## Done when

Lean proves the statement thurston1978 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.
