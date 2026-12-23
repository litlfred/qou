---
$schema: bean/1.0.0
title: 'Goncharov-Kenyon 2013, Prop. 4.9: the quantum spider move preserves the quantum Hamiltonians and Casimirs'
status: in-progress
type: task
priority: high
created_at: 2026-12-23T02:45:00Z
updated_at: 2026-12-23T02:55:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Library claim arxiv-1107.5588v2#proposition:4.9 was cited with no Lean. Claimed by thread "Prove all temporarily approved results".

## Proved, not merged (2026-12-23)
`MathlibExt/Cluster/QuantumMutation.lean`, `QuantumSpiderMove.lean` (`quantum_hamiltonian_eq`, `quantum_hamiltonian_conj`), `QuantumSpiderExample.lean`, on branch claude/project-thread-u2h2qw, commit d8f479bc0f. Any commutative ring, any outside graph, any realisation of the quantum torus in which the factors 1 + q^(2i+1) X_W are units.
The graph enters through the classes of its edges and their pairing with the central face (`IsLocal`, `VectorMutation`); these are hypotheses, checked in an example, and not derived from a surface graph.
This bean closes when the PR merges (same PR as qou-klsh).
