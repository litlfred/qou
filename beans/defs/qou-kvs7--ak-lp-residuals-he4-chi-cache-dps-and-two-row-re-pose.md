---
# qou-kvs7
$schema: bean/1.0.0
title: 'a-K LP residuals: He-4 chi-cache producer at 50 dps, and the LP re-pose on the two-row quotient'
status: completed
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-12-03T13:30:00Z
updated_at: 2026-12-29T08:20:00Z
parent: qou-s028
---

Split out of `qou-ssf9` on 2026-12-03 so the trace bean can close. Both items were listed as "still open (not done here)" in `qou-ssf9` (2026-11-25, PR #9438) and in `qou-fu8c`, which is `completed` while its own note still says the re-pose is open.

1. **He-4 chi-cache precision.** The He-4 chi-cache producer computes at 50 dps against the 80-dps contract. This is a precision increase (exemption 1 of ask-owner-before-changing), but the producer is long-running.
2. **Re-pose the a-K LP on the two-row quotient.** This is a modelling choice: under convention D the l>=3 rows carry y=0, so the dual is not identified there. Whether the LP should be stated on the quotient is an owner question. Do not do it without a ruling.

Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T14:15:00Z item 1 done, item 2 needs the owner (thread "Drain swarm handover epics")

Item 1 is done on main 801f7d798f: computations/chi-helium-4-h12-at-q0-50dps.witness.json, the file aK_via_lp_dual*.py read for He-4, records dps 80 (producer chi_at_q0_via_hoefsmit_mpfr.py, 2026-11-28, proton pin). The file name still says 50dps; the -muon, -binding, -free and qinv variants are still at 50 dps but are not read by the a-K LP. Item 2 (re-pose the a-K LP on the two-row quotient) is a modelling choice and waits on an owner ruling; bean stays open for it.

## 2026-12-27T15:20Z — quotient arm done (thread "Drain swarm handover epics")
Owner card 14:45Z chose "Add a quotient arm, keep both". PR #20828 (issue #20826): two-row quotient arm in aK_via_lp_dual_full.py, full arm unchanged, 30 assertions pass, all 5 pre-registered predictions hold. y0* > 0 on the quotient for all six atoms, but a_K there equals 1 + Σu/min|c| and is set by the smallest block (13.98 to 17734), far from closed forms; reported only. Open: whether a non-trivial objective on the quotient gives a binding scale (scope a negative for this LP). Bean stays in-progress until #20828 merges.

## 2026-12-29T08:20:00Z completed (thread "Drain swarm handover epics", owner "go" 2026-12-29 08:16Z)
Done: two-row quotient arm added beside the full LP (owner card 2026-12-27 14:45Z, "Add a quotient arm, keep both"); merged in PR #20828 (2026-12-28 00:46Z).
