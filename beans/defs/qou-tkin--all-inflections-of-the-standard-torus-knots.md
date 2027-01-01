---
# qou-tkin
$schema: bean/1.0.0
title: "All inflections of the standard torus knots, and the differentiation behind them"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T12:27:00Z
updated_at: 2026-12-27T12:27:00Z
parent: qou-5vkl
targets:
    - 'rem:frenet-framing-is-not-an-invariant'
---

The remark says that the t = π/q inflections are the only ones in the family is observed, not proved, and that the differentiation is a symbolic computation outside the proved algebra. Prove both, for T(p, q) and every 0 < r < 1. Issue #20704.

## Done when

- Lean without `sorry`, the scope sentences replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27, on condition of the one text correction below.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 91a892a04d: the page, its proof, the Lean file and the changed scope sentence of `frenet-framing-is-not-an-invariant`. The Lean file and the one project file it imports were compiled again by the reader: no error, no `sorry`, only the standard axioms. All coefficients of γ', γ'' and γ' × γ'' were derived again by hand and agree, and so does the case p = 2, t = π/q with the formula in the older remark. The Lean statements say what items 1, 2 and the first sentence of item 3 say.

Signed on condition of one correction.

1. Item 3, last sentence: "exactly q in one period". The statement allows p and q with a common factor g > 1. Then the period of γ is 2π/g and one period holds q/g such points. Write "exactly q for 0 ≤ t < 2π, at t = (2k+1)π/q with 0 ≤ k < q". For coprime p and q this is one period.

Advice, not conditions:
- The last line of the page: say that the four values are only assumed to satisfy c² + s² = 1 and C² + S² = 1, and that a product of two positive elements is positive in the ring, as the Lean assumes.
- The author note says that the q parameters are known in Lean to have cosine −1 and to be different. That they are the only ones in 0 ≤ t < 2π is not in Lean; it is elementary, and the note could say so.
