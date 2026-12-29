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

**Rulings (owner's taps).** "Each fundamental strand", 2026-12-29T18:17:00Z: N1 speaks about each fundamental strand `Y`, `Ad(Y) = ker(ev)`. "Keep it", 18:18:45Z: also though the weight model of `prop:quantum-observable-universe-exists` then fails N1. The pages are written on `claude/strands-of-degree-k-2026-12-29`, not here.

**Done in Lean.** `MathlibExt/HiddenCharge.lean` on branch `claude/model-v-w-l-2026-12-29`: `noHiddenCharge_iff`, `noHiddenCharge_of_scalars`, `stateOfLine_spec`, `stateOfLine_ne_unit`. PR #21576, opened on the owner's tap of 18:23:48Z. The same tap pauses the open items below until the owner says continue.

**Open.**
1. Lean: product of Hopf algebras with crossing and time, and the lines.
2. Lean: crossing form of `O_q(SL_3)`.
3. Lean: a model of `MathlibExt.StrandsSplit.SplitStrands` with N0, N2, W2, W3 for its strands. The cheapest real check.
4. Lean: universal frame and duals for the product.
5. Lean: integral and complete reducibility for `O_q(SL_3)` (W1, "every object" in S0). Large. Start from PR #21480 (Haar state of SU_q(3)).
