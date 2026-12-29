---
# qou-6dtd
$schema: bean/1.0.0
title: 'Q2-Rec-3: Draft lecturer-cadence story leads for 149 headless sections + run Milnor H1-H8 exposition-swarm-drain (DO-NOT-TOUCH-DERIVATIONS)'
status: todo
type: task
priority: high
created_at: 2026-12-09T16:44:57Z
updated_at: 2026-12-29T08:30:00Z
parent: qou-aajn
---

Owner-approved Q2 Option 3 (2026-12-09): Add varied lecturer-cadence opening prose leads ('The previous section established X; the question this section settles is Y; the first move is Z') to all 149 sections missing opening prose plus chapter intro/outro bridges (detangler-integration-watcher.md Slot A/F), and upgrade Ch. 15 sec:jwst-aeon-initiations stubs alongside qou-lr2s. Follow with /exposition-swarm-drain (T=16 target, strict DO-NOT-TOUCH-DERIVATIONS rule).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.


## Re-measure 2026-12-19T15:20Z (session_0151ZZJyjnZMK9NuavehPVTU)
All 502 sections in the 39 QOU chapter manifests now open with a prose (458) or introduction (44) block; 0 headless (origin/main 07510cc4c6; scan: first block of each section() in <chapter>/<chapter>.ts, kind from its builder). 12 of those leads are under 40 words (notation glossary intros, sm-*-reading, appendix-formalisation-notes intros). The story-lead half is drained. Left open: the Milnor H1-H8 exposition-swarm-drain half, which the owner sequenced after the reorg ("A now. once reorg done then B"); not started.

## 2026-12-27 14:50Z — the Milnor half is running under issue #20567 (noted by thread "Drain the stability epic")

The reorg this half waited for is done (qou-r8nu, PR #17910). The owner chose "All chapters now" on 2026-12-27 11:05Z, and the drain is running as issue #20567 (skill exposition-swarm-drain): about 45 chapter-batch PRs titled "expo-milnor: ... (wording only)" opened since 11:14Z, 4 still open at 14:50Z. Not duplicated here. Close this bean when #20567 closes; its PR bodies carry the needs-owner findings.

## 2026-12-29T08:30Z re-measure (thread "Drain swarm handover epics")
The 36 held result-block edits from /mnt/project-files/expo-milnor-2026-12-27/*.patch are settled: commit a4e1b4ab5b7 applied the kept ones after an agreement re-review against Lean, and ten were rejected on purpose (dropped hypotheses, scope, or "the ground state" → "a ground state"). On origin/main 9a9d48a947a: 22 of the 36 file diffs are present, and the other 14 are the rejected ones or files reworded since. No expo-milnor PR is still open (search: 0 open). The only item #20567 still lists is #20718 (def:hadron and the electron, owner-authored, dirty, overlapping #20830). That is the hadron lane, not this bean. Close this bean when #20567 closes.
