---
# qou-tcl6
$schema: bean/1.0.0
title: 'HH2 of TL_n at roots of unity beyond delta^2 = 1 and n = 3, 4'
status: in-progress
type: task
priority: normal
tags:
    - lean
created_at: 2026-12-22T16:29:52Z
updated_at: 2026-12-25T15:40:00Z
parent: qou-tcl0
---

Follow-up of qou-tcl5, which is complete for generic q (every [k] a unit: HH1 = HH2 = 0, any bimodule).

On main, non-vanishing at roots of unity: TL_2 at delta = 0 (`KaroubiTLRigidity.tl2_zero_hh2_ne_zero`) and TL_3, TL_4 at delta^2 = 1 (`TLRootOfUnityHH2.tl3_hh2_ne_zero`, `tl4_hh2_ne_zero`).

Open:
1. delta^2 = 1 and n >= 5 strands. Marin-Wagner, arXiv:1403.4021 section 6.5, gives a non-split square-zero extension of TL_n(+-1); the Lean needs that algebra with a basis.
2. Other roots of unity: no statement held yet. Literature first.

Done when: (1) is a Lean theorem or a cited block, and (2) has a statement with a source or a conjecture block.

## Claim 2026-12-25
Part 2 (other roots of unity) claimed by thread "Decide whether T3 is a line or a state" (QOU project). Part 1 (n >= 5 at delta = +-1) is left to the thread working issue #16003.
