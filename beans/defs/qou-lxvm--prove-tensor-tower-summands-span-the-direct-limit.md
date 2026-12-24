---
# qou-lxvm
$schema: bean/1.0.0
title: 'Prove or refute that the tensor-tower summands span the physical state space (conj:knot-eigenbasis-spanning)'
status: completed
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T05:06:06Z
updated_at: 2026-12-22T23:20:24Z
---

Split from prop:knot-eigenbasis-complete item 3 on owner card 2026-12-11, verbatim: "Cite item 1, conj 2–3 (Recommended)". Claim: the blocks labelled by two-row partitions span V_phys = lim V^{⊗n} along x ↦ x ⊗ v₀ by finite sums; the argument uses the branching rule along H_n ⊂ H_{n+1}.

## Done when

Proved in Lean from the decomposition (bean qou-vaxh) and the branching rule, or refuted and retired with the owner's consent.

## 2026-12-22
Once the decomposition of bean qou-vaxh (lane 2, branch lane2-markov-weights) is on main, this is a direct-limit argument: every vector of V_phys comes from some V^{⊗n}. Best done on top of that branch.

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)", built on lane 2's branch.

## 2026-12-22 proved
`QOU.SchurWeyl.TensorTower.tensor_tower_spans` (`BraidKnotOctonion/TensorTowerLimit.lean`), any field, q ≠ 0 not a root of unity, standard axioms, no sorry. Patch on top of lane 2's `lane2-next`: `/mnt/project-files/milestone-drain-2026-12-22/lane1-tensor-tower-span.patch` (Lean, statement as a proposition, narrative proof, intro sentence, base-ring exception entry). Next: owner card, then a PR once lane 2's Schur–Weyl files are on main.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17719 (thread "Work the backlog, lane 1 of 3 (evening)").
