---
# qou-cdvx
$schema: bean/1.0.0
title: 'Triage the 19 producerless witnesses: write a producer, or retire — evidence per witness, no corpus-wide convention change'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T14:22:21Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-5vkl
---

In-progress in Round 102 PR litlfred/qou#8453.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-20: measured, resolver fixed (PR #16186)
The static audit reported 21 witnesses as PRODUCER_NOT_FOUND. 19 of them have their producer beside the witness, and the resolver did not look there. After the fix 2 are left: chi-helium-4-h12-at-q0-50dps-binding (its scriptFile names a route, and chi_4he_binding_lossless.py refers to it) and q-beta-predicted (its producer is retired).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22: re-measured
Two PRODUCER_NOT_FOUND remain. chi-helium-4-h12-at-q0-50dps-binding is written by chi_4he_binding_lossless.py and only lacks a scriptFile field; the stored run took 1253 s. q-beta-predicted has a retired producer and is still named by prop q-beta-chirality-jet-evaluation, so retiring it needs a content edit.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 14:50Z — thread "Drain stability beans, slice 2 of 5"
PR #20799 (issue #20797): audit now reports producers retired to fsh-guts as PRODUCER_RETIRED (not blocking); chi_4he witness gets scriptFile. PRODUCER_NOT_FOUND 3 -> 0. Left open: q-beta-predicted.witness.json is still cited by q-beta-chirality-jet-evaluation.ts and mass-comparison-table.ts authorNotes; retiring it needs an owner content call.

2026-12-27 14:44Z: PR #20799 merged. Left open for the owner decision on q-beta-predicted.witness.json. Claim released.
