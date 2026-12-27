---
# qou-sw44
$schema: bean/1.0.0
title: 'Quantum Schur-Weyl duality in the form of Crampe-Poulain d Andecy Theorem 4.4, in one Lean theorem'
status: completed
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

## Progress
2026-12-27: proved on `claude/schur-weyl-theorem-4-4` (local; patch 0005 in the project files under cited-results/patches), base 852ce5edec. `QOU.SchurWeyl.UniformDuality.quantum_schur_weyl_uniform` states the theorem over a commutative ring in which 1 + q^2 + ... + q^(2(k-1)) is a unit for k <= n, so q^2 = 1 is allowed; `quantum_schur_weyl_isField` is the form of the source. Axioms: propext, Classical.choice, Quot.sound. The cited-result audit reports `proved` on the branch. KG-UPDATE pass, 16 ratchets clean, paper-preflight pass, deletion guard and duplicate names clean. Owner card 2026-12-27 00:45Z: open it, merge when checks pass. PR #20314.

2026-12-27: PR #20314 merged 2026-12-27T02:13:43Z as 988d969796; the audit lists the claim as proved. Closed.
