---
# qou-oumk
$schema: bean/1.0.0
title: '[TOOLS T12] Upstream library/bib/uses tooling to folio-assistant-core, and beans/QA/SDLC hooks to cat-harness'
status: in-progress
type: feature
priority: normal
tags:
    - migration
    - tools
    - upstream-fa
created_at: 2026-10-04T16:35:45Z
updated_at: 2026-12-23T16:34:44Z
parent: qou-k3er
---

From the TOOLS migration analysis (2026-10-04), story T12. Full report: docs/audits/2026-10-04-workplan-and-migration/TOOLS_report.md.

| T12 | Upstream library/bib/uses tooling to `folio-assistant-core`, and beans/QA/SDLC hooks to `cat-harness` | same output-parity rule as T10 | L | — |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

Claimed 2026-12-23 (thread "Clear the stabilization platform chores", lane R5-N4; owner approval 2026-12-23 07:07Z). First piece: folio-assistant-core #1019 (issue #1018), Tools library-question-scan and library-duplicates, with the same answers on qou as the scripts they replace, apart from the faults listed there. Next: citation keys on all three paths, prose mentions and uses[] candidates, library-resolve-duplicates, library-orphan-audit. Measured in passing on main: library-orphan-audit reports 130 library directories with neither sections/ nor ocr/, and a residual of 2; not looked into.

check-citation-keys.py needs no port: the platform Tool cited-result-audit already reports a key with no reference (rung unknown-reference). Measured on main 2026-12-23 with the qou script: 20,490 citation sites, 457 resolve to nothing (417 Lean Ref lines, 25 md, 15 ts). 130 of the 457 use a library directory name that exactly one reference entry names, so the right key is known without a judgement (109 of them are [0406276v1], which is deturck-gluck2008). Not changed: Lean comments, needs the owner's yes. The 130 directories that library-orphan-audit reports are entries held by their result index only (referenced.json), so the audit is out of date, not the library; the platform's check:l1-complete is the current check.
