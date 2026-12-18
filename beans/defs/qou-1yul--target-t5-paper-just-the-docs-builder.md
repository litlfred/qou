---
# qou-1yul
$schema: bean/1.0.0
title: '[TARGET T5] Paper just-the-docs builder'
status: scrapped
type: feature
priority: normal
tags:
    - migration
    - target
    - upstream-fa
created_at: 2026-10-04T16:35:39Z
updated_at: 2026-12-15T02:30:00Z
parent: qou-n4r9
---

From the TARGET migration analysis (2026-10-04), story T5. Full report: docs/audits/2026-10-04-workplan-and-migration/TARGET_report.md.

T5 — Paper just-the-docs builder. Size L. Targets: core and sci. - Work: also scaffold the paper `build_command`. - Done when: - Every listed qou block label has an anchor on the staging page. - The block `.md` sha256 values are unchanged.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 — scrapped as overtaken (owner card M re-check, batch D)

Owner card M (2026-12-15, "Move files, keep :val, re-scope rest") asked for the ruling
stories to be re-checked against today's platform. The paper site is now built by the
platform's just-the-docs chrome: `scripts/folio-site/stage.sh` (main 291f2149de, line 2:
"Build qou's folio site (just-the-docs/harness chrome)"), rebuilt after each merge
(skill `post-merge-rebuild`). No separate paper builder is left to write. Not deleted.
