---
# qou-ys57
$schema: bean/1.0.0
title: 'Rail: no bullet beside a fold''s triangle (cat-harness-tools)'
status: completed
type: task
priority: normal
tags:
    - platform
    - site
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-05T10:22:29Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "dont need bukllets when have triangles/arrows". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

Seen on the published paper page (gh-pages ec94668): the left navbar's "On this page" draws "▸ · Vol 1 Foundations".

Fix: cat-harness-tools scripts/lib/navbar.ts mark() renders no bullet for a folding row whose icon is the default "·"; numbered marks and leaf bullets stay. Test added (fails without, passes with).
- Issue litlfred/cat-harness-tools#2601; PR litlfred/cat-harness-tools#2602 (branch claude/project-thread-k2pl0g, 0dc6512). Not merged.
- Screenshots: before-navbar-open.png / after-navbar-open.png in ui-milestone/.
Done when: PR merged and qou re-pinned to a cat-harness-tools that carries it.



## 2026-12-05 — closed (UI milestone thread, session_0151ZZJx)

The fix PR is merged and qou main's index.lock.json pins a commit that carries it (GitHub compare: pinned sha is ahead of the merge commit). gh-pages was rebuilt 2026-12-05 10:03Z. Closed under bean qou-ufju.
