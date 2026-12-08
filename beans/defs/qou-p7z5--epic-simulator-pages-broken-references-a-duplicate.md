---
# qou-p7z5
$schema: bean/1.0.0
title: Simulator pages — broken references, a duplicated tree, and no live config reader
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-26T10:38:18Z
updated_at: 2026-12-07T16:10:00Z
parent: qou-n4r9
---


Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: simulator pages — broken references, a duplicated tree, and no live config reader

## 2026-12-03 — status re-measured (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
- Broken references: all 11 pages referenced from `folio/**/*.ts` exist under `simulators/`. The only exceptions are the 2 todo-html stubs, which are declared absent and not broken.
- Duplicated tree: gone. `qou-w3ju` was scrapped because the premise disappeared, and the platform checkout has no `simulators/` directory (checked today).
- No live config reader: fixed. `qou-f50c` was closed on 2026-11-29: `readme-sections.ts:365` reads `simulators.dir`.
- Declaring the pages as assets is `qou-kb8t` / PR #10909. **Close this story when #10909 merges.**

## 2026-12-07 — closed (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
The one remaining condition is met: #10909 (S4, qou-kb8t) merged 2026-12-03T13:42Z. The other three parts were already re-measured fixed on 2026-12-03.
