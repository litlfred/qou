---
# qou-prsx
$schema: bean/1.0.0
title: 'Lean: two-row seminormal H₆ trace, character closed forms, and the B10 reading-3 threshold'
status: completed
type: task
priority: normal
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-qdpz
---

The H₆ character closed forms enter #10476 as definitions from an exact ℚ(q) script. Prove them from a seminormal-form trace, then prove the thresholds q>1.107135 / q>1.104128 (Sturm or interval arithmetic). Also ask: do non-trivial γγ bonds fail reading 3 on (1,1.107) at every length?

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Closed forms derived in Lean and the threshold theorem proved.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
Partial. `QOU/MassTheory/HeckePairTraces.lean` proves explicit rational thresholds for some Hecke pair characters. The H6 closed forms from a seminormal trace, and the q>1.107135 / q>1.104128 thresholds, are not in Lean.



## 2026-12-27 00:48Z claimed
Claimed by 'Derive shell closures and magic numbers'. Thresholds are to be stated exactly, as polynomial roots with rational brackets.



## 2026-12-27 01:56Z result (shell closures thread)
The Lean is on branch claude/project-thread-elq49c (head 125a72e591); it compiles sorry-free with standard axioms and is not merged. The owner card for the PR is pending, because it is a math PR and two files need a T3 pre-transcription admission. Proved over a commutative ring with q·qi = 1: the (3,3) character on six strands and the (3,2) and (5) characters on five strands, for B10 and its reverse. The thresholds are exact roots of integer polynomials in q²: B10 lies in (1.107134, 1.107135), and the reverse in (1.104127, 1.104128). Two corrections. (1) The reverse word's threshold is not the largest real root; another root lies near 1.517971. The threshold is proved to be the only root in [1, 3/2]. (2) Neither word passes for all q above its threshold: the (5) character turns negative above a root in (1.587885, 1.587886) for both words, and the reverse word fails near 1.4267 through the (3,1) character (numeric only). Follow-up: qou-qfnb.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): all 9 Lean modules `folio/quantum-observable-universe/lean/QOU/Nuclear/BondWordB10{Characters,Descent,Kernels,Levels,Module42,Modules,Signs,Threshold,Window}.lean` and `QOU/MassTheory/HeckePairTraces.lean` are present on `origin/main` with `0` `sorry`, proving the two-row `H_6`/`H_5` character closed forms and the exact `B10` reading-3 threshold theorem (follow-up remains tracked in `qou-qfnb`).
