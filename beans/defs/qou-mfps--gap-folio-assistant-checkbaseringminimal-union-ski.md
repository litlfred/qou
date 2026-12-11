---
# qou-mfps
$schema: bean/1.0.0
title: 'GAP: folio-assistant checkBaseRingMinimal — union skip + algebraic gate (321->137 hits, measured)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-15T15:05:14Z
updated_at: 2026-11-29T10:14:58Z
parent: qou-5vkl
---


## 2026-11-29 — closed by the Stability drain (landed)
Evidence (checked on main 84c93f9fc): folio-assistant-sci/pipeline/qa-checkers-wall.ts:285 checkBaseRingMinimal: comment at ~:298-311 'The skip is the UNION of the two archimedean signals ... The union gives 137. See qou#4886 / qou#4901', and the bare-inverse hit is gated on isAlgebraic = ALGEBRAIC_LEAN_RE (~:321-335). Both fixes measured in docs/audits/2026-08-10-base-ring-checker-noise-measured.md are in. Bean body empty.
Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
