---
# qou-b4fe
$schema: bean/1.0.0
title: 'Source the crystallographic restriction at rem:fivefold-crystallographic-obstruction beyond shechtman1984 (UNVERIFIED LEAD)'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T18:29:46Z
updated_at: 2026-11-24T12:52:55Z
parent: qou-1qhv
---

`folio/quantum-observable-universe/brings-surface/fivefold-crystallographic-obstruction.ts`
cites exactly one work, `shechtman1984` -- the experimental discovery paper --
while the remark states the crystallographic restriction (rotational order k in
{1,2,3,4,6} for n = 2,3) and links 5-fold symmetry to aperiodicity. That is an
algebraic claim sourced to an experiment.

Two candidates, neither in references.ts (grep for "twarock", "Patera", "Moody":
zero hits), both taken from the reference list of library/arxiv-1809.08419v1/1809.08419v1.pdf:
- Patera & Twarock, "Affine extension of noncrystallographic Coxeter groups and
  quasicrystals", J. Phys. A: Math. Gen. 35 (2002), 1551-1574.
- Chen, Moody & Patera, "Non-crystallographic root systems", in Quasicrystals and
  Discrete Geometry, Fields Inst. Monogr. 10 (1998), 135-178.

UNVERIFIED LEAD. Neither has been read; they were seen cited in another
document's bibliography. Read Patera-Twarock first and confirm it actually
supports the block's claim. If it does not, close this bean as no-action rather
than citing on the strength of a title.

Closed post-merge: landed on origin/main in PR #9335 (acb646cc6fe).
