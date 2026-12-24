---
# qou-6fmd
$schema: bean/1.0.0
title: 'Vacuum ring contains a unit square root of q (conj:vacuum-ring-sqrt-q)'
status: completed
type: task
priority: normal
created_at: 2026-12-12T13:51:15Z
updated_at: 2026-12-24T00:52:22Z
parent: b9cj
---

Tracks the conjecture block quantum-universes/vacuum-ring-sqrt-q (Lean class VacuumRingSqrtQ, no instance). Proves, refutes or supersedes: a derivation of u with u*u = q from the categorical axioms of End(unit), or a counterexample category. Needed by ChainSymbolPremise in KinematicInertiaEquivalence.lean (PR 13827, issue 13826). Owner 2026-12-12: inertia equivalence recorded as a negative at U-1, offset exactly u.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-22 — claimed (milestone drain round 4, lane B2; thread "Prove the Wulff stiffness limit", https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measuring on current main.

## 2026-12-22 — formalised (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Branch claude/vacuum-ring-sqrt-q-2026-12-22 @ 983dea45c1, lean/QOU/Observations/VacuumRingSqrtQCriterion.lean, sorry-free, axioms propext/choice/Quot.sound: (1+q)^2 = (δ+2)q; unit square root of δ+2 or δ−2 gives u; converse over a domain with 1, q independent; Kauffman δ±2 = −(A∓A^{-1})^2; at A = 2 over ℚ the aether ring has no u (`not_vacuumRingSqrtQ_at_A_two`). Owner card posted (PR and narrow / PR and mark refuted / leave). No PR until the tap.


## 2026-12-22 — PR opened (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
PR #17193 (issue #17190), owner card "PR and narrow the conjecture"; restated over AetherExt K δ per owner 10:59Z. Awaiting merge.


## 2026-12-22 — completed (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
PR #17193 merged to main on 2026-12-22 (GitHub pull_request.closed, outcome merged), with the owner's "Merge both".

## 2026-12-23T16:20:33Z — claimed again: proof found (thread "Complete the universe chapter, blocks A–M", https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW)
Issue #18447, branch claude/half-twist-root (on top of claude/algebraic-podles, #18417). The cup slides past a third strand, so a braiding r c_q on a rank-two fibre with a cup and a cap has r^2 q = 1, and u = rq is a unit with u^2 = q. Lean: MathlibExt/QuantumSL2/HalfTwist.lean, no sorry. The loop value is -(q + 1/q), so the condition holds for d = -delta. The pull request waits for the owner's card.

## 2026-12-23T16:38:15Z — ready, waits for the owner's card
Branch claude/half-twist-root @ 61c3495e1b: thm:vacuum-ring-sqrt-q and thm:fundamental-object-simple, read independently, all merge checks pass. The braiding r c_q is a hypothesis, not a consequence of the axioms: the existence witness (V a sum of two weight lines, loop value -2) lacks it.

2026-12-24: closed. The conjecture is now thm:vacuum-ring-sqrt-q on main with Lean vacuum_ring_square_root (MathlibExt/QuantumSL2/HalfTwist.lean), under the stated hypothesis that the braiding is r c_q in a basis.
