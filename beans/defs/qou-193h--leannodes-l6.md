---
# qou-193h
$schema: bean/1.0.0
title: '[LEANNODES L6] Orphan and scratch dispositions'
status: completed
type: feature
priority: normal
tags:
    - migration
    - leannodes
    - needs-owner
created_at: 2026-10-04T16:35:49Z
updated_at: 2026-12-15T04:00:00Z
parent: qou-ahxm
---

From the LEANNODES migration analysis (2026-10-04), story L6. Full report: docs/audits/2026-10-04-workplan-and-migration/LEANNODES_report.md.

| L6 | Orphan and scratch dispositions | 19 owner rulings applied by rename or metadata only | S | owner |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — owner ruled (card R), work in PR

L6: 7 recycled to fsh-guts (ca7253122c), 6 kept on the orphan baseline, PR #14554 (owner tap 'Yes, recycle 7, keep 6'). Closes when #14554 merges.

## 2026-12-15 — completed (milestone drain, batch D)
PR https://github.com/litlfred/qou/pull/14554 merged (9dd9ecf2ba 2026-12-15T02:22:14Z). Done-when met by that PR; see its body for the checks.
