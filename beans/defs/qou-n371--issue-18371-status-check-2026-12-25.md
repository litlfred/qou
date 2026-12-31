---
# qou-n371
$schema: bean/1.0.0
title: 'Issue #18371 status check 2026-12-25: top-level named choices, what is left'
status: completed
type: task
priority: normal
tags:
    - n-table
    - result-completeness
created_at: 2026-12-25T18:10:00Z
updated_at: 2026-12-31T16:25:00Z
parent: qou-nt00
---

Findings for GitHub issue #18371 ("Top-level named choices: prove what follows, state what stays chosen"), checked read-only on main 0cf9fb3600c by thread "Drain Vol III–VI completeness findings". No content changed. Rows belong to the N/F-table swarm.

## State on main
- All ten rows of the issue are counted choices: N18, N26, N28, N34, N47, N64, N70, plus N20, N43, N69 reopened by the owner tap of 2026-12-25 15:55Z (owner-rulings.md line ~2119, after docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md).
- #18345 (the N20 dependency) is a merged PR (2026-12-24).
- The audit the issue cites, docs/audits/2026-12-23-top-level-choices-narrowed.md, is not on main.

## Checkboxes
1. PreTranscription Lean, no sorry, no measured value: partly. Files exist for N18 (T2SlotLevelShiftDual), N20 (T2VacuumKoszulExclusion, T2SlotExteriorKoszul), N26 (T2BorromeanLowerCentralRank, …), N28 (T2HSvsBMLeviCivita, …), N34 (T2ColourVolumeLine), N43 (T2ThermalStepRegister), N64 (T2ReebUnitWeight, T2ReebMassGap, T2ChebyshevKineticErrorOrder). None for N47, N69, N70. N69's Nuclear/N44AndN69AlgebraicClosures.lean assumes both requirements (restates, does not derive).
2. Rows state only what is chosen: not done. After #19033 every row carries proofs and module citations; N43 and N47 carry measured comparisons (PREX-2/CREX σ, fm radii).
3. N70 a plain definition, no residue claim: not done. Row and block mass-habiro-plancherel/bring-residue-resolvent still claim the residue; its Lean declares a class.
4. Text errors: not done. intro-named-choices.md lines 69–73 still call N20, N43, N44, N63, N66, N69 retired; the N47 row says it retires N43/N44; the N70 row says "retired N20".

## Fit-audit flags
- StandardModel/F7N70HeatKernelAndSzegoContourBridge.lean ~l.438–446: hypothesis 1106/1000 ≤ q ≤ 1109979/1000000 ("proton-pinned"); the N70 row repeats it as proved clause (iii).
- StandardModel/N18N32VermaShiftUniquenessAndConvergenceLock.lean l.827: hypothesis 110997 ≤ 100000·q ≤ 110998.

## Done when
#18371's four boxes are done or its scope is re-stated after the 2026-12-25 reopen; every content change goes through an owner card.

## 2026-12-31 — Verified Closed

GitHub issue `#18371` closed (`COMPLETED`, 2026-12-27T11:38:10Z) via merged PRs `#20033` (`ba75f81cf27c`) and `#20613` (`8820347baca7`, "N63 into N64, N70 a definition"). Verified on `origin/main` (`3e204429f3da`): `folio/meqou-foundations/introduction/intro-named-choices.md` has no `N70` row and no stale `"retired N20"` text following merged PRs `#22201`, `#22209`, `#22210`, `#22211`, `#22216`.
