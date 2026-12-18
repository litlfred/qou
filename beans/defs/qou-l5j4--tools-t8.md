---
# qou-l5j4
$schema: bean/1.0.0
title: '[TOOLS T8] script-qa/v1 → qa nodeSchema; publish the 1,230 sidecars via qa-store.ts'
status: todo
type: feature
priority: normal
tags:
    - migration
    - tools
created_at: 2026-10-04T16:35:43Z
updated_at: 2026-12-15T02:45:00Z
parent: qou-k3er
---

From the TOOLS migration analysis (2026-10-04), story T8. Full report: docs/audits/2026-10-04-workplan-and-migration/TOOLS_report.md.

| T8 | `script-qa/v1` → qa nodeSchema; publish the 1,230 sidecars via `qa-store.ts` | `qa:verify-moved` IDENTICAL; f-a bean `2634`'s "family dead?" answered with the count | M | — |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — owner card M re-check (batch D)

Owner tapped "Move files, keep :val, re-scope rest" (2026-12-15). Blocked on the platform: cat-harness-tools pipeline/script-walker.ts:112 and script-sweep.ts still write <dir>/script-qa/<base>.script-qa.json beside each script, so files moved off main would be recreated by the next sweep. Needs script-sweep to write test/results/script-qa first (platform change). Contents: 1,240 files, 1,234 script-derived, 1 agent entry. Only reader-writer in qou: computations/audits/silent_self_check_audit.py --write-sidecars.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: tooling/migration. Verdict: open; platform migration or owner-gated architecture; nothing on main settles it. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.
