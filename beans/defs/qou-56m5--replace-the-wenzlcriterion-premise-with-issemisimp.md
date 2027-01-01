---
# qou-56m5
$schema: bean/1.0.0
title: Replace the WenzlCriterion premise with isSemisimpleRing_hecke_iff_schur
status: completed
type: task
created_at: 2026-12-28T14:01:08Z
updated_at: 2026-12-28T14:01:08Z
parent: qou-5vkl
---

The class WenzlCriterion in MathlibExt/PNeqNpEquivalence.lean (wenzl1988; 2 users, per the inventory script on main) takes its semisimplicity predicate as a free parameter. PR 21282 (qou-ptah) proved isSemisimpleRing_hecke_iff_schur. Replace the premise with that theorem, discharge it in both users, and correct the statement if it differs.

## 2026-12-28 14:01Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

## 2026-12-28: done on a local branch, waiting for the owner's card (session_01Qmmkt9PdEQ9PEGgumienYD)
- WenzlCriterion had a free predicate. Removed with semisimple_of_one_lt, wenzlCriterion_of_one_lt, semisimple_of_one_lt_unconditional, wenzlCriterion_hecke.
- New: isSemisimpleRing_hecke_of_isUnit (commutative ring), isSemisimpleRing_hecke_of_wenzlGeneric (field), counting_faithfulness_hecke; counting_faithfulness_of_one_lt moves to HeckeSemisimpleReal, about the Hecke algebras themselves.
- Review PASS after comment corrections; ratchet clean one comment-only commit earlier; Lean builds. Patch: project files wenzl-criterion/wenzl-criterion.patch.
- On approval: owner-rulings row, issue, merge main, rerun ratchet, KG and preflight, PR.
- Seen, not done: stale comments in SkeinObservationBridge, QIntegerFactorial, HeckeH3Characters, HeckeH3BlockRep, HeckeH3Wedderburn; quantum-observable-universe-exists.lean equates WenzlGeneric over a ring with semisimplicity (needs units).

2026-12-28: owner approved (15:53Z). PR 21313 ready, checks green on 658fbbb9cff, with the merge manager. Close when it merges.

2026-12-28: PR 21313 merged (d1e78d6eae5). Done.
