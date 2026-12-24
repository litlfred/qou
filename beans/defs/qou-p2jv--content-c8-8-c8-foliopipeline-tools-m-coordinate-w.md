---
# qou-p2jv
$schema: bean/1.0.0
title: '[CONTENT C8] folio/pipeline → Tools'
status: completed
type: feature
priority: normal
tags:
    - migration
    - content
created_at: 2026-10-04T16:35:57Z
updated_at: 2026-12-23T15:29:18Z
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

## 2026-12-23 claimed (thread "Clear the stabilization platform chores"; owner approved the platform items by card, 07:07Z)
Re-measured: the three forks are upstream already (qou-aq9i); folio/pipeline/qa-agent-entry.ts is a wrapper. Written, waiting for a free branch: 24 Tool nodes (tool-defs/index.ts, content-audits.test.ts), and four scripts whose default folder was the old content/ (they scanned 0 files): braid-word-closure-check, fence-close-check, glued-macro-scan, prefixless-ref-audit.
With the folder fixed, braid-word-closure-check reports 5 rows. Three are stabilised three-strand words for torus links in knot-particle-dictionary-table1-data.md (not errors). Two files are reported as mixing 0-based and 1-based generators and need a reading: particle-knot-catalogue.md, fundamental-knots-operator-basis.md.
Patch: /mnt/project-files/milestone-drain-2026-12-22/lane-R5-N4-pending/.

2026-12-23: 24 Tool nodes, the coverage test and the folder fix in four checks are committed (issue #18152, patch lane-R5-N4-pending/p2jv.patch); opens as a PR after #18096. The braid-word check's five reports: three stabilised torus words in knot-particle-dictionary-table1 (correct as written), and two tables that mix 0-based and 1-based generators (fundamental-knots-operator-basis, particle-knot-catalogue), now on an owner card.

2026-12-23: two tests in folio/pipeline fail on main bc793d5bc0 as well as with this change, so they are not from it: ega-sga-remarks-audit.test.ts (sec:mass-complements-habiro has 38 blocks, limit 35; needs a sub-split) and lean-vacuity-ledger-foreign-entries.test.ts (a fixed entry is no longer retired from the ledger, line 143). The two mixed knot tables are fixed under issue #18174.

Closed: PR #18277 merged 2026-12-23 15:22Z (merge b93fe3d1b91). 24 Tool nodes in tool-defs/index.ts, coverage test tool-defs/content-audits.test.ts passes on main. The three forks were upstream already (qou-aq9i); the one same-named file left, folio/pipeline/qa-agent-entry.ts, is a wrapper. In the math check scripts only the default folder changed. The two mixed knot tables are fixed in the same PR (DR-2318).
