---
# qou-730x
$schema: bean/1.0.0
title: 'Formalise thurston1978 in Lean (prop:thurston-volume-additivity, provedIn)'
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

`prop:thurston-volume-additivity` (`folio/quantum-observable-universe/mass-theory/thurston-volume-additivity.ts`) is provedIn **thurston1978**: Ch. 4 and Ch. 7 (Milnor's appendix: ideal-tetrahedron hyperbolic volume via the Lobachevsky/Bloch–Wigner function, unique maximum at regular shape e^{iπ/3}, and Vol(S³ \ 4_1) = 2 v_3); triangulation-independence via Gromov simplicial volume in francaviglia2003, §2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.ParticleInteractions.thurstonVolumeAdditivity`

## Done when

Lean proves the statement thurston1978 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

Branch `claude/project-thread-7qhxct` (commit dc1222fe44), pull request waiting for the owner's card. `QOU.Archimedean.ThurstonVolumeAdditivity.thurston_volume_additivity`: volume = sum of D over an ideal tiling, equal sums for two tilings, Kummer formula, vanishing on real shapes, strict regular maximum, figure-eight tiling. Standard axioms only. Still cited: existence of a geometric triangulation, Francaviglia signed sums, torus knots, Cao-Meyerhoff.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: the owner tapped "Open it, bin the old file" (DR-1161). PR #17002 (issue #17001), head 2ef658befa, is with the merge steward.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: PR #17002 is merged into main at 2ac0bf9141. Done as the "out of reach, say which part" case: the existence of a geometric triangulation, Francaviglia's signed sums, torus knots and Cao-Meyerhoff stay cited, and the block caveat says so.
