---
# qou-mtrc
$schema: bean/1.0.0
title: 'Guess the q-difference recurrence in colour k of the nucleon colour towers; test q-Askey type'
status: in-progress
type: task
priority: normal
parent: qou-mtwr
created_at: 2026-11-30T13:35:00Z
updated_at: 2026-12-31T15:40:00Z
targets:
    - 'rem:colour-tower-ladder'
---

Owner, 2026-11-30, verbatim: "bean for later - (computations/probes/mtower/f6b_link_id_probe.out.txt), not a torus or twist link. Answering the question means guessing the q-difference recurrence from symbolic J_k(q). That is the next research step if you want it." Earlier: "I wonder if we will see recurrence relations in the continued fractions that are similar to to Q Jacobi or Q Bessel".

Task: compute symbolic J_k(q) for the nucleon closures (2-component, ~11-crossing Borromean-core 3-braid closures; not torus or twist links), guess the q-difference recurrence in k (q-holonomic system, Garoufalidis–Lê 2005), and test q-Askey type (little q-Jacobi / q-Bessel). The ladder reading of rem:colour-tower-ladder (currently order 2 only) follows from the derived recurrence. Evidence: f6b_link_id_probe.out.txt, f6b_growth_probe.out.txt (#10489).

## 2026-12-07 — progress recorded (thread "Fix the mass formula", https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)

PR #10870 (merged 2026-12-02) did the q-Askey test: block prop in mtower-nucleon-colour-recurrence-and-jtp.md gives the symbolic J_k for k ≤ 6, a framing-invariant degree-span obstruction (Δ²span = 22 p, 26 n) excluding little q-Jacobi, Hahn–Exton q-Bessel, Hopf and T(2,·) recurrence types, and excludes every scalar order-2 annihilator of z-degree ≤ 145 over K = 450 colours (Lean QOU/MassTheory/MTower/NucleonColourTowerRecurrence.lean). Still open: the actual recurrence (needs ≥ 81 (p) / 93 (n) colours for a held-out guess). Kept todo.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: q-Askey test done (PR #10870): symbolic J_k for k ≤ 6 and a framing-invariant degree-span obstruction (Δ²span 22 p, 26 n) that excludes little q-Jacobi and Hahn–Exton q-Bessel type; Jacobi triple product formalised (ef0d0df727).
Still open: Guessing the q-difference recurrence in k itself (needs J_k beyond k = 6).

## 2026-12-31 — claimed (6j / q-Askey lane, https://claude.ai/code/session_01EucfRpt9tZKHoAX6iuAxzo; swarm item qou-sw31)
Plan: exact arithmetic only; extend symbolic J_k past k = 6, then guess the recurrence in k with held-out colours. A guessed recurrence is reported as a guess until proved.
