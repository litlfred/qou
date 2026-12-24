---
# qou-6cbt
$schema: bean/1.0.0
title: 'Formalise ideal-tetrahedron volume additivity and the Bloch–Wigner volume formula in Lean (prop:thurston-volume-additivity, provedIn thurston1978)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:45Z
updated_at: 2026-12-24T08:00:08Z
parent: qou-pcit
---

prop:thurston-volume-additivity is case (c): provedIn thurston1978 Ch. 4 and Ch. 7 (Milnor's appendix), triangulation independence francaviglia2003 §2. Its lean.ref QOU.ParticleInteractions.thurstonVolumeAdditivity encodes only the finite-sum skeleton; it is a wrapper. Steps 3–4 of the proof (D = 0 on real shapes, maximum at e^{iπ/3}) are elementary analysis and could be formalised first.

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/thurston-volume-additivity.

## Done when

Lean proves the elementary steps (Lobachevsky-function boundary vanishing, maximum at the regular shape) and states the cited volume formula; lean.ref points at the proved part with the geometric input as a named hypothesis.

## 2026-12-21, backlog lane 2 (evening)

Branch `claude/project-thread-7qhxct` (commit dc1222fe44), pull request waiting for the owner's card. `QOU.Archimedean.ThurstonVolumeAdditivity.thurston_volume_additivity`: volume = sum of D over an ideal tiling, equal sums for two tilings, Kummer formula, vanishing on real shapes, strict regular maximum, figure-eight tiling. Standard axioms only. Still cited: existence of a geometric triangulation, Francaviglia signed sums, torus knots, Cao-Meyerhoff.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: the owner tapped "Open it, bin the old file" (DR-1161). PR #17002 (issue #17001), head 2ef658befa, is with the merge steward.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: PR #17002 is merged into main at 2ac0bf9141. Done: `QOU.Archimedean.ThurstonVolumeAdditivity.thurston_volume_additivity` proves the elementary steps and is the block's lean.ref.

2026-12-24: the signed-triangulation part of prop:thurston-volume-additivity is proved in Lean in PR 18728 (issue 18726), head 99dc419dd6, with the merge steward. For a hyperbolic 3-manifold with cusps, a cycle modulo the group of ideal tetrahedra with vertices at the cusps has signed volume equal to its degree times Vol(M) (`CuspSystem.exists_volume_eq_degree_mul`, `CuspSystem.sum_iVol_eq_volume`). Still cited to francaviglia2003: the volume of an arbitrary representation, and that a topological ideal triangulation has signed count 1. The paper's citation is unchanged; editing it needs the owner's card.

2026-12-24 (later): PR 18728 is now at head 85e77d7947 and also proves the volume of an arbitrary representation (`sum_iVol_eq_of_homologous`). What stays cited is only topological: the cycles of two ideal triangulations of M are homologous, and have signed count 1 for the hyperbolic structure.

2026-12-24: PR 18728 (volume = degree times volume for cusped manifolds, independence of the ideal triangulation from homologous cycles) MERGED.
