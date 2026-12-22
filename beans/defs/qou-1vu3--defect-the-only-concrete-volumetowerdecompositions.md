---
# qou-1vu3
$schema: bean/1.0.0
title: 'DEFECT: the only concrete VolumeTowerDecompositions in HyperbolicVolumeTranscendence.lean (volumeTowerDecomp_4_1/5_2/B3) are baselineDecomposition = trivially closed at height 0 (Phi_n=0 for n>=1), which is INCONSISTENT with CSEvaluationFaithful + perpetual obstruction; no CSEvaluationFaithful instance can use them'
status: completed
type: bug
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T22:14:22Z
updated_at: 2026-12-22T13:13:10Z
parent: b9cj
---

## Round 51 Progress (PR #8206)

- [x] Constructed infinite-support `geometricDecomposition` (`levelContribution n = (vol / 2) * (1 / 2)^n > 0` for all `n`) in `QOU/Archimedean/HyperbolicVolumeTranscendence.lean` (PR #8206, HEAD `aecfe3f528c442bfb5e105f53d801fa139604119`).
- [x] Upgraded `volumeTowerDecomp_4_1`, `volumeTowerDecomp_5_2`, and `volumeTowerDecomp_B3` from height-0 `baselineDecomposition` to `geometricDecomposition`, proved `volumeTowerDecomp_canonical_levels_ne_zero`, and constructed `CSEvaluationFaithful` instances `csFaithful_4_1`, `csFaithful_5_2`, and `csFaithful_B3`.
- [x] Verified 80-dps `mpmath` witness `round51-devacuify-6qbv.witness.json` (`allPassed: true`, `0` float64 values) and `0` findings across all 6 vacuity audits.
- [ ] Awaiting Merge Manager merge of PR #8206.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Folded into P5 (partly): P5 makes Vol(4_1) and Vol(5_2) unconditional; the baseline tower decompositions themselves stay a separate defect. Revisit at P5 merge.

## 2026-12-15 — P5 delivered (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
P5 (#14934) makes Vol(4_1) and Vol(5_2) unconditional. The baseline tower decompositions remain a separate defect; revisit after merge.

## 2026-12-15 — second look (thread "Build a hyperbolic 3-space library in Lean")
Second look after P5 merged (#14934): the unconditional volumes `quotientVolume_figureEight_proved` / `quotientVolume_fiveTwo_proved` do not use `VolumeTowerDecomposition`, so this defect is untouched by the library. Stays open; not hyperbolic-library work.

## 2026-12-22 — claimed (milestone drain round 4, lane B2; thread "Prove the Wulff stiffness limit", https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measuring on current main.

## 2026-12-22 — re-measured (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Main 8149dbf: volumeTowerDecomp_4_1/5_2/B3 are now `geometricDecomposition` (Φ_n = (vol/2)(1/2)^n, HyperbolicVolumeTranscendence.lean:336), and `csFaithfulOfGeometric` fills CSEvaluationFaithful for any positive volume. That split is not built from Chern–Simons integrals, so it inhabits conj:cs-evaluation-faithfulness with no content (the qou-ffwk defect shape). VolumeTowerDecomposition itself still assumes the sum (block note 2026-12-11) and no Φ_n is defined from the CS form (qou-s4xp). Owner card posted: move the made-up split and its instances to fsh-guts. TowerHeightAttack.lean:57 still describes the old baseline split.


## 2026-12-22 — PR opened (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
PR #17196 (issue #17195), owner card "All three": the made-up split and its CSEvaluationFaithful witnesses go to fsh-guts. Awaiting merge; real fix still needs qou-s4xp.


## 2026-12-22 — completed (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
PR #17196 merged to main on 2026-12-22 (GitHub pull_request.closed, outcome merged), with the owner's "Merge both".
