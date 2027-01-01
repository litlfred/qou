---
# qou-hgpr
$schema: bean/1.0.0
title: 'Derive or refute conj:higgs-pair-scale (the left-right stage begins where the Higgs self-coupling vanishes)'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - weinberg-angle
    - higgs
created_at: 2026-12-28T04:55:00Z
updated_at: 2026-12-28T19:58:00Z
parent: qou-8lxd
targets:
    - 'conj:higgs-pair-scale'
---

Tracking bean for conj:higgs-pair-scale, issue #20842. Owner card tap 2026-12-28 04:51Z, option "Yes, open a draft PR".

Proved around it: prop:higgs-pair-on-strand-sets, prop:swap-pair-flat-direction. Notes: /mnt/project-files/weak-angle-2026-12-27/scale.md and pair.md.

## Open

- Which reading the Higgs field follows: a set of strands, or a strand with its dual.
- SO(10) and its breaking by a field in the 210. PR 21238 derives the exchange symmetry from this field (prop:colour-free-projector); the field itself is assumed. Whether it is the absolute minimum of a potential is open.
- Why the pair is a boson.
- The heavy partner of the top quark. The top mass is possible without a bidoublet, not predicted (PR 21312, rem:higgs-pair-fermion-masses). The bottom and tau masses fix x/y_t, about 1.33 for the 54 and 1.02 for the 45, as inputs (PR 21339).
- 45 or 54. The strands alone select the 45 (prop:symmetric-square-on-strand-sets), but with one mass and one coupling it fails the bottom and tau masses; one more condensate in a coupling repairs it with a free size (PR 21376, approved, waits for the Lean 4.35 port).

The one-loop corrections to the self-coupling at M_R are in rem:higgs-pair-scale-comparison; the ratio x/y_t in them is free. Paused by the owner 2026-12-28 19:53Z ("Merge, then stop here").

## Done when

The three points of the conjecture are derived, with narrative and Lean; or one of them is refuted; or the owner retires the conjecture to fsh-guts.

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh), coordinator ask 18:00Z. Branch `claude/sm-annex-conjectures-2027-01-01`.

**2027-01-01 20:15Z.** Owner tap 19:55:52Z ("Yes, all twelve"). Done in PR #22606, open and ready. Close this bean when it merges.

**2027-01-01 21:56Z.** PR #22606 merged. Closed.
