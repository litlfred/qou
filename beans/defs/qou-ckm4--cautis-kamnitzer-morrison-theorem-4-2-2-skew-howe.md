---
# qou-ckm4
$schema: bean/1.0.0
title: 'Cautis-Kamnitzer-Morrison Theorem 4.2.2: quantum skew Howe duality (four parts)'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T20:03:51Z
updated_at: 2026-12-24T00:35:00Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

Cited result: arxiv-1210.6437v4#theorem:4.2.2, about the quotient algebra on z_ij with the relations printed before the theorem.

What main already has: `QOU.SkewHowe.quantum_skew_howe_duality` (the decomposition of the q-exterior states, equivariant for all maps that commute with the braids), `quantum_schur_weyl_duality` (away from roots of unity) and the isotypic decomposition in `QuantumGLIsotypic`.

## Done when
- [x] (1), (4): the ordered monomials in z_ij are a basis of the algebra, so it is flat and it is the tensor product of the exterior algebras of the columns.
- [x] (2): the two quantum groups generate each other's commutant in each degree.
- [x] (3): the decomposition over partitions, for the algebra.
- [x] One theorem carries `Cited result: arxiv-1210.6437v4#theorem:4.2.2`, with the weakest hypotheses under which each part holds.

## Closed 2026-12-24

Merged in PR #18541 (merge commit a0ddce3459, 00:17Z). `lean/BraidKnotOctonion/SkewHowe/CautisKamnitzerMorrison.lean` carries `Cited result: arxiv-1210.6437v4#theorem:4.2.2`; axioms propext, Classical.choice, Quot.sound; 14 strangler ratchets clean on the PR head. The q = 1 limit and the weight spaces hold over any commutative ring. The commutants and the irreducible pieces are over a field with q not a root of unity.
