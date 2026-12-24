---
# qou-6amf
$schema: bean/1.0.0
title: 'Algebraic Podleś: V simple implies End(V⊗V) = R×R for Hopf quotients of O_q(SL2)'
status: completed
type: task
priority: medium
parent: qou-xp08
created_at: 2026-12-14T21:25:00Z
updated_at: 2026-12-24T02:34:54Z
---

Tracks conj:fusion-from-simple-fundamental-object (PR #14406). Prove in Lean, ring-first, over a
field with q² ≠ 1 (or q not a root of unity): for a Hopf quotient H of O_q(SL2) with End_H(V) = k,
End_H(V⊗V) = span{id, e}. Owner card 2026-12-14 "Algebraic lemma we need".

Plan and partial results: docs/audits/2026-12-14-algebraic-podles.md (reduction to End_H(W) = k;
Borel check; q-normaliser collapse at q² ≠ 1; semi-invariant case set up, general P open).
No published algebraic classification exists (arXiv:1912.03113 §8.1 lists it as open).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: the general semi-invariant P in the reduction to End_H(W) = k (docs/audits/2026-12-14-algebraic-podles.md); the Borel case and q² ≠ 1 collapse are done, and no published classification exists.

## 2026-12-23 claimed: thread "Complete the universe chapter, blocks A–M"
Branch claude/algebraic-podles. Proved in Lean, no sorry, over any commutative ring: (a) the algebraic lemma for q, q⁴−1, q⁶−1
units (MathlibExt/QuantumSL2/SquareEnd.lean); (b) the conjecture itself for a braided model, from naturality of the braiding, when
q⁴−1 is not a zero divisor, without assuming V₀ simple (NaturalEnd.lean, BraidedFibre.lean); (c) End(V₀⊗V₀) ≅ R×R
(FusionRule.lean). Remaining: block text, narrative proofs, independent reading, owner card.

## 2026-12-23T16:38:15Z — ready, waits for the owner's card
Branch claude/algebraic-podles @ 534aee2f1a: thm:fusion-from-simple-fundamental-object and thm:quantum-quotient-fusion, read independently, all merge checks pass.

2026-12-24: done. The proof is on main (PR 18528).
