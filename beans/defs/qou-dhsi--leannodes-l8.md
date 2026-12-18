---
# qou-dhsi
$schema: bean/1.0.0
title: '[LEANNODES L8] Branch-only Lean salvage'
status: scrapped
type: feature
priority: normal
tags:
    - migration
    - leannodes
    - needs-owner
created_at: 2026-10-04T16:35:50Z
updated_at: 2026-12-15T01:05:00Z
parent: qou-ahxm
---

From the LEANNODES migration analysis (2026-10-04), story L8. Full report: docs/audits/2026-10-04-workplan-and-migration/LEANNODES_report.md.

| L8 | Branch-only Lean salvage | Add-only PRs; P-Lean holds; owner sign-off per branch | M | L2 |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — closed as it is, by owner ruling (card R)

Owner card tap 2026-12-15 00:54:34Z, verbatim option: "Close 3 as they are, list the 4". Lean that exists only on old branches stays on those branches; nothing is salvaged into main. Rulings row: docs/coordination/owner-rulings.md (2026-12-15, card R). Not deleted.
