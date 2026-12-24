---
# qou-r8nu
$schema: bean/1.0.0
title: 'Q1-Rec: 5-Step Arc + Archimedean-Wall Chapter Split (decompose 1074-block mass-theory into 12A/12B + Part III post-wall moves + split 79 dense sections)'
status: completed
type: task
priority: high
created_at: 2026-12-09T16:44:56Z
updated_at: 2026-12-23T12:20:26Z
parent: qou-aajn
---

Owner-approved Q1 Option 1 (2026-12-09): Align Parts I-II strictly to pure T0..T4 [CommRing R] mathematics (Spine -> Zadachi -> Complements, zero numeric q0/CODATA leaks) and Part III to post-wall T5 R/CODATA/AME2020/PDG comparisons & chemistry. Split 1,074-block mass-theory (23 dense sections) into Pre-Archimedean Wedderburn/Transfer Spine (12A), Habiro/Plancherel-Wenzl/Crystal Tower (12B), and Part III empirical sections; split 79 >18-block sections into 6-15 block story-named sections, merge 54 <3-block stubs, and update docs/reorganization-map.md. Sequence after Draft PRs #13318-#13324 land to avoid manifest conflicts.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — split plan measured (thread "Drain the stability backlog chores")

The plan is at /mnt/project-files/milestone-drain-2026-12-22/r8nu-split-plan.md and nothing has moved yet. It follows the chapter's own four tier markers. 12A keeps the `mass-theory` directory (189 listed blocks). 12B is a new directory (237). The post-wall tier goes to a new Part III chapter (424). The complements follow what they cite. 20 forward `uses[]` edges are listed, not fixed. 161 blocks are in no manifest and nothing cites them; they stay put. 59 path links in 39 files need rewriting, and 5 path-keyed ratchet baselines (about 370 entries) are rewritten in the same PR. 28 open PRs touch mass-theory and 5 of them edit its manifest. The least-collision window is after #17515, #17668 and #17697 merge. Waiting on the owner card.

## 2026-12-22 22:52Z — owner approved the plan

litlfred chose "Approve, complements follow citations" on the card "Approve this plan for splitting the mass-theory chapter?". The plan is /mnt/project-files/milestone-drain-2026-12-22/r8nu-split-plan.md. The Vassiliev, Jucys–Murphy and crystal complements go to Part III. The move waits for #17515, #17668 and #17697 to merge; at 22:53Z all three are still open. It is done as a pure git mv commit followed by the manifest, link and baseline edits.

## 2026-12-23 00:22Z — the post-wall tier goes to Volume II chapter 12C

litlfred chose "New chapter 12C in Volume II" on the card "Put the post-wall tier in a third Volume II chapter instead?". The 2026-12-18 ruling makes Volume III the comparison quarantine, and other Volume II chapters cite the post-wall blocks 47 times. So the post-wall tier (424 blocks, with the Vassiliev, Jucys–Murphy and crystal complements) becomes a new Volume II chapter placed after 12B. The rest of the plan is unchanged. Both rulings are recorded in owner-rulings.md by PR #17855 (issue #17854). The move still waits for #17668.

## 2026-12-23 — move done, PR #17910 with the steward

PR #17910 (issue #17909), head a3c00bb0ba. The plan's count was low: its parser missed 15 of the 77 sections, which use String.raw titles and nested block lists. The manifest really lists about 1,079 blocks: 12A mass-theory about 207, 12B mass-habiro-plancherel about 315, 12C mass-archimedean-realisation about 557. Only 18 blocks are in no manifest, not 161. The move covers 2,892 block files and 647 QA attestations as renames, plus three manifests, registration in the paper manifest and in Volume II, path rewrites in about 300 files, and renamed baseline keys. Gates: preflight --base pass, KG PASS, deletion guard OK, and the 14 strict ratchets show nothing new in changed files. 34 forward uses[] edges remain (12A/12B into 12C), left for content decisions. Close once #17910 merges.

## 2026-12-23 — split merged

PR #17910 merged (a5710717f1): Chapter 12 is now 12A mass-theory, 12B mass-habiro-plancherel, 12C mass-archimedean-realisation (Volume II). Left open for the follow-up: the 34 forward uses[] edges (r8nu-forward-citations.md), on the owner card "Apply all three groups"; one PR after the answer, then close.

Done 2026-12-23. PR #18140 merged (merge commit f22d1a893f). Evidence: /tmp/fwd/measure.py counts 0 forward edges from 12A or 12B into 12C at head a33ce2a318; there were 32 before. The owner chose "Apply all three groups" on the card at 07:14:39Z. The gates passed at that head: KG check, volume index, result-completeness, deletion guard, strangler diff (clean, 14 ratchets) and preflight.
