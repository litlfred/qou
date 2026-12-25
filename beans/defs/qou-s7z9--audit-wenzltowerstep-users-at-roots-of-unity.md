---
# qou-s7z9
$schema: bean/1.0.0
title: Audit results that assume WenzlTowerStep at a root of unity (follow-up to qou-s7z2)
status: completed
type: task
priority: normal
created_at: 2026-12-25T16:40:00Z
updated_at: 2026-12-25T16:40:00Z
parent: qou-59vq
---

Owner tap 2026-12-25 15:57Z "Open PR, follow-up bean" (decision
cmsg_01CLiYvjTLE97k3bqmy2GDQM1WHzs8ac3QQGfjqsUXgnAR).

qou-s7z2 showed WenzlTowerStep fails at q² = −1 unless z = q (PR litlfred/qou#19348).
Audit of main at c111686de:
- No Lean declaration takes `[WenzlTowerStep …]` (zero consumers, as measured 2026-09-27).
- `wenzlTowerStep_H2_H3_trivial` needs IsUnit (q²+1): excludes q² = −1.
- Regular-trace instance (HeckeBraidedPresentationRank) needs nondegenerate regular trace form,
  which fails at q² = −1: no claim there.
- JimboGLEnd (PR #19325) needs IsUnit [d]_{q²} and an ordered ring: no claim there.
Result: nothing on main is vacuous or wrong. Re-open if a consumer of the class appears.
Details: docs/audits/2026-12-25-wenzl-tl-quotient-root-of-unity.md.
