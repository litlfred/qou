---
# qou-s8gi
$schema: bean/1.0.0
title: 'Takata A-polynomial for twist knots (0401068v1): A-poly from Masbaum recurrences — bridge to geometric rho_inf face'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-18T22:17:25Z
updated_at: 2026-12-22T23:28:00Z
parent: c7vs
---


## Fresh-look gap-feed (2026-07-19, see qou-do3a)
Takata gives the EXPLICIT twist-knot recursion → A-polynomial (5₂ order-3, 6₁ order-4) via qMultisum on Masbaum's summand. Template for deriving the binding kernel R(q,x) depth (qou-6poy) and the q_0←A-polynomial Subgoal-2 geometric route. The 2→3 order jump = the bar-odd (chiral) locus.

## Round 72 Progress (`litlfred/qou#8252`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/FigureEightAPolyPeriodAndTakataHolonomicBrick.lean` (`takata_twist_knot_recurrence_order_jump_and_chiral_defect`)
- **Summary**: Proved Takata twist-knot recurrence order jump `r(1) = 2 -> r(2) = 3`, unit step `r(p + 1) - r(p) = 1`, and cubic chiral reciprocity defect factorization `(c2 - c1) * L * (L - 1) != 0`.
- **80-dps Probe & Witness**: `computations/probes/figure_eight_a_poly_period_and_takata_holonomic_brick_probe.py` -> `computations/probes/figure-eight-a-poly-period-and-takata-holonomic-brick.witness.json` (`scriptCommitSha: 5c4e30462ed53f77f251c4ddf47409b4459308ef`, PR head `f6277d470f462db4f8fd3f013f12ae4b9781d94b`)
- **PR**: https://github.com/litlfred/qou/pull/8252 (`status: in-progress` pending merge)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The latest note above points at batch PR #8252, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: RESCOPE.** RESCOPE. Drop the "q₀ ← A-polynomial Subgoal-2 geometric route" half (forever-gated 2026-08-02). The twist-knot recurrence orders (Takata: 5₂ order 3, 6₁ order 4) are formal mathematics and APPLY. The "binding kernel R(q,x)" consumer (qou-6poy) should be re-checked against Ruling A before any binding claim is drawn from it.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T18:48:34Z_ — Claimed by dilog-ready — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

6_1 recursion PROVED in Lean over every commutative ring (BraidKnotOctonion/AJSixOneAnnihilation.lean: coloredJones61_recursion, order 4, every invertible q, every colour; sixOne_specializes: q=1 gives the A-polynomial of 6_1, recomputed from the knot group in computations/probes/six_one_recursion). 5_2 was already on main. Patch: /mnt/project-files/open-conjectures-lane/six-one-recursion.patch. Awaits the owner's card, issue #17575.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved one PR with both results (issue #17575), 2026-12-22 20:15Z; opens after the two PRs before it on the same branch.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17702 opened.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done: the order-4 q-recursion of the coloured Jones tower of 6_1 is on main (PR #17702, merged 2026-12-22 23:26 UTC, issue #17575, DR-1914).
