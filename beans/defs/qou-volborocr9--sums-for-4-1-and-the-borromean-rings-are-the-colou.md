---
# qou-volborocr9
$schema: bean/1.0.0
title: Sums for 4_1 and the Borromean rings are the coloured Jones invariants
status: completed
type: task
priority: high
created_at: 2026-12-23T21:30:38Z
updated_at: 2026-12-24T08:15:46Z
---

Issue #18523. The sums <4_1>_N and <B_3>_N of thm:volume-conjecture-figure-eight-borromean are the coloured Jones / Kashaev invariants at zeta_N, proved in Lean.

## Done when
- [ ] 4_1: closed braid (s1 s2^-1)^2, every colour, commutative ring; Kashaev's invariant; volume limit
- [ ] B_3: coloured Jones from cables (Habiro 7.1), value at zeta_N, volume limit
- [ ] B_3: cable definition = R-matrix definition, so the same for Kashaev's invariant of (s1 s2^-1)^3


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 22:40Z: cable = R-matrix definition for (s1 s2^-1)^3 proved in Lean (colouredJones_borromean, kashaev_borromean, volume_conjecture_borromeanBraid), over every commutative ring. Commit 2f837ee3f0 in /mnt/project-files/lane2-bundle-2026-12-22/cables.bundle, on top of PR 18525. Awaiting independent reading, then follow-up PR. PR 18525 handed to the merge steward.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 23:00Z lane 2: next PR assembled locally (branch lane2-pr3, bundle lane2-bundle-2026-12-22/pr3.bundle): cables = R-matrix for the Borromean rings, theorem block thm:coloured-jones-borromean-rings, two scope paragraphs (DR-1859), plus torus links and two held texts (DR-1858). Independent reading of Lean and text done. Opens after PR 18525 merges.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 00:18Z PR 18525 merged. Rest (cables = R-matrix, theorem block, two paragraphs) is PR 18582.


## 2026-12-24, backlog lane 2 (evening)

Done: PR #18582 merged 2026-12-24 07:22Z (40f3fdaa99): thm:coloured-jones-borromean-rings, colouredJones_borromean, kashaev_borromean; issue #18523 closed.
