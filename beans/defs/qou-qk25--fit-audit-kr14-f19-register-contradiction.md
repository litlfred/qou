---
# qou-qk25
$schema: bean/1.0.0
title: 'Fit audit: k_R = 14 and the F19 retirement are not derived; F2/F19 register contradicts ledger row 26'
status: todo
type: bug
tags:
    - fit-audit
    - quark-mass
    - filed-2026-12-25
created_at: 2026-12-25T14:31:14Z
updated_at: 2026-12-25T14:31:14Z
parent: qou-0uga
---

Audit PR litlfred/qou#19238 (docs/audits/2026-12-25-kr14-and-f19-fit-audit.md). None of #18945, #18966, #19015, #19173, #19194, #19042, #19006 or open #19222 derives k_R = 14 or the (7,14) lock from structure alone. Each needs the evenness lock 2k_4C = k_R (excluded under any gauge reading, since M_4C >= M_{B-L}), a measured bound (E871, Planck/DESI, Super-K, alpha_s), or a largest-rung premise. #19015 picks the rung nearest a corridor from PDG couplings. #19222's "uniqueness" assumes k > 12 from measured bounds. Without evenness the N70 ceiling gives 15 (knife-edge, D_15(q0) = +2.2e-5).

#18966 moved F19's fitted window into F2 and overwrote PR #15476's register text, so ledger row 26 still cites F19 and ACCURACY.md line 427 disagrees with lines 553-554.

To do: restore F2 to Fit (no owner ruling moved it to Open); reinstate F19 or adopt the M_U restatement consistently; retitle #19222 before merge. Changing a named choice needs the owner's own tap.
