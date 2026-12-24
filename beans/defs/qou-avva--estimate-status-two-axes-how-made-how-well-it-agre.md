---
# qou-avva
$schema: bean/1.0.0
title: 'Estimate status: two axes (how made × how well it agrees) in qou''s accuracy tables'
status: completed
type: task
created_at: 2026-11-29T16:44:48Z
updated_at: 2026-12-22T16:57:46Z
parent: qou-myts
---

Owner chose two axes. Platform side is folio-assistant-sci#255 (issue #253). The qou PR (two status columns linked to the glossary, witness on two axes, muon relabel) waits on the owner's A/B/C card in thread "Formalize estimate status terms and error propagation".

Source: /mnt/project-files/estimate-status-2026-11-29/ (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-20 — still waiting on the owner (accuracy lane triage, https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
No ruling row for the A/B/C card on two-axis estimate status in owner-rulings.md as of main d50adb012f. Nothing in qou can move until it is answered; the coordinator should re-ask it if the card has gone stale.

_2026-12-22T11:57:58Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — re-check (lane D2-10v9-part1, new queue; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Still waiting on the owner, released.** `docs/coordination/owner-rulings.md` on main has no row for the A/B/C card on two-axis estimate status (only the 2026-12-13 Identification-status row, a different question). The qou PR cannot be written without that answer. Raised again with the coordinator today.
Checked against qou `main` at `2a1c31ee84`.

_2026-12-22T15:23:38Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — PR open (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
Owner tapped "Do the full change now" (15:14:37Z). PR litlfred/qou#17340 (issue #17339), head 865c7d1868: agreement status linked per row in the ACCURACY tables, both axes per scored row id in accuracy-headlines.witness.json (`estimateStatus.rows`), owner-rulings row. Muon row reads Conditional + discrepant (9.70σ); its Conditional relabel already landed 2026-12-12. Handed to the merge steward. Complete when #17340 merges.
Checked against qou `main` at `f4772169935c`.

## 2026-12-22 — completed (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR litlfred/qou#17340 merged 16:21Z: ACCURACY.md agreement column links to the estimate-status glossary, and accuracy-headlines.witness.json carries the two-axis estimateStatus block (29 rows).
