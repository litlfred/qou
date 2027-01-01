---
# qou-dg10
$schema: bean/1.0.0
title: 'Cited result in Lean: Dimofte and Garoufalidis 1202.6268, Remark 1.10 (the n-loop invariants lie in tau^(3-3n) Q[z, z prime, z double prime])'
status: completed
type: task
priority: normal
created_at: 2026-12-27T18:30:00Z
updated_at: 2026-12-27T20:40:00Z
---

Lane R5-N1 of the stabilization milestone (issue #17388). Claim `arxiv-1202.6268v2#remark:1.10`, cited in `one-loop-prefactor-provenance-context.md` and `vol41-perturbative-tower-no-transcendence.md`, rung not-extracted.

**Plan.** Over any commutative Q-algebra. Define the formal Gaussian integration by <1> = 1 and integration by parts, prove that it exists and is unique, and define S_n by Definition 1.9 of the source. Instead of counting edges of Feynman diagrams, count degrees: the coefficient of hbar^(m/2) in the integrand has x-degree at most 3m and of the parity of m. Contracting with H^(-1) then costs at most 3n factors of det H for hbar^n, and tau is det H times a unit of Q[z, z prime, z double prime].

**Done when.** The theorem is on main with a claim record, and the audit reports it as proved.

2026-12-27: proved, `OneLoop.dimofte_garoufalidis_remark_1_10` (axioms propext, Classical.choice, Quot.sound), over any commutative ring that contains Q, with det B not 0 and tau invertible. The definitions give the source's values for the figure-eight knot in exact arithmetic: S_2 = 11 i/(72 sqrt 3), S_3 = -1/54. The audit reports the claim as proved. Patch in the project files under cited-results/dimofte-1-10; repository checks running.

2026-12-27: the same branch links the proof of Garoufalidis and Yoon, Theorem 1.1 (`Word.exists_hasInvTorsion_solution`, standard triangulation) to its source as partial. Missing there: the theorem of Kalelkar, Schleimer and Segerman (arXiv 2405.03539).

2026-12-27: owner card tap 19:32:51Z, "Open it, merge when checks pass" (DR-3399). PR 20975 opened, head bbe7624d07, handed to the merge steward. Close on merge.

2026-12-27: done. PR 20975 (head bbe7624d07, DR-3399) merged to main at 20:16Z as 9c853e6c8e; the tagged theorem for Dimofte and Garoufalidis, Remark 1.10, is on main.
