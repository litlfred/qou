---
# qou-swr1
$schema: bean/1.0.0
title: Quantum Schur-Weyl duality for U_q(gl_d) over a commutative ring
status: completed
type: task
priority: normal
tags:
    - lean
    - commutative-ring
created_at: 2026-12-24T01:54:34Z
updated_at: 2026-12-26T16:07:48Z
parent: qou-lpep
---

Thread "Clear stalled milestone items, part 2" (https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek). Issue #18657, PR #18658 (Lean only), head 906545d733.

PROVED over any commutative ring in which q and the 1 - q^m, m != 0, are units: the images of U_q(gl_d) and H_n(q) on tensor powers are each other's commutants (DualityRing.uImage_eq_centralizer, range_eq_centralizer); the Hecke image is free of rank the sum of (f^lambda)^2 over at most d rows; ranks 6 and 23 for d = 3 on three and four strands (WebSpaceDimensions).

LEFT: the paper remark rem:kuperberg-a2-web-space-dimension-readings still cites the duality (paper text, needs an owner card). Kuperberg's basis theorem for non-elliptic webs is not proved.

2026-12-24: PR 18658 MERGED; paper text is PR 18769.

2026-12-26: paper text PR 18769 MERGED (2026-12-24T13:11Z); Lean on main since PR 18658. The remark now proves the duality instead of citing it. Kuperberg's basis theorem stays on qou-hysr. Closed.
