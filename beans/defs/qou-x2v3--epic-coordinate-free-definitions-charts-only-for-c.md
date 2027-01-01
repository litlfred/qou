---
# qou-x2v3
$schema: bean/1.0.0
title: 'Epic: coordinate-free definitions, charts only for computation'
status: todo
type: epic
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:57Z
updated_at: 2026-12-28T20:57:57Z
parent: qou-5vkl
---

Owner directive (litlfred, 2026-12-28, verbatim):
> "...have a audit against and strangulation pattern for trying the right things without coordinates as definitions and or proofs as much as possible. And reserve using coordinates/charts when when we're doing actual computation post transcriptions. Analyze does this make sense? If so, instituted as an epic under the stabilization milestone"

Analysis and verdict: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.

**Rule.** Define by a universal property, a relation or a natural operation; prove without coordinates where possible; state each chart as a theorem ("in this basis the object is computed by this matrix"); compute in charts after transcription; name every remaining choice as a choice. Pattern: PR #21378 (photon).

**Where order does not matter:** eliminating interior vertices, normal form of a Hecke element, conductances after several folds.
**Where it does:** folding in place of eliminating, crossing weights q and q^-1, the arrangement of nucleons, the path of lightning.

**Neighbours, not duplicated here:** `qou-pt00` and `qou-dq3c` (the Lean side and hypotheses, under the strangulation milestones), `qou-tcvs` (electrical networks package), `qou-kvok` (stable atoms), `qou-48is` (nucleon arrangement), `qou-nqnx` (confinement level).

Paper and Lean changes go to the owner on a card first. Lean changes wait for the Lean 4.35 port (PR #20482).


UPDATE 2026-12-29 — lepton number is now a state function: the sum of lepton charges over the particles present (owner choice "Sum over the particles"). def:lepton-number-categorical rewritten, prop:lepton-number-additive proves additivity, beta-decay conservation and path independence in Lean (no sorry). PR #21498, stacked on #21410.
