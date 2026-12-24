---
# qou-q6j3
$schema: bean/1.0.0
title: '6j infra: general orthogonality, Biedenharn-Elliott pentagon, q-Racah 4phi3 identification, and bridges to the existing corpus'
status: completed
type: task
priority: normal
tags:
    - mathlibext
    - six-j
created_at: 2026-12-17T17:46:42Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-q6ji
---

Not proved in MathlibExt/QuantumSixJ (state of 2026-12-17). Each item is a statement about sixJNum / sixJDen or racahSum; none is in the Lean as a sorry.

1. Orthogonality: sum over the intermediate colour of 6j * 6j = delta, cleared. Proved only for three spin-1/2 strands (sum_hookF_mul_hookF). Ref: Kauffman-Lins 1994, Prop. 7.3 (Ch. 7); Kirillov-Reshetikhin 1989, eq. (5.13).
2. Biedenharn-Elliott (pentagon) identity. Ref: Kauffman-Lins 1994, Ch. 7; Kirillov-Reshetikhin 1989, eq. (5.14). Corpus has it at level 4 over Q (HeckeTemperleyLieb/SixJLevelFour.lean, pentagon, by decide).
3. racahSum as the terminating q-Racah 4phi3 in base q^2 (not the aether q). Ref: Kirillov-Reshetikhin 1989, section 5; Koekoek-Lesky-Swarttouw, Hypergeometric Orthogonal Polynomials and Their q-Analogues (2010), section 14.2. Needs a terminating 4phi3 carrier; Mathlib has none.
4. Bridges on the QOU side (MathlibExt cannot import QOU): qInt delta n = chebU delta n (vacuum-stratum worker has offered it); racahSumB q ... = racahSum (q + q^-1) ... against QOU/MassTheory/RacahSchultenGordon.lean; recoupling (qInt delta 3) against hookF for QOU/StandardModel/N18MixedCableRecouplingDefect.lean (N-table worker, PR #15412, whose F is [[-1,[3]],[1,1]], a sign gauge of hookF).
5. Audit asked by the coordinator for the owner (2026-12-17): is the q-Askey / 6j thread connected to the spectral-duality / Laplacian thread (QOU/Nuclear/SpectralDualityTransfer.lean, MathlibExt/Electrical/*, docs/audits/2026-12-05-spectral-*)? Test: Leonard pair, 6j as the transition matrix on the (2,1) hook, tridiagonal operator as a fusion-graph Laplacian, star-triangle vs pentagon. Each claim to be marked proved / exact / cited / analogy. Literature section required.

## 2026-12-23 claim (R5-N1, thread "Prove cited quantum-group results in Lean", branch claude/project-thread-ulzdgk after PR 18374)
Items 1 and 2. Plan: symmetric form of Biedenharn-Elliott in the Racah sums, sum_x (-1)^* [x+1] D(face)D(face)D(face) S S S = D(face) S S with D = [m]![n]![p]!/[m+n+p+1]!. Base: one edge of colour 1 (a three-term contiguous relation of racahSum). Induction on that colour by a sixth vertex: five 4-simplices of the 5-simplex give the sixth. Orthogonality: the case of an edge of colour 0. Then transfer from Z[X] to every commutative ring with the q-integers involved invertible.

- 2026-12-23 15:05Z: items 1 and 2 PROVED, local branch sixj e83f293e409 (bundle in the project files), on an owner card. `MathlibExt.QuantumSixJ.quantum_sixJ_identities` (pentagon and orthogonality over any commutative ring with [1..M+1] units, and cleared over every commutative ring). Layer sizes: RacahContiguous 408, SpinHalfPentagon 561, Pentagon 295, RacahPentagon about 450 lines. 14 ratchets clean, preflight pass, KG pass. Open: items 3 (q-Racah 4phi3), 4 (bridges) and 5 (audit); truncated sums at a root of unity.

- 2026-12-23 15:22Z: item 3 PROVED, local branch qracah 45d0440f91 (same bundle), same owner card. `MathlibExt.QuantumSixJ.quantum_sixJ_qRacah`: racahSum = terminating balanced 4phi3 in base q^2, cleared over every commutative ring with a unit q (no cancellation), q-Racah polynomial when 1 - q^(2m) are units; three-term recurrence in one colour over every commutative ring. Files QRacah 385 lines, RacahRecurrence 162 lines. 14 ratchets clean, preflight and KG pass. Open: item 4 (bridges to QOU/MassTheory/RacahSchultenGordon.lean and N18MixedCableRecouplingDefect.lean), item 5 (audit), truncated sums at a root of unity.

- 2026-12-23 15:50Z: item 4, first two bridges DONE (chebU bridge still to check). racahSumB = racahSum (q + q^-1) already existed (RacahSumLoopVariableBridge.lean). On local branch qracah 65741509b1 (bundle in the project files, owner card open): the q-Schulten-Gordon recursion is now `MathlibExt.QuantumSixJ.racahSum_three_term` (3 contiguous relations, every commutative ring, every delta) and qSchultenGordon_AB / _half / _ring follow for every unit q; RacahSchultenGordonProof.lean (633 lines, field certificate) retired, Half 494 -> 196, Ring 204 -> about 110 lines; 3 base-ring exceptions removed. On merge: retire the old bytes with scripts/retire-to-fsh-guts.sh --dest retired-blocks/2026-12-23-racah-certificate. CORRECTION to the 15:22Z note: the recurrence was already proved on main (over every commutative ring for integer spins, over a field for half-integer spins).

- 2026-12-23 16:10Z: OWNER APPROVED the 6j PR (tap 15:57:32Z, DR-2436): open it once PR 18374 has merged. Old bytes of the certificate and of the four files built on it are in fsh-guts (retired-blocks/2026-12-23-racah-certificate, 20da5f3caa). Item 5 (root of unity) DONE locally, branch sixjroot, bundle in the project files: `MathlibExt.QuantumSixJ.quantum_sixJ_identities_root`, pentagon and orthogonality with sums over colours <= r-2 for [r]=0 and [1..r-1] units, every commutative ring; one induction for this and the generic case (r=0). New proposition prop:quantum-six-j-root-of-unity. Not covered by the approval; own card.

- 2026-12-23 16:45Z: PR #18457 opened (head 00e20cc8ce) and handed to the merge steward: items 1-4. Root-of-unity case (item 5) on local branch sixjroot, own card open.

- 2026-12-23: PR #18457 merged 17:55:46Z as a225642d3c (items 1-4). Item 5 (root of unity) waits for the owner's card.

2026-12-24: in PR https://github.com/litlfred/qou/pull/18703 (head b75f04ee7a), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18703 (head b75f04ee7a, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head (QOU.lean, the module list, apart), where they compiled with the axioms propext, Classical.choice, Quot.sound only.

Item 5, the root-of-unity case, is `MathlibExt.QuantumSixJ.quantum_sixJ_identities_root`. Items 1-4 merged in PR 18457.
