---
# qou-tlgn
$schema: bean/1.0.0
title: 'Open: rad(jimboTrace) = θ(ker π) on H_{n+1} iff [k]_q ≠ 0 for 3 ≤ k ≤ n + 2 (general n)'
status: completed
type: task
priority: low
created_at: 2026-11-27T18:35:00Z
updated_at: 2026-12-14T23:45:44Z
parent: qou-0cyu
---

Open conjecture in this corpus (literature: Jones 1983; Goodman–de la Harpe–Jones; Wenzl 1988). Rule 13a: do not close on partial progress.

**Proved so far:**
- generic q (NotRootOfUnity, CharZero): `TLKernelEquality.mem_tlKernelPulled_iff` (#9488);
- n = 2 exactly: `TLKernelThresholdThree.rad_eq_tlKernel_iff` (#9535), with failures at [3] = 0 and [4] = 0 and the witness [3]·JW₃.

**Needed for general n:** Jones–Wenzl recursion in TL with tr(JW_m) = [m+1]/[2]^m, or the TL Gram determinant for the Markov trace. The n = 2 method (an explicit Gram matrix on the Catalan basis) does not scale by hand.

Carl was offered this on a card (2026-11-27). Recommended: record it, do not pursue now.

## 2026-12-14 — reconciled: completed (milestone drain wave 2, batch B, qou-sfms)
Verified on main @ bef0c2941dd. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
Done on main: `BraidKnotOctonion/TLKernelThreshold.lean` (PR #9668) proves `rad_eq_tlKernel_iff` for every n: rad(jimboTrace) = θ(ker π) on H_{n+1} iff [k]_q ≠ 0 for 3 ≤ k ≤ n + 2 (q ≠ 0, q² + 1 ≠ 0), via `TemperleyLiebMarkov.nondegenerate_iff`; 0 sorry. The n = 2 case is re-derived as `rad_eq_tlKernel_iff_two`.
