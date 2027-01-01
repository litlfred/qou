---
# qou-s3lw
$schema: bean/1.0.0
title: 'GAP: depth correspondence soft sharpness beyond depth 2 (prop:b1-soft-sharpness-theorem)'
status: todo
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:44Z
updated_at: 2026-12-27T23:31:11Z
parent: qou-uisz
---

prop:b1-soft-sharpness-theorem now proves only D(z_K) != 0 for non-real z_K (n=2) and Borel rank >= 1. Open: (a) D_n(z_K) != 0 for n >= 3; (b) a non-zero regulator value is not a period of depth <= n-1 (period-conjecture type). Also re-check prop:b1-figure-8-row-theorem, whose 'generates [Vol(4_1)] in P_2/P_1' needs Vol(4_1) not in P_1, a transcendence statement not supplied by the restated proposition.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 17:42Z claimed: part (a) and the figure-8 row re-check
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD). Part (b) is of period-conjecture type and stays open.

## 2026-12-27T18:02Z
(a) Proved in Lean, not pushed (bundle /mnt/project-files/bloch-group-drafts/polylog-sign/draft.bundle): `Polylog.polylog_sign`, new prop:single-valued-polylog-sign. Even n: D_n(z) != 0 exactly for z not real. Odd n >= 3: on the unit circle exactly one zero in (0, pi), in [arccos(1/4), pi/2), so D_n != 0 at zeta_6, zeta_5, i; for other shapes at odd n the question is open and false for some non-real z. Owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqgPSmDYchkgrZdT6VN3bpyHK. Figure-8 re-check: prop:b1-figure-8-row-theorem was restated on 2026-12-22 (bean qou-me6g) and claims only the trace evaluation and its limit; the period-class reading is rem:b1-figure-8-row-depth-reading, conditional on the depth-2 identification. (b) stays open (period-conjecture type).

## 2026-12-27T20:44Z
Part (a) merged in litlfred/qou#20985 (04f0ec68b7): prop:single-valued-polylog-sign. The figure-8 re-check needs no change. Still open: odd n >= 3 at shapes that are not roots of unity, the identification of the depth-n component with D_n for n >= 3, and part (b), of period-conjecture type. No session is working on this bean now.



## 2026-12-27 22:35Z claimed: the rest of part (a)
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD): identify the depth-n component with D_n for n ≥ 3.

2026-12-27: part (a), rest, is proved: `prop:depth-n-polylog-limit` (Lean `DepthNPolylogLimit.depth_n_polylog_limit`), PR #21071, issue #21070, opened after the owner's card tap 23:14Z. For every n >= 2 the corrected q-polylogarithm of weight n tends to D_n, and D_n is the only choice modulo products. Still open: part (b), that the values are not periods of smaller depth (period-conjecture type), and odd n at general non-real points, where D_n has zeros.



## 2026-12-27 23:31Z
The rest of part (a) is proved in Lean for every n ≥ 2: the corrected q-polylogarithm of weight n tends to D_n, and D_n is the only choice modulo products. It is in litlfred/qou#21071, approved by the owner and with the merge thread. Still open: part (b), of period-conjecture type, and odd n at general non-real points, where D_n has zeros. Claim released.
