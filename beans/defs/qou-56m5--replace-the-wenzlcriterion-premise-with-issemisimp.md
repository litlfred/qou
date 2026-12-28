---
# qou-56m5
title: Replace the WenzlCriterion premise with isSemisimpleRing_hecke_iff_schur
status: in-progress
type: task
created_at: 2026-12-28T14:01:08Z
updated_at: 2026-12-28T14:01:08Z
parent: qou-5vkl
---

The class WenzlCriterion in MathlibExt/PNeqNpEquivalence.lean (wenzl1988; 2 users, per the inventory script on main) takes its semisimplicity predicate as a free parameter. PR 21282 (qou-ptah) proved isSemisimpleRing_hecke_iff_schur. Replace the premise with that theorem, discharge it in both users, and correct the statement if it differs.

## 2026-12-28 14:01Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).
