---
# qou-q6j3
$schema: bean/1.0.0
title: '6j infra: general orthogonality, Biedenharn-Elliott pentagon, q-Racah 4phi3 identification, and bridges to the existing corpus'
status: todo
type: task
priority: normal
tags:
    - mathlibext
    - six-j
created_at: 2026-12-17T17:46:42Z
updated_at: 2026-12-17T17:46:42Z
parent: qou-q6ji
---

Not proved in MathlibExt/QuantumSixJ (state of 2026-12-17). Each item is a statement about sixJNum / sixJDen or racahSum; none is in the Lean as a sorry.

1. Orthogonality: sum over the intermediate colour of 6j * 6j = delta, cleared. Proved only for three spin-1/2 strands (sum_hookF_mul_hookF). Ref: Kauffman-Lins 1994, Prop. 7.3 (Ch. 7); Kirillov-Reshetikhin 1989, eq. (5.13).
2. Biedenharn-Elliott (pentagon) identity. Ref: Kauffman-Lins 1994, Ch. 7; Kirillov-Reshetikhin 1989, eq. (5.14). Corpus has it at level 4 over Q (HeckeTemperleyLieb/SixJLevelFour.lean, pentagon, by decide).
3. racahSum as the terminating q-Racah 4phi3 in base q^2 (not the aether q). Ref: Kirillov-Reshetikhin 1989, section 5; Koekoek-Lesky-Swarttouw, Hypergeometric Orthogonal Polynomials and Their q-Analogues (2010), section 14.2. Needs a terminating 4phi3 carrier; Mathlib has none.
4. Bridges on the QOU side (MathlibExt cannot import QOU): qInt delta n = chebU delta n (vacuum-stratum worker has offered it); racahSumB q ... = racahSum (q + q^-1) ... against QOU/MassTheory/RacahSchultenGordon.lean; recoupling (qInt delta 3) against hookF for QOU/StandardModel/N18MixedCableRecouplingDefect.lean (N-table worker, PR #15412, whose F is [[-1,[3]],[1,1]], a sign gauge of hookF).
5. Audit asked by the coordinator for the owner (2026-12-17): is the q-Askey / 6j thread connected to the spectral-duality / Laplacian thread (QOU/Nuclear/SpectralDualityTransfer.lean, MathlibExt/Electrical/*, docs/audits/2026-12-05-spectral-*)? Test: Leonard pair, 6j as the transition matrix on the (2,1) hook, tridiagonal operator as a fusion-graph Laplacian, star-triangle vs pentagon. Each claim to be marked proved / exact / cited / analogy. Literature section required.
