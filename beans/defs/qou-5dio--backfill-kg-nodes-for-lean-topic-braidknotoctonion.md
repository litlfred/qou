---
# qou-5dio
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic BraidKnotOctonion (739 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:26Z
updated_at: 2026-11-28T20:58:26Z
parent: qou-qm2d
---

Library modules in topic `BraidKnotOctonion` with no block in the paper: 739 need a block, 32 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic BraidKnotOctonion`. Definition of done and conventions: parent epic qou-qm2d.

2027-01-02: claimed by the thread "Write paper blocks for the physics clusters" (after qou-xlfx). Count now: 1391 modules need a block, 103 covered.

Group 1 (2027-01-02, branch claude/braids-knots-kg-backfill-1-2027-01-02, pushed; the PR waits for the owner's tap): homfly-skein-of-the-annulus, hadji-morton-basis, power-sums-of-murphy-operators. 46 supporting files labelled internal. Independent review done and corrections made. Left for later groups: the oriented skein category (presentation, universal property), Lukac idempotents and meridian eigenvectors, Ariki-Koike algebras, BMW representations, mixed tensor space, q-Plancherel measure, Milnor triple and Borromean rings, PL topology, KZ for types B, C, D.

Group 2 (2027-01-02, branch claude/braids-knots-kg-backfill-2-2027-01-02, contains group 1, pushed; one PR for both waits for the owner's tap): oriented-skein-category-presentation, ariki-koike-algebra-basis, ariki-koike-simple-modules. 18 supporting files labelled internal. 1325 files left, most of them in the import cone of a covered page. Next candidates: characters of the Ariki-Koike algebra (ArikiKoike/Characters.lean, SkewDeltaFormula.lean, Halverson-Ram Theorems 2.15 and 2.17), closed Young idempotents (OS/LukacIdempotent.lean), Murphy bases.

2027-01-02: PR 22778 (groups 1 and 2) is open and ready. Group 3, branch claude/braids-knots-kg-backfill-3-2027-01-02 on top of it, pushed, waits for the owner's tap: ariki-koike-murnaghan-nakayama-rule, closed-young-symmetrisers-in-the-annulus. Next candidates: Murphy bases, BMW representations, mixed tensor space, q-Plancherel measure.

2027-01-02 (later): PR 22778 merged. PR 22793 (group 3) is open and ready. Group 4, branch claude/braids-knots-kg-backfill-4-2027-01-02 on top of it, pushed, waits for the owner's tap: two-sided-hecke-algebra-on-mixed-tensors, two-sided-hecke-algebra-characters. 71 files labelled (33 of them back the older pages on the Murphy basis, the simple modules and the semisimplicity criterion of the Hecke algebra, which exist already). Next candidates: kernels of the so(N) and sp(N) representations of the BMW algebra (BMWVectorKernel), q-Plancherel measure (QPlancherel*), skew Howe duality (SkewHowe/*; search the paper first).

2027-01-02 (11h): PR 22793 merged. PR 22814 (group 4) is open and ready. Group 5, branch claude/braids-knots-kg-backfill-5-2027-01-02 on top of it, pushed, waits for the owner's tap: orthogonal-symplectic-bmw-kernel, quantum-skew-howe-mutual-commutants. 24 supporting files labelled.

2027-01-02 (12h): group 6, branch claude/braids-knots-kg-backfill-6-2027-01-02 on top of group 5, pushed, waits for the owner's tap: markov-traces-solid-torus, markov-trace-framed-braids. Next candidates: Wenzl Theorem 3.6(b) at roots of unity (part (a) is on prop:markov-trace-positive-window), webs that span the commutant (WebSpan), complete reducibility away from roots of unity (QuantumReducibleNotRoot), the braid group action on weight modules, plumbing trees (KirbyPlumbingTree). About 1210 files left.

2027-01-02 (13h): group 7, branch claude/braids-knots-kg-backfill-7-2027-01-02 on top of group 6, pushed, waits for the owner's tap: markov-traces-at-roots-of-unity (Wenzl Theorem 3.6(b)). Webs and complete reducibility were already on pages. 1191 files left. Next candidates: the braid group action on weight modules, plumbing trees (KirbyPlumbingTree).

2027-01-02 (14h): PR 22814 (group 4) merged. Open and ready: PR 22841 (group 5), PR 22847 (group 6), PR 22850 (group 7), each on top of the one before. Group 8, branch claude/braids-knots-kg-backfill-8-2027-01-02 on top of group 7, waits for the owner's tap: kernel-of-the-hecke-action-on-tensor-powers, products-of-two-quantum-symmetric-powers. Plumbing trees were already on rem:kirby-moves-chain-surgery. About 1175 files left. Next candidates: the quantum Weyl element on a tensor product and its equality with the R-matrix (QuantumWeylCoproduct, QuantumWeylProduct, QuantumWeylEqRMatrix, QuantumMatrixWeylEqRMatrix; the last two are close to prop:colour-tube-monodromy-quantum-weyl), Young's rule for two-row characters (TwoRowYoungRule), MacMahon's box formula (MacMahonBox), the Barrett-Westbury example of a Hopf algebra with two different traces (BarrettWestburyBorel).

2027-01-02 (15h): PRs 22841, 22847 and 22850 (groups 5 to 7) merged. PR 22853 (group 8) is open and ready. Group 9, branch claude/braids-knots-kg-backfill-9-2027-01-02 on top of group 8, pushed, waits for the owner's tap: coproduct-of-the-quantum-weyl-element, quantum-weyl-element-of-the-rows-is-the-r-matrix-of-the-columns. 8 supporting files labelled. Left without a label because they have results of their own, and the next candidates: the R-matrix on all weight modules with hexagons and the braid group action (QuantumSl2WeightRMatrix, QuantumSl2WeightBraidAction), the basis of the q-Schur algebra over any commutative ring (QSchurUpperBound, QSchurWeightIdempotent), the quantum dual pair (QuantumDualPair). After these: TwoRowYoungRule, MacMahonBox, BarrettWestburyBorel. 1168 files left.

2027-01-02 (17h): group 10, branch claude/braids-knots-kg-backfill-10-2027-01-02 on top of group 9, pushed, waits for the owner's tap: basis-of-the-operators-that-commute-with-all-crossings, with new Lean (QSchurStandardBasis.lean: the q-Schur algebra is free of rank C(d^2+n-1, n) over every commutative ring). The R-matrix on weight modules was already on prop:r-matrix-braiding-structure. Next candidates: the quantum dual pair (QuantumDualPair), divided powers and weight idempotents on tensor space (QSchurDividedPower, QSchurWeightIdempotent; Du's surjectivity needs bean qou-hib2), TwoRowYoungRule, MacMahonBox, BarrettWestburyBorel.

2027-01-02 (18h): PR 22853 (group 8) merged. PR 22897 (group 9) and PR 22898 (group 10) are open and ready. Group 11, branch claude/braids-knots-kg-backfill-11-2027-01-02 on top of group 10, pushed, waits for the owner's tap: plane-partitions-in-a-box, characters-of-two-row-partitions, hopf-algebra-with-two-different-traces. 6 supporting files labelled. Left without a label because they may have results of their own: RossoJonesTorusLink, SchurWeylTrace, QuantumSl2YangBaxterRing. About 1156 files left.

2027-01-02 (19h): PRs 22897 and 22898 (groups 9 and 10) merged. PR 22907 (group 11) is open and ready. Group 12, branch claude/braids-knots-kg-backfill-12-2027-01-02 on top of group 11, pushed, waits for the owner's tap: growing-a-partition-one-box-at-a-time (Volume q-geometry), taylor-series-from-values-at-roots-of-unity (mass-habiro-plancherel). 5 supporting files labelled. About 1146 files left. Next candidates: homogeneous nearly Kähler spaces (FlagCell, TwistorCell, G2SixSphere, with the Butruille files in Transcendental), no irreducible six-dimensional representation of A5 (A5NoSixDim), bounds for hook sums (HookSumRowTangentBound).
