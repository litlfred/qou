---
# qou-l5j4
$schema: bean/1.0.0
title: '[TOOLS T8] script-qa/v1 → qa nodeSchema; publish the 1,230 sidecars via qa-store.ts'
status: completed
type: feature
priority: normal
tags:
    - migration
    - tools
created_at: 2026-10-04T16:35:43Z
updated_at: 2026-12-22T15:54:11Z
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

## 2026-12-20: platform blocker addressed in cat-harness-tools PR #2708 (issue #2707)

The sweep now writes `test/results/script-qa/<script dir>/<stem>.script-qa.json` (qou ignores `test/results/`, so it stays off main and `qa:publish` carries it to `qa-reports`), reads that first and the legacy `<dir>/script-qa/` copy second, never writes the legacy one. Same contract as block verdicts in `pipeline/qa-paths.ts`. Tried on qou for `markov/markov_peel.py`: legacy read, history kept, results-tree copy written, git status clean.

Next, once #2708 merges and qou re-pins cat-harness-tools: copy the 1,236 tracked `*/script-qa/*.script-qa.json` byte for byte to fsh-guts (owner consent: 2026-12-15 card "Move files, keep :val, re-scope rest"), remove them from main, and move the two qou readers (`computations/audits/silent_self_check_audit.py`, `computations/cal4_disguise_hunt.py`) to the same read order.

## 2026-12-22: step 2 done in qou PR #17231 (issue #17229)

After qou PR 16317 re-pinned cat-harness-tools to b5ff37a (with PR 2708), the 1,236 tracked sidecars went byte for byte to fsh-guts b4dadd96c3a (`fsh-guts/retired-qa/script-qa-sidecars/`, blob lists identical) and were removed from main; `silent_self_check_audit.py --write-sidecars` writes to the results tree. Close this bean when #17231 merges. Noticed: that audit's witness is stale since 2026-08-16 (68 findings then, 89 now).

Closed 2026-12-22: #17231 merged.

## 2026-12-22 — status set to completed (thread "Drain the stability backlog chores")

The closing note above was recorded but the status stayed todo. Verified: PR #17231 merged 2026-12-22T12:40:37Z (merge commit 666985ffb5), and origin/main 25651c4f38 tracks 0 files matching */script-qa/*.script-qa.json.
