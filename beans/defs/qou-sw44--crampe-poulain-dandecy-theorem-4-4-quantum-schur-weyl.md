---
# qou-sw44
$schema: bean/1.0.0
title: 'Quantum Schur-Weyl duality in the form of Crampe-Poulain d Andecy Theorem 4.4, in one Lean theorem'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T00:20:00Z
updated_at: 2026-12-27T00:20:00Z
parent: qou-nalu
---

Cited result `arxiv-2001.11372v1#theorem:4.4`, cited by `prop:sm-colour-schur-weyl-commutant`. Main already has the double commutant and the decomposition (`QuantumGL.quantum_schur_weyl_duality`), the highest weight (`mult_highestWeight`) and the simple Hecke modules in characteristic 0. No theorem states the cited result as a whole, and none carries its claim id.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when
- [ ] One theorem states Theorem 4.4 (the image of H_n(q) is the centraliser of U_q(gl_N); the decomposition over partitions with at most N rows; L_lambda irreducible of highest weight lambda; V_lambda irreducible and pairwise non-isomorphic), with no `sorry` and no new axioms.
- [ ] The cited-result audit reports it as proved.
