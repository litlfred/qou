---
# qou-wsqv
$schema: bean/1.0.0
title: 'Prove or refute existence of the universal categorical connection in a braided abelian setting'
status: completed
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/quantum-universes/categorical-connection-exists-braided (conjecture). prop:categorical-connection-exists is now proved for commutative algebras via Kähler differentials (exists_kaehler_universal). The braided, non-commutative statement is the conjecture. prop:categorical-connection-unique uses the narrowed proposition for non-emptiness; check it still reads correctly.

## Done when

Proof (Lean) or counterexample for the braided statement; conjecture status updated.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Triage: believed true (universal calculus Omega^1 = ker mu in an abelian monoidal category with exact tensor; braiding not needed). Route: Mathlib Mon_/Bimod plus kernels. Est. 1-2 days. prop:categorical-connection-unique now states non-emptiness as commutative / conditional.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## Fill-lean 2026-12-18 (qou PR #15480, branch claude/fill-lean-W1-2026-12-11)

Proved: the universal calculus Omega^1 = ker mu gives the universal categorical connection; prop:categorical-connection-unique now refs it (derivation_affine). Independent review R8 pass. Completed when #15480 merges.
