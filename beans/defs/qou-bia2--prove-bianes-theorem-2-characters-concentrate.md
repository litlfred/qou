---
# qou-bia2
$schema: bean/1.0.0
title: 'Prove Biane''s Theorems 1 and 2 in Lean: characters and transition measures concentrate'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T20:07:00Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-fpjy
---

`BianeTheorem2` (arxiv-math-0006111v2, Theorem 2) was a named hypothesis in `QOU/Transcendental/Observations/BianeConcentration.lean`. `observations/q-plancherel-asymptotic-skeleton.md` quotes its bound.

Claimed and proved 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/biane-characters-concentrate`: `bianeTheorem2` in `BianeConcentration/CharactersConcentrate.lean`, standard axioms only. The proof is a second-moment estimate for characters and Chebyshev's inequality for each cycle type, not Biane's transition-measure route.

The same branch corrects "of support size l" in that remark to "of length l", which is what the source defines.

`BianeTheorem1` (moments of the transition measure) is proved on the same branch, from Theorem 2: `bianeTheorem1` in `BianeConcentration/MomentsConcentrate.lean`. New on the way: the moments of the last Jucys–Murphy element (`moment_jucysMurphy_last`) and Kerov's formula for the transition measure (`transitionWeight_content`).

Not covered: Corollary 1 (free cumulants) and Theorem 3 of the paper; the corpus does not state or use them.

## Done when

The branch is merged.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17653 (thread "Work the backlog, lane 1 of 3 (evening)").
