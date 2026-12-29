---
# qou-vwl3
title: 'One model with V, W and L: the axioms are consistent'
status: in-progress
type: task
priority: high
tags:
    - axioms
created_at: 2026-12-29T18:20:00Z
updated_at: 2026-12-29T18:20:00Z
parent: qou-x2v3
---

**Asked by** the owner, "Both A and B", 2026-12-29T18:05:47Z.

**Done (by hand, not in Lean).** All comodules of `O_q(SU(2)) ⊗ O_q(SU(3)) ⊗ Q[z, 1/z]` at `q = 64`, with charges `m`, `n` crossing by `2^(mn)`, satisfy Time, Frame, N0, N2, W0 to W3, S0, S1 and S2. N1 depends on its reading.

**Blocked on the owner.** `def:quantum-observable-universe` does not say which part of `ker ε` the reduced adjoint of N1 is. With a universal frame and S0, the line `L` always gives a non-zero invariant state in `ker ε`. So N1 read as "all generators" contradicts S0. A decision card is out; no page is changed.

**Open, after the ruling.**
1. Lean: product of Hopf algebras with crossing and time, and the lines.
2. Lean: crossing form of `O_q(SL_3)`.
3. Lean: a model of `MathlibExt.StrandsSplit.SplitStrands` with N0, N2, W2, W3 for its strands. The cheapest real check.
4. Lean: universal frame and duals for the product.
5. Lean: integral and complete reducibility for `O_q(SL_3)` (W1, "every object" in S0). Large.
