---
# qou-p2jv
$schema: bean/1.0.0
title: '[CONTENT C8] folio/pipeline → Tools'
status: todo
type: feature
priority: normal
tags:
    - migration
    - content
created_at: 2026-10-04T16:35:57Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-k3er
---

From the CONTENT migration analysis (2026-10-04), story C8. Full report: docs/audits/2026-10-04-workplan-and-migration/CONTENT_report.md.

8. C8: `folio/pipeline` → Tools (M; coordinate with TOOLS). - Diff the 3 forks and upstream them; declare 26 Tool and test nodes. - Done when: each script resolves as a Tool node; the math scripts are byte-identical; P-C holds.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.
