---
# qou-qg1u
$schema: bean/1.0.0
title: '[LEANNODES L7] Upstream tools and skills'
status: in-progress
type: feature
priority: normal
tags:
    - migration
    - leannodes
    - upstream-fa
created_at: 2026-10-04T16:35:49Z
updated_at: 2026-12-24T07:32:19Z
parent: qou-ahxm
---

From the LEANNODES migration analysis (2026-10-04), story L7. Full report: docs/audits/2026-10-04-workplan-and-migration/LEANNODES_report.md.

| L7 | Upstream tools and skills | 111 rows done; stale `content/` paths fixed in the copies; qou callers pinned | L | G-L1..G-L6 |

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Not started. This story is owner-gated (AGENTS.md 'ask the owner before changing things') and needs work in a platform repo as well as qou, so it was not started in the wave-1 drain.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

2026-12-23, sorted against main (thread "Clear the stabilization platform chores"). The inventory has 116 upstream rows: 17 are gone from their old place (skills and actors, now under skills/), 11 scripts are replaced by science-layer Tools (sci #363 to #369) and go to the Recycle Bin after qou #18478, 88 stay for now. Of the 88: 24 are named by no other file (4 are test files of the vacuity audit, which stays; the rest are one-off probes or helpers: superseded-block-lean-audit, class-axiomatised-comment-match-probe, lake-cache-stage-push, lean-assumption-surface, lean-carrier-inhabitation-scan, lean-class-hypothesis-vacuity-probe, lean-corpus-typecheck, lean-inlined-copy-guard, lean-olean-staleness-check, lean-prop-field-consumer-split, lean-prop-universe-field-verify, lean-self-assuming-{adjudicate,carrier-census,content-join,typematch-scan}, lean-sibling-witness-check, lean-structure-field-law-audit, lean/audit-driver, lean_cone_triage, provable-block-axiom-audit, resolve-vacuous-green-baseline-merge). They have no replacement, so binning them needs the owner's word. The build and cache scripts (lean-verify, lean-direct-*, lean-cache-restore, lean-library-sweep, lean-build-bg, lean-overlay-env) are in daily use by many threads; switch them to the platform's lake-cache.sh in a quiet hour, not during a swarm.

2026-12-24: 20 unused scripts moved to the Recycle Bin (retired-scripts/2026-12-24), owner card "Yes, move all 20"; removal is in PR 18601 (issue 18554).

2026-12-24 07:35Z: PR 18601 merged 07:25Z: the 20 unused scripts are off main. Left: switch the build and cache scripts to the platform lake-cache.sh in a quiet hour.
