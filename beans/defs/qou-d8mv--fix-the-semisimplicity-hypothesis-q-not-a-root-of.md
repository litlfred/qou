---
# qou-d8mv
$schema: bean/1.0.0
title: Fix the semisimplicity hypothesis 'q not a root of unity' to 'q^(2k) − 1 a unit' across the Hecke files
status: completed
type: task
priority: normal
created_at: 2026-12-28T17:00:35Z
updated_at: 2026-12-28T19:22:24Z
parent: qou-5vkl
---

Found by qou-56m5 (PR 21313). quantum-observable-universe-exists.lean takes 'q is not a root of unity' as enough for semisimplicity over a ring; over a ring, q^(2k) − 1 must be a unit. Five Lean files carry outdated comments: SkeinObservationBridge, QIntegerFactorial, HeckeH3Characters, HeckeH3BlockRep and HeckeH3Wedderburn. Check every statement, not just the comments, against isSemisimpleRing_hecke_iff_schur, and correct the hypotheses where needed. If a statement changes, it is a math PR and needs an owner card.

## 2026-12-28 17:01Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

2026-12-28 17:50Z: comments corrected in PR 21343 (waiting to merge). Every statement checked. The existence theorem now needs only a unit q with q^2 != 1 (owner card 17:09Z), the Chern-Simons paragraph is corrected (card 17:26Z), and the finite model M_2(R), which has no invariant Haar integral, is replaced by the group algebra of a dihedral group, proved in Lean as `QOU.GroupAlgebraObservableUniverse.exists_qouModel` (card 17:26Z). Both go into one second PR once 21343 has merged. Follow-on: qou-lv7q.

2026-12-28: everything went in together as PR 21343, merged 19:21Z (2dcef87a7f2). Done. Follow-on: qou-lv7q (todo, unclaimed).



## 2026-12-28 19:22Z: litlfred/qou#21343 merged at 19:21Z
Closed. Follow-on: qou-lv7q.
