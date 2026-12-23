---
# qou-ptpv
$schema: bean/1.0.0
title: 'The cited-result audit counts 25 partly proved results as proved'
status: completed
type: task
priority: high
tags:
    - lean-formalisation
    - audit
parent: qou-pcit
created_at: 2026-12-22T22:55:00Z
updated_at: 2026-12-23T07:45:00Z
---

`cited-result-audit.py` counts a cited result as proved when any theorem carries its `Cited result:` line. On main of 2026-12-22, 25 of 41 such results are special cases, one part, or conditional. The list, with what each lacks: /mnt/project-files/milestone-drain-2026-12-22/round5/library-links/partly-proved-but-counted-proved.md

Waits for the owner's card on how to mark a partial proof. No docstring changes before the answer.

## Done when

The audit reports partly proved results separately, all 25 are marked, and the milestone count uses the corrected number.

Claimed 2026-12-22 by thread "Prove cited descent and Bring results in Lean", session https://claude.ai/code/session_01Qmmkt5SFscHwDpFEuB2awc

2026-12-23: done. The audit (folio-assistant-sci, pinned by PR 17916, merged at bc6682abf8) reports a separate `partial` rung; on main of 2026-12-23 it counts proved 49, partial 22, stated 22. Partial proofs carry `Cited result: <id> (part; missing: ...)`.
