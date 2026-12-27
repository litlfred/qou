---
# qou-dlzr
$schema: bean/1.0.0
title: "prop:descended-level-zero in Lean: the regularised colour sums vanish at every jet level, for knots and links"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T19:51:48Z
updated_at: 2026-12-27T23:40:00Z
---

The Lean reference of `prop:descended-level-zero` proves only the pairing identity (even sums regularise to -f(0)/2). The page treats A and A ⊗ A; level n needs the tensor power 2^n, and "each component of a link is treated the same way" is not argued. Claimed by the thread "Prove cited information and knot results in Lean" (R5-N7).

Plan: the regularisation as a linear functional on Laurent polynomials in x = q^{N/2}; the channel sum of any tensor power keeps the term odd; so [N] times it is even and vanishes at N = 0. For knots the coefficients are those of `habiro_theorem`; for a component of a link, with the other colours fixed, Newton interpolation gives the expansion over a ring where 1 - q^{m/2} is invertible for m != 0.

## Done when
- [x] Lean.
- [ ] Page (written); second reading (signed 2026-12-27, on one condition); owner card.

2026-12-27: `habiro_transients` compiled, standard axioms. Head 61a6205564 on claude/project-thread-g0novz, issue #20989, stacked on PR #20990. Finding on the page: in this evaluation both sides of the display are 0, for every function of the colour. Card and second reading asked.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 61a6205564: statement, proof, both Lean files, and the blocks the proof rests on. `habiro_transients` recompiled from source; axioms propext, Classical.choice, Quot.sound. A separate exact-arithmetic check (k = 0..3, N = 1..5, five choices of the M_i with up to three factors) agrees with the channel rule, N < M included, and every regularised term is 0.

1. **Character of A_n: right.** Multiplication is split, so A_{n+1} = A_n + ker(A_n ⊗ A_n → A_n) has the character of A_n ⊗ A_n, and induction gives A^{⊗ 2^n}. This is formal for the infinite A. The transient has no regularised sum of its own on the page: its value is the difference of two regularised levels.
2. **Channel sum for N < M: right.** The additional j run from M-N-1 down to -(M-N-1) and cancel for an odd function.
3. **The new paragraph: true, and not too strong.** It could be a little stronger. "Consistent" may be read as evidence; what is shown is 0 = 0, so it says nothing about the display in an evaluation where the base trace is not 0.

**Condition.** `rem:descended-level-zero-commutative-model`, which the proof cites, still speaks of the proposition as a conjecture: it "remains open there", it "fails at the unknot" for commutative A, and "the conjecture holds because every trace vanishes". The two pages now contradict each other on status. The remark should say that the display fails for commutative A with one-sided differentials and a non-zero dimension, and that for the regularised Peter–Weyl algebra it is proved in the stated evaluation, as 0 = 0.

The same remark takes the trace of a closure as Σ_N J_L(N; q) J_L(N; q^{-1}), so V_N^* is braided too; the proposition lets V_N^* enter only as the multiplicity [N]. The two agree for the unknot and differ for a knot. One sentence should say which is used. The result does not depend on it: with both factors braided each term is again a product of two odd functions of N.

Suggestions, not conditions: (a) name in the statement the ring condition (2 and 1 - q^{m/2}, m ≠ 0, invertible), as the proof does; (b) say that the regularised trace of the transient is defined by additivity, as the difference of the levels; (c) `ident:mass-endomorphism-tower` calls its non-zero first term "the base-level regular-representation trace", which is 0 in this evaluation, so a reader needs a word that the two are different evaluations.

**Condition settled, read at 51cc07c68b.** The remark no longer calls the proposition a conjecture, asks for dim G > 0 in the commutative counterexample, and names both traces. The new (k, l) term, [N]P_k(N) times [N]P_l(N), is right: it is even, vanishes at N = 0 and regularises to 0; the author note says that Lean covers only the version with the multiplicity [N]. The three additions to the statement (ring condition, transient as difference of levels, 0 = 0) are right. The Lean files are unchanged since the signed head. No condition is open.

2026-12-27: reader's condition settled at 51cc07c68b (commutative-model remark). Card renewed with the remark on it; waits for the owner.

2026-12-27 21:05Z: owner approved on a card; PR 21005, checks running.

## Merged

PR #21005, merged 2026-12-27.
