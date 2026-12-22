---
# qou-bia2
$schema: bean/1.0.0
title: 'Prove Biane''s Theorem 2 in Lean: characters of symmetric groups concentrate'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T20:07:00Z
updated_at: 2026-12-22T20:07:00Z
parent: qou-fpjy
---

`BianeTheorem2` (arxiv-math-0006111v2, Theorem 2) was a named hypothesis in `QOU/Transcendental/Observations/BianeConcentration.lean`. `observations/q-plancherel-asymptotic-skeleton.md` quotes its bound.

Claimed and proved 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/biane-characters-concentrate`: `bianeTheorem2` in `BianeConcentration/CharactersConcentrate.lean`, standard axioms only. The proof is a second-moment estimate for characters and Chebyshev's inequality for each cycle type, not Biane's transition-measure route.

The same branch corrects "of support size l" in that remark to "of length l", which is what the source defines.

Not covered: `BianeTheorem1` (moments of the transition measure), still a named hypothesis.

## Done when

The branch is merged.
