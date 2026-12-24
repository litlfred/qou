---
# qou-6he8
$schema: bean/1.0.0
title: Formalize κ-verdict in Lean (residual ≥3-body, deuteron refutation)
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-07-26T01:26:25Z
updated_at: 2026-12-22T11:47:53Z
parent: qou-10v9
---

## Progress Update (PR litlfred/qou#8238)
- **Status**: `in-progress` (awaiting PR merge)
- **PR**: https://github.com/litlfred/qou/pull/8238 (`dcfad8a84dddbefde9a4efb59eba72ba663b1d84`, scriptCommitSha `2b4b5612016793df004e2f2990d7681285f78653`)
- **Summary**: Added `intraA3_isospin_mirror_antisymm` and `deuteron_residual_three_body_gap` in `QOU/MassTheory/DeuteronKappaThreeSixteenthsReconciliation.lean`, verified by 80-dps mpmath probe `interface_kappa_geodesic_em_connsum_probe.py` (`scriptHash: 5c337ec3fbc3`).



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

_2026-12-22T11:39:16Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a content re-scope or a new probe, which needs the owner's pick (ask-before-changing). Kept open on the owner's lane card (2026-12-22, "Fix the three defects, keep rest").
Checked against qou `main` at `6395eb2455`.
