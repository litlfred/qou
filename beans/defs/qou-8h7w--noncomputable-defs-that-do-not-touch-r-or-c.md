---
# qou-8h7w
$schema: bean/1.0.0
title: 'Noncomputable defs that do not touch ℝ or ℂ (1,794)'
status: in-progress
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-stm0
---

There are 4,074 noncomputable definitions. 2,280 touch ℝ or ℂ, and those belong to qou-dk7p and qou-b86f. The other 1,794 are noncomputable for algebraic reasons, such as Classical.choose, Polynomial and Finsupp operations, or a choice-based instance. Triage them by cause, using decls.csv.gz in /mnt/project-files/constructive-strata-2026-11-29/. Make a def computable where the cause is local (a missing Decidable instance or a chosen witness); where the cause is in Mathlib, record it. Medium. Each edit waits on the owner's go.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Census: 1,567 noncomputable defs avoid R and C; 855 inherit it from a noncomputable constant in their value, 712 have none (the keyword is the only cause). Slice in PR #10961: sl2E/F/H (QOU/Confinement/AtomicityLieRank.lean) made computable, #eval works, lean-direct exit 0. Plan in docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 4: drop the keyword on the 712 file by file and let the compiler decide; rank the 855 by callee on a reseeded census.

## 2026-12-07T17:30Z (session_01Qmmkt5JSL8XN7vNxhvt1L4)

Batch 2 is in PR #12969, under the owner's standing go (2026-12-05). It covers 60 library files that never mention R or C, largest keyword count first, among those with an olean. 44 compiled: 136 keywords dropped and 222 kept by the compiler. 15 fail on main before any edit (stale upstream or broken proofs) and were skipped. HeckeH4WedderburnCoord (52 keywords) is still running. Driver: drop every keyword, compile, restore on 'failed to compile definition … noncomputable' errors, and repeat until the file compiles. Next: the 336 candidate files with no olean, after a cone build.

## 2026-12-07T20:25Z (session_01Qmmkt5JSL8XN7vNxhvt1L4)

Batch 3 (40 files with no olean, cone-build each first, ~5 min/file): 5 done and merged in #13019 (82 keywords: HeckeBraidedMonoidalCategory 51, HeckeCarrierInstancesAndFormalDischarge 16, HeckeReverseLimitZeroHeckeDuality 11, TLGluedMonoidal 2, GGMFigureEightWronskian 2). The remaining 35 are listed in /mnt/project-files/constructive-strata-2026-12-07/nc-batch3-remaining.txt. Background runners are stopped when the cloud session idles, so the rest needs attended turns or a run on the owner's computer.


2026-12-08: batch 3c in PR #13249 (head 76857652744): 57 keywords dropped in 17 files, verified on the warm cache. 14 files had none to drop. Skipped (broken on main): MathlibExt/AffineGroupPoints, MathlibExt/DividedPowerSL2Tower, QOU/BraidsAndKnots/HAdicDrinfeld/TowerBase, QOU/Core/HeckeBlockBondCubicY311. 69 modules fail to compile on main (report: /mnt/project-files/constructive-strata-2026-12-07/lean-direct-all-2026-12-08.tsv).

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
