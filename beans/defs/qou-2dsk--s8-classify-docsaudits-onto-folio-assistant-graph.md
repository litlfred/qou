---
# qou-2dsk
$schema: bean/1.0.0
title: S8 Classify docs/audits onto folio-assistant graph kinds
status: in-progress
type: feature
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:17Z
updated_at: 2026-12-27T17:42:33Z
parent: qou-n4r9
---

Owner ruling 2026-10-04 (decision 10): classify only. 2,832 files: per-bean notes -> beans/notes, surveys -> beans/surveys, mechanical verdicts -> qa-reports, judgements -> attestations, derivations stay as content. Moves later, by rename only, after owner approval.

Owner hard rule: no math or physics content is changed. Every story ends with a parity check: block, chapter and .lean counts unchanged, statements byte-identical by hash, witnesses unchanged.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Measured: `docs/audits/` holds **2,934** files today (2,832 when this was written). Classify-only per owner decision 10; moves need approval. Not started.

## 2026-12-07 — classified (classify-only, per decision 10) (session https://claude.ai/code/session_01Qmmkt4s47BGsjsqQdA34Se, thread "Finish the cat-harness migration")
All 3,884 files under docs/audits/ (was 2,934 on 11-21) classified, nothing moved: content 2,681, attestations 502, beans-notes 319, beans-surveys 205, qa-reports 105, unclear 72. Estimated 5–10% row error, mostly content vs attestations. Compute witnesses kept as content (owner parity rule treats them as math). Table, rules and a reproducing script: /mnt/project-files/cat-harness-migration-2026-12-07/docs-audits-classification.{tsv,md}, docs-audits-classify.py. Before any move: count inbound references (S17 found 189/212 referenced).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Platform work (folio-assistant graph kinds), not qou content. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".

## 2026-12-27 claimed and re-measured (thread "Drain stability epic, third sibling")
docs/audits holds 5,375 files on main 29edf2a17e (3,884 on 2026-12-07); the 12-07 table and script are no longer in /mnt/project-files. A rough re-run (rules by name, then first heading; untagged .md defaults to content) gives content 4,097, qa-reports 469, beans-surveys 316, beans-notes 267, attestations 221, unclear 5. Table and script: /mnt/project-files/docs-audits-split-2026-12-27/. Nothing moved; the move is an owner card, posted after the co63 card is answered.


2026-12-27 (thread Drain stability epic, third sibling): owner card "Move 484 unlinked now" (475 after a stricter check). Moved 310 QA reports to cat/cat-harness/qa-reports archive/docs-audits/ (5e023e0c97) and 165 surveys to beans/surveys/docs-audits/. qou PR #20945 removes them from main; docs/audits/MOVED-2026-12-27.md maps each file. Remaining: 301 referenced QA reports and surveys (240 named in code) move in batches after their references are repointed; the attestation, note and content classes are not started.
