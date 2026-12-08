---
# qou-2fof
$schema: bean/1.0.0
title: 'Issue #7942: Instantiate (or narrow / refute) the three α_em Lean classes: ArchimedeanLimit, BlochSuslinUniqueness, BringZeroModeBlochClass'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-04T18:30:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/7942 (no bean was named in it).
Merged PRs that reference it: #7946.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

The α_em⁻¹ chain (form B in `computations/alpha_em_schwinger_ladder_probe.py`) leans on three Lean classes with no general instance:

1. `QOU.QPochhammer.ArchimedeanLimit x` (`lean/QOU/Archimedean/DilogarithmArchimedeanLimit.lean`) — Faddeev limit.
2. `QOU.Archimedean.BlochSuslinUniqueness D` (`mass-theory/archimedean-functor-uniqueness.lean`) — Suslin rigidity.
3. `QOU.Archimedean.BringZeroModeBlochClass` (`lean/QOU/Archimedean/EmCouplingBringZeroMode.lean`) — needs θ with D(θ) = 2/(3π).

Goal per class: prove sorry-free with standard axioms; otherwise narrow to the smallest honest hypothesis; if false or unprovable as stated, prove that and propose a corrected statement. No empirical numbers inside proofs. Owner is asked before any PR or content change.

Found by the Q_β/α_EM thread; related Bloch/Rogers work on PR #7913.

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Settled: #7946 (merged) settles all three alpha_em classes: BlochSuslinUniqueness iff D=0, BringZeroModeBlochClass via Cl2 IVT, ArchimedeanLimit false for x<-1.
