---
# qou-67v7
$schema: bean/1.0.0
title: '[SKILLS2 S18] Reconcile the "parallel duplication OK" ruling against f-a duplicate detection'
status: completed
type: feature
priority: normal
tags:
    - migration
    - skills2
    - needs-owner
created_at: 2026-10-04T16:35:54Z
updated_at: 2026-12-15T00:05:29Z
parent: qou-7vh1
---

From the SKILLS2 migration analysis (2026-10-04), story S18. Full report: docs/audits/2026-10-04-workplan-and-migration/SKILLS2_report.md.

10. S18 Reconcile the "parallel duplication OK" ruling against f-a duplicate detection. This needs the owner. Size S.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — closed on evidence (milestone drain qou-sfms, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Overtaken and done at main bef0c2941d. AGENTS.md §5 now routes "Parallel exploration" to sci `critical-distance`, and its §2 "Independent parallel attack is not waste" (folio-assistant-sci at the pin qou mounts, skills/content/authoring-math/critical-distance.md:39-56) states the reconciliation: duplication is fine only for open-outcome research, while mechanical work (sweeps, regeneration, refactors, migrations) "has one right answer and one owner". That is the split duplicate detection needs.
