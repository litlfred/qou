---
# qou-brdt
$schema: bean/1.0.0
title: "5_2 branch data and reflection sum for the actual dilogarithm"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T21:15:00Z
updated_at: 2026-12-27T23:40:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). `prop:five-two-branch-data-reflection-sum`: the reflection identity is a hypothesis on an abstract function and only the existence of the branch integers is proved. New: the integers are +1, -1, 0, and the sum holds for the continued dilogarithm.

## Done when
- [x] Lean.
- [ ] Page; second reading (signed 2026-12-27); owner card.

2026-12-27: `QOU.QBeta.FiveTwoComplexPentagon.branch_data_and_reflection_sum`; head 24ffd058641fbb50d5281613cfba6a78cd4c8ac2 on claude/project-thread-g0novz.
Issue #21019.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 24ffd05864: statement, proof, closing remarks, the changed sentence of the section intro, and the Lean theorem, which states all three items for the integral that the page calls Li. Recompiled from source; axioms propext, Classical.choice, Quot.sound. **Signed, no condition.**

1. **Item 1: right.** Sum 2 - t and product 1/t of the other two roots, discriminant below 0; (1-y)^3 - y^2 is minus the cubic.
2. **Item 2, the window: right.** Re(1 - a) = t/2 > 0 and Im(1 - a) < 0, so 2 arg a - 3 arg(1 - a) lies strictly between 0 and 7π/2 < 4π, and only 2π is left. Numerically the integers are +1, -1, 0.
3. **Item 3, the domain: right.** Li(y) is analytic off [1, ∞), Li(1-y) off (-∞, 0], and the logarithms off both; the complement of the two rays is connected and contains the roots. The two sides of the sum agree numerically to 30 digits.
4. **Closing remarks: right.** (2πi/3)(log a - log ā) = -(4π/3) arg a; |a|² = 1/t > 1. In Garoufalidis, Gu and Mariño (arXiv 2012.00062v4) the critical points for 5_2 satisfy y² = (1-y)(1-xy)(1-x^{-1}y), which is y² = (1-y)³ at x = 1.

Suggestion, not a condition: write "at x = 1" (that is u = 0) in the last sentence, because the cited equation has the parameter x.

2026-12-27: second reading signed at 24ffd05864, no condition.

2026-12-27: opened as PR #21023 (owner card 21:39Z), head 8516f5f107eec00a107aa49d15c10b66159bd321; only "at x = 1" and the index changed since the reading.

## Merged

PR #21023, merged 2026-12-27.
