---
# qou-st7m
$schema: bean/1.0.0
title: 'Super time: the q-deformed operator, the price of a crossing, more strands (rem:super-time-open)'
status: todo
type: task
priority: normal
tags:
    - least-action
    - dirac
    - time
created_at: 2026-12-28T17:35:00Z
updated_at: 2026-12-28T19:55:36Z
parent: b9cj
targets:
    - 'def:super-time'
    - 'rem:super-time-open'
---

Issue #21355. Owner card 2026-12-28 17:13Z, "Definition, results and Lean".

Proved (branch claude/project-thread-xf5u5g): D² = Casimir + 1 for sl2 with the constant forced; the generator of a meeting is the anticommutator of two Dirac symbols; action = crossings − 2 for three-strand words in σ0, σ1⁻¹ with at least two inverse letters; a price per crossing gives the order "crossings, then action"; a stationary Dirac operator has least action iff the trace of a² is not negative on the variations.

Open:
1. Whether the square of the q-Kostant operator of thm:woronowicz-3d-kostant-quillen-bismut-spinor acts on the particle alone and depends only on the twist.
2. Where the price of a crossing comes from; the number of active pairs in def:fixed-strand-q-ilp.
3. The crossing count for inverse letters on more than three strands.
4. Higher rank for the meeting formula.

Do not close while any of these is open.

2026-12-28, item 1, partial answer (Lean in the project folder supertime-2026-12-28/QKostantClock.lean, not on main): the block's hypotheses do not relate D₊D₋ to D₋D₊. With q₂⁻¹D₊D₋ − q₂D₋D₊ = 4∂(1 + k), k = 1 − (q₂ − q₂⁻¹)∂, and only then, the two blocks agree after the weights q₂^(±1) are removed, and D² − 1 = 4·(Casimir)·(total weight). A relation linear in ∂ fails on label 2. Open: whether the paper adopts this relation (owner); the Casimir value for every label (checked for labels 0 to 3).

2026-12-28 19:35Z: #21358 merged. Item 1: the owner chose "Add it as a new result" (card, 18:28Z). prop:q-kostant-square-casimir states the square with the relation as a hypothesis, and the Casimir value for every label is proved (QKostantSquare.lean); draft PR #21384. Still open in item 1: deriving the relation from the calculus or the Lagrangian.

2026-12-28 20:00Z, item 1: the relation follows from def:quantum-su2. With k = K⁻¹, ∂ = (1 − K⁻¹)/(q − q⁻¹), e = 2EK⁻¹, f = 2q⁻¹F, the third relation is [E,F] = (K − K⁻¹)/(q − q⁻¹), in both directions (Lean, supertime-2026-12-28/QKostantRelation.lean in the project folder, not on main). Whether to state it in the paper: owner card pending.

2026-12-28 22:00Z, item 1: the owner chose "Add it" for the derivation (19:56Z); it waits for #21384. New: in the universe of thm:comodule-universe no quantum group has to be assumed. With k, X₊, X₋ the actions of the functionals of the paper's fields (comm_rel in q_ns_spin_chain), e = 2X₊, f = 2X₋, (q − q⁻¹)∂ = 1 − k obey both laws and the third relation on every comodule (Lean, supertime-2026-12-28/OqSU2ParticleCalculus.lean in the project folder, not on main). Premises left: a particle is an object of that universe, and q₂ = q. It fails for the model of prop:quantum-observable-universe-exists, whose coaction is trivial. Whether to state it in the paper: owner card pending.

2026-12-28 21:55Z, item 1: the owner chose "Add it" for the comodule result too (21:40Z). Both pages (prop:q-kostant-relation-quantum-group, prop:oq-su2-particle-calculus) are written with Lean; patch in the project folder, supertime-2026-12-28/third-relation-pr.patch, on top of #21384. Next: when #21384 has merged, apply it on main, recheck, open one draft PR.

2027-01-02: both derivations (q-Kostant third relation from the quantum group; every comodule of O_q(SU(2))) are in draft PR #22962, Lean 4.35 verified file by file. #21384 content is on main via #22700. Still open: price of a crossing and active pairs; more than three strands; higher rank.
