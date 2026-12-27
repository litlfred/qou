---
# qou-ss52
$schema: bean/1.0.0
title: 'QA-sidecar EXTEND one-voice Cat-H voice-status-leak: ''remains open''/''near-match''/''This closes the gap''/''deferred via sorry''/''would prove''/''pending''/''production level''/''secondary diagnostic'' — agent judges genuine open-problem vs audit status-leak'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-07T21:43:46Z
updated_at: 2026-12-27T01:10:00Z
parent: qou-5vkl
---


## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

2026-12-23: PR 18472 adds the advisory finding `commentary-derivation-status` to paper-commentary-audit.ts (44 passages on main). "Is pending" is left out by the owner ruling of 2026-12-20. Judging the 44 passages is the follow-up.

2026-12-23: PR #18472 merged. The voice audit now has the advisory check `commentary-derivation-status` (44 passages reported when it was written) and fails on "deferred via sorry". The 44 passages are read: most are ordinary statements and stay ("near-match" as a comparison; "on hold" for the muon pin is the owner's wording). Five status notes are reworded and the q* pages refreshed to the CODATA-2022 value in PR #18494 (issue #18493, draft, waits for the owner's card).

Left, found on the way:
- `QBetaQStarClosedFormExclusion.lean`: the theorems assume `StrictMonoOn Φ I`, but the actual Φ has derivative about -3.63 at q*, so it is strictly decreasing and the hypothesis fails. The docstring says that a larger ratio gives a larger q*, which is the wrong direction. It needs `StrictAntiOn` and a corrected docstring.
- `computations/qbeta/qstar_anchor_interval_convention_probe.py` still compares against the old q* and fails 3 assertions on main.

2026-12-24: PR #18494 is merged. Left: the two items found on the way (above).

2026-12-26: both leftovers corrected, issue #20030. Script: PR #20032 (open). Lean: branch `claude/qstar-lean-direction`, head 29e657ebfe1b, no PR yet; it compiles with propext, Classical.choice, Quot.sound only, and the strangler, KG and paper checks pass. Owner card posted for both; the merge steward holds #20032 for it.

2026-12-27: PRs #20032 and #20140 are merged; both leftovers are corrected on main. Done.
