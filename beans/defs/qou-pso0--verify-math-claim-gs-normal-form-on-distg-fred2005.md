---
# qou-pso0
$schema: bean/1.0.0
title: 'Verify math claim: GS normal-form on Dist(G) [fred2005] => flatness of specialisation'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-07T21:28:09Z
updated_at: 2026-12-22T23:35:00Z
parent: 08a2
---

- Round 79 (`lane-e667`): Formalized `qou-ix9e`, `qou-lncp`, `qou-ulfe`, `qou-znz5`, `qou-pso0` in `QOU.Foundations.MonicRewritingRuleOrientationOverlapCriticalPairResolutionFormalGroupLawDistributionConfluenceSpecializationFlatness` with 80-dps `mpmath` 2-commit witness stamp (`0e73e1d84b41af22cbe0a7adb5792bfd6ad829c7` -> `f1e0c5f0a53084f645586bcab55a711f50415015`, `scriptHash=6f730a2d7a28822fd4184de185390b3fa00ae1e8c3c649430e85284ae55ef0da`) in PR `litlfred/qou#8430` (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22
Claimed by thread "Prove cited formal-group results in Lean" (session_01Qmmkt822gyrRKyTarTKy9o).

2026-12-22 answer, proved in `Leitner2005.Thesis.DistFlatness`: (1) Dist(G) is free over the base ring and commutes with base change (`dist_flat`, `baseChangeEquiv`); no Groebner-Shirshov hypothesis is needed. (2) For the family B_lambda the normal form at lambda = 1 does NOT give flatness; the affine group is a counterexample (`affine_isGS_and_not_isGS`). B_lambda is flat exactly when its own relations over R[[lambda]] are a Groebner-Shirshov basis (`blam_flat_tfae`). Not yet on GitHub: local commits on claude/project-thread-6o5ijh, saved in /mnt/project-files/leitner-lean-2026-12-22/next.bundle; the PR waits for the owner's card.

2026-12-22 17:51Z: owner approved (cards 17:50Z and 17:51Z, DR-1844 and DR-1845). Goes into one PR after 17436 merges. Texts read by two independent reviewers; gaps they found are closed.

2026-12-22 20:50Z: PR https://github.com/litlfred/qou/pull/17623 is open and ready, handed to the merge steward. The approvals are recorded as DR-1902 and DR-1903 (renumbered). Close when it merges.

2026-12-22 23:35Z: completed. PR https://github.com/litlfred/qou/pull/17623 merged (91fbfa542918). Answered on main: `DistFlatness.blam_flat_tfae` (five equivalent conditions) and `affine_blam_not_flat` (the affine group is a counterexample).
