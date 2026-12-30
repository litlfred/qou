---
# qou-volg
$schema: bean/1.0.0
title: 'Prove additivity of hyperbolic volume and Vol(S3 - Hopf) = 0 without hypotheses'
status: in-progress
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-26T14:30:00Z
parent: qou-pcit
targets:
    - 'lem:nucleon-borromean-topology'
---
qou-730x and qou-xx66 was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
`CoverMultiplicativeVolume` (Gromov-Thurston) is a hypothesis; existence of a geometric triangulation, Francaviglia's signed sums, torus knots and Cao-Meyerhoff are cited. Shared piece: Gromov norm / l1 homology.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Assigned: Update the shape-of-a-drum work for the vacuum ring.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## 2026-12-26 — claimed, scoped (thread "Prove TL normal forms are a basis", session_0151ZZJzzBmrxzJFkLCriZmQ)
- Hopf half is already closed: lem:nucleon-borromean-topology now points at `QOU.LinkCarrier.hopf_binding` (2026-12-24), which has no cover hypothesis. `CoverMultiplicativeVolume` survives only in `HopfVolumeZero.lean`, no longer the block's lean.ref.
- `thurston_volume_additivity` is already sorry-free with no hypotheses, but only for geometric tilings (`IdealTiling.shape_im_pos`). The italic statement also claims signed sums (negatively oriented tetrahedra count negatively). Narrative extras still cited: Neumann-Zagier/Francaviglia independence, Cao-Meyerhoff minimum.
- Existence of a geometric ideal triangulation is an open problem (the .md says so); it is a premise of the statement, not a cited step.
- Plan options put to owner on a card: (A) signed ideal tiling in Lean (signed indicator sum = fundamental domain a.e.), with Francaviglia's degree-one theorem and Cao-Meyerhoff moved to citation remarks; (B) full Francaviglia (degree theory, not in Mathlib); (C) narrow the statement only.
