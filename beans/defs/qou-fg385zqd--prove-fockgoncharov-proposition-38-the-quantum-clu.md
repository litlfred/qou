---
# qou-fg385zqd
$schema: bean/1.0.0
title: 'Prove Fock–Goncharov Proposition 3.8: the quantum cluster space as a functor'
status: completed
type: task
priority: high
created_at: 2026-12-23T04:12:43Z
updated_at: 2026-12-23T18:55:03Z
---

Issue #17984. Fock–Goncharov, arXiv:math/0311245v7, Proposition 3.8: the quantum mutation maps give a functor from the special cluster modular groupoid to skew fields with involution and positive part.

State 2026-12-23: proved in Lean on the local branch lane2-wave9 (bundle /mnt/project-files/lane2-bundle-2026-12-22/next-pr.bundle, files in /mnt/project-files/lane2-fg38-2026-12-23), `MathlibExt.Cluster.QuantumTorusField.quantumSpace`, no sorry, axioms propext, Classical.choice, Quot.sound. Any index set, any skew-symmetrizable matrix, any field with involution, any unit q with q* = q^-1.

## Done when
- [ ] The statements are read against the paper by another thread
- [ ] The owner has answered a card
- [ ] The pull request is merged


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 19:00Z: completed. `quantumSpace` and `quantumSpace_mutation` are on main (MathlibExt/Cluster/QuantumClusterFunctor.lean, commit 1a8261939f); issue 17984 is closed; owner cards DR-1852/DR-1853.
