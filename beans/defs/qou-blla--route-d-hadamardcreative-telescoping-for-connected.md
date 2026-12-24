---
# qou-blla
$schema: bean/1.0.0
title: 'ROUTE D: Hadamard/creative-telescoping for connected sum - order <= n1*n2, does NOT cross depth'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-04T20:42:09Z
updated_at: 2026-12-22T23:31:00Z
parent: qou-n4nr
---

ROUTE D of epic qou-2q85. TEMPLATE, NOT AN ANSWER - and its naive form is already EXCLUDED.

EXCLUDED: folio/quantum-observable-universe/lean/QOU/Eightfold/ConnectedSumAnnihilator.lean (6 theorems, sorry-free, lean-direct exit 0) proves the naive map A_{K1} x A_{K2} -> A_{K1#K2} does not exist. Mechanism: the colour shift L is FULLY multiplicative on a pointwise product, L(f*g) = (Lf)(Lg), while M passes to ONE factor, M(f*g) = (Mf)*g. So an L-built operator never sees a tensor product. annihilator_not_monotone: f=1, g=2^n, P=L-1 gives P in A_f but P NOT in A_{f*g}, residual nonzero at EVERY colour.

WHAT SURVIVES: the Hadamard-product / creative-telescoping closure property - the pointwise product of two holonomic sequences is holonomic, with an annihilator of order at most n1*n2. That is a construction on OPERATORS, not a map of ideals, and it raises the ORDER multiplicatively.

WHY IT IS ONLY A TEMPLATE: order is not depth. Creative telescoping operates at fixed transcendence depth - it manipulates the recurrence, not the polylogarithm weight. So this route does NOT cross depth 0 -> 2 and cannot on its own bridge the gap of epic qou-2q85. Its value is as the worked example of an order-raising construction, to be copied by whatever does cross depth.

CAUTION FOR THE NEXT AGENT: 'Hadamard' matches 24 beans in this tracker and NONE of them are this - they are all HadamardFactorization, the entire-function factorization theorem. Different Hadamard. Do not read those as prior work.

- **Round 55 Progress (`2026-11-16T21:09:27Z`)**: Opened [`litlfred/qou#8202`](https://github.com/litlfred/qou/pull/8202) (`61d4706edbc97c195108082e38b072c982ba2984`, Commit 1 `842a8da69cdb997861cc48f6f16593cc33e1e707`). Keeping bean at `status: in-progress` pending owner review.

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change; template only, naive form excluded (`ConnectedSumAnnihilator.lean`). The latest note above points at batch PR #8202, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** APPLIES as recorded (route D is a template; order ≤ n1·n2 does not cross depth). No premise retired.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T21:53:40Z_ — Claimed by visc-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Proved in Lean on a local branch (db347b427e; patch `open-conjectures-lane/hadamard-connected-sum.patch` in the project files), not yet in a pull request: it waits for an owner card.

- `HadamardRecurrence.exists_recurrence_mul` (lean/MathlibExt/HadamardRecurrence.lean): over a commutative domain, recurrences of orders m and n with nonzero leading coefficients give a nontrivial recurrence of order at most m n for the product.
- `ConnectedSumRecurrence.isQHolonomic_mul_order` (lean/QOU/BraidsAndKnots/ConnectedSumRecurrence.lean): the same for `QDiffOp` and `IsQHolonomic`, for q != 0 in a domain.

Standard axioms only; ratchets clean; KG check passes. Not proved here: multiplicativity of the coloured Jones sequence under connected sum, which is cited.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done: on main through PR #17739 (merged 2026-12-22 23:27 UTC, issue #17669, DR-1916).
