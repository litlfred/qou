---
# qou-vyij
$schema: bean/1.0.0
title: 'Lean build coverage: 582 block lean.refs resolve only to .lean files no CI Lake target compiles'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - orphan-census
    - needs-owner
created_at: 2026-10-04T15:31:23Z
updated_at: 2026-11-29T10:23:58Z
parent: qou-6qbv
---

833 chapter-dir .lean files declare names absent from every lake target; only 654 of 1,309 lean.refs (50%) resolve into the compiled library. The uncompiled siblings are built only by the dispatch-only lean-content-siblings.yml. Decide build coverage before trusting 'sorry-free' as evidence (12 closures tagged verify-build).

Found by the orphaned-content census 2026-10-04 (inventory: 3,383 rows). Report only: no math or physics content is to be changed; this item links, builds or places existing content.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
