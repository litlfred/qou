---
# qou-wfc1
$schema: bean/1.0.0
title: 'Prove Watson''s integral for the face-centred cubic lattice in Lean'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-22T21:17:00Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-fpjy
---

`WatsonFCC` (arxiv-1004.1435v1, corrected display on p. 4) was a named hypothesis in `QOU/Transcendental/MathlibExt/CitedLatticeCountsReal.lean`.

Claimed and proved 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)", branch `claude/biane-characters-concentrate` (with qou-bia2 and qou-joh9): `MathlibExt.WatsonFCC.watsonFCC`, standard axioms only. No elliptic functions: half angles, three Gaussian integrals, the plane integral of 1/|z^3-1|, Gamma factors.

Reusable, in `QOU/Transcendental/MathlibExt/WatsonFCC/`: Gaussian, Gamma, Cauchy and beta integrals in lintegral form, the power map w = z^3 on the plane, the half-angle substitution, coordinates on Fin 3 → ℝ.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17653 (thread "Work the backlog, lane 1 of 3 (evening)").
