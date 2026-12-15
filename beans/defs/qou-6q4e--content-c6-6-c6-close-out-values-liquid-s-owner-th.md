---
# qou-6q4e
$schema: bean/1.0.0
title: '[CONTENT C6] Close out values → Liquid'
status: scrapped
type: feature
priority: normal
tags:
    - migration
    - content
    - needs-owner
created_at: 2026-10-04T16:35:56Z
updated_at: 2026-12-15T00:20:20Z
parent: qou-5lsb
---

From the CONTENT migration analysis (2026-10-04), story C6. Full report: docs/audits/2026-10-04-workplan-and-migration/CONTENT_report.md.

6. C6: Close out values → Liquid (S; owner). - The 4 `:val` directives, the `vol_4_1` entry, and importing the type from f-a. - Done when: rendered TeX/HTML is byte-identical before and after; the `.md` diff is directive syntax only and is owner-approved.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 — scrapped on the owner's ruling (milestone drain qou-sfms, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Owner card tap, 2026-12-15 00:17:04Z, verbatim option *"Move files, keep :val, re-scope rest"*. The `:val` directive stays. It is a supported platform directive (cat-harness-tools `pipeline/render-value.ts`, and `render-latex.ts` handles `name === "val"`), and at main it is used 109 times in 27 blocks, where this story planned to retire 4. Nothing is changed. Ruling row: docs/coordination/owner-rulings.md 2026-12-15 (PR #14504).
