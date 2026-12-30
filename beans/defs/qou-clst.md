---
# qou-clst
$schema: bean/1.0.0
title: 'Cox-Little-Schenck, Prop. 4.3.3 and (7.1.4): sections of a toric divisor are counted by lattice points; Lam-Pylyavskyy Prop. 2.1'
status: completed
type: task
priority: high
created_at: 2026-12-23T03:40:00Z
updated_at: 2026-12-23T04:00:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Library claims cox-little-schenck2011#proposition:4.3.3 and arxiv-1103.3475v3#proposition:2.1 had no Lean. Claimed by thread "Prove all temporarily approved results".

## Proved, not pushed (2026-12-23)
Patch: /mnt/project-files/milestone-drain-2026-12-22/round5/toric-sections. It waits for the PR of qou-klsh and qou-gkqs, whose branch is frozen, then needs its own owner card.
- `MathlibExt/Toric/`: `LaurentFactorial`, `OrderAlongPrime`, `ChartPrimeDivisors`, `DivisorSections` (`isGlobalSection_iff`, `globalSectionsBasis`, `finrank_globalSections_dilate`, example `finrank_projectiveLine`). Any factorial base ring, lattice of any rank. A toric variety is given by the coordinate rings of its charts; no scheme is glued.
- `MathlibExt/Electrical/LocalMoves`: series, parallel, loop, pendant and star-mesh moves over any commutative ring.
This bean closes when the PR merges.

## In the merge queue (2026-12-23)
Owner card answered 09:16:40Z, "Open it, merge when checks pass". Issue #18187, PR #18188, head 4217ee3e47, with the merge steward. Now also over any commutative ring (`RelativeSections`).

## Merged (2026-12-23)
PR #18188 merged 09:59Z.
