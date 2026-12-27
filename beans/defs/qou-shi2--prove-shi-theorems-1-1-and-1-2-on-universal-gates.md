---
# qou-shi2
$schema: bean/1.0.0
title: 'Prove Theorems 1.1 and 1.2 of Shi (quant-ph/0205115) for every real gate, and correct the theorem numbers'
status: completed
type: task
priority: normal
tags:
    - cited-results
    - lean-formalisation
parent: qou-sfms
created_at: 2026-12-27T19:00:00Z
updated_at: 2026-12-27T19:00:00Z
---

Claimed 2026-12-27 by lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

Read in the source (arXiv v2): Theorem 1.1 says that the Toffoli gate and any basis-changing single-qubit real gate are universal; Theorem 1.2 says that CNOT and a real gate T are universal if T^2 does not preserve the computational basis. The Lean files and block notes cite "Shi Thm. 1.2" for Toffoli with Hadamard; that is a case of Theorem 1.1. They cite "Aharonov Thm. 1" for the same result; in quant-ph/0301040 that is Theorem 2, and Theorem 1 is Kitaev's result on controlled-P(i) with Hadamard.

On main: `toffoli_hadamard_universality` (PR 17454) proves the Hadamard case, with a size bound. Missing: every other real gate, and CNOT.

## Done when

Lean theorems state both results for every real gate the source allows, on every number of qubits, with ancilla states; the library holds a referenced entry for both papers; the theorem numbers are right.

2026-12-27: Theorems 1.1 and 1.2 of Shi proved (shi_theorem_1_1, shi_theorem_1_2; axioms propext, Classical.choice, Quot.sound; 34 modules). Library entries arxiv-quant-ph-0205115v2 and arxiv-quant-ph-0301040v1 added; Aharonov Theorem 2 linked to toffoli_hadamard_universality. Theorem numbers and one credit corrected in the block prop:toffoli-hadamard-universality. Local branch claude/cited-results-shi-universal, patch in the project files (cited-results/shi-universal). Waits for the owner's card.

2026-12-27T20:00Z: owner card tapped, PR 20992 open (head 01d156369c, DR-3401), handed to the merge steward.

2026-12-27: done. PR 20992 (head 01d156369c, DR-3401) merged to main at 20:43Z as 6523b42016; the tagged proofs of Shi, Theorems 1.1 and 1.2, and the corrected theorem numbers are on main.
