---
# qou-tnz8
$schema: bean/1.0.0
title: Dilog / polylog / Clausen family
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler
created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-26T21:33:18Z
parent: qou-tnz0
---

58 modules; formal Li_{-m}, Bernoulli jets, distribution in Q(ζ) to Core; T1/T2 via Li_s bridge.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-22T21:00:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed by lane R5-F5 thread 'Complete the Standard Model and isotope results' (2026-12-22 21:0xZ, session https://claude.ai/code/session_01Qmmkt99DZVRJ9YToqkhZCf). Slice 1: the complex-dilogarithm modules with the largest per-theorem debt (Transcendental/MassTheory/ComplexDilogReflectionExt 10, QCalculus/ComplexDilogarithmInversion 9, QCalculus/ComplexDilogarithmUnique 5, QCalculus/ComplexDilogarithmLanden 4, QCalculus/ComplexDilogarithm 4). Family total today: 32 modules with debt, about 130.

## 2026-12-22T21:22:44Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Slice 1 done locally (commit 8f82dcbeb1, patch in /mnt/project-files/milestone-drain-2026-12-22/f5-lean/patches/): cut-domain lemmas of ComplexDilogarithm{Unique,Inversion,Landen} and ComplexDilogReflectionExt moved to QOU/Core/ComplexDilogDomains.lean; debt 28 -> 0 (baseline 2054 -> 2026); all 17 importers build; strangler clean vs 74518d9fd2; KG PASS. PR waits for an owner card.

## 2026-12-22T22:34:07Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Slices 1-2 in draft PR #17722 (issue #17721, branch claude/tnz8-dilog-strangler-1797978019, head 9f24a9693c): debt 2054 -> 2012. Next slices: ComplexDilogarithm coeff lemmas, DilogarithmArchimedeanLimit (mixed chain), BlochWignerSymmetry (existing chain, many importers). ClausenPiThird is in Bridges (not in the per-theorem baseline), skip.

## 2026-12-23T00:05:55Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17722 merged 2026-12-22 23:52Z (slices 1-2, debt 2054 -> 2012). Remaining slices free for the next claimant; see earlier note for candidates.



## 2026-12-26 21:35Z claimed
Claimed by 'Work the backlog, lane 1 of 3' (restart after litlfred 21:15Z).

## 2026-12-26 — claimed by lane 1
Thread "Work the backlog, lane 1 of 3 (evening)", session session_01Qmmkt4qaJYpd5vfkXzZ8Sg. Scope: the dilogarithm and Clausen modules (DilogarithmArchimedeanLimit 9, DilogReflection 4, ComplexDilogarithm 4, ClausenFunctionMathlibFiller 4, DilogPartB*, ComplexDilogarithmSlit, ComplexRogersDilog). Bloch–Wigner modules left to c6tz and eao2.

## 2026-12-26 slice 3 (lane 1)
Draft PR #20211 (issue #20210, branch claude/tnz8-dilog-strangler-2, head ee44d4ee348): ten algebraic declarations to Core (QPochhammerDenomLocal, DilogCoeff, DilogEulerTailCoeff, ComplexDilogDomains, DilogPartBSchedule); baseline 2817 -> 2807. Left: one-analytic-step splits of DilogarithmArchimedeanLimit, DilogReflection, ClausenFunctionMathlibFiller, ComplexDilogarithm, Polylog, DilogPartBBoundarySeed, tm_dilogarithm_evaluation.

## 2026-12-26 slices 3-4 (lane 1)
PR #20211 (slice 3) fixed for the ratchet: field code kept in Transcendental; debt 2817 -> 2812; ready. PR #20277 (slice 4, issue #20276): DilogReflection split to one archimedean step per file, debt 2817 -> 2813; ready. Next: ClausenFunctionMathlibFiller, DilogPartBBoundarySeed, DilogarithmArchimedeanLimit root.
