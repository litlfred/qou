---
# qou-fst8
$schema: bean/1.0.0
title: 'Degree-2 Hecke symbol of every pure three-strand word: prove the census formula for every length'
status: in-progress
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-30T12:42:08Z
updated_at: 2026-12-30T12:42:08Z
parent: qou-fst0
---

Owner, 2026-12-17: "can we prove iteratively all L?" Next degree after #15429/#17107 (degree 1) and #17466 (degree 2 on zero-linking words).

Draft PR #21751 (branch claude/filtration-story-second-order-all-lengths-2026-12-30, session_01EucfRq5DQ2E9WYR3PV4nNj): Lean HeckeWordTransferSecondOrder (eval w = delta + h firstOrder + h^2 secondOrder + h^3 r, any group, every length); preregistered probe computations/probes/filtration_story_degree2; audit docs/audits/2026-12-30-filtration-story-degree-two.md.

Census result (all 3,329 pure freely reduced words, L <= 8), a = lk01, b = lk02, c = lk12, m = gaussTriple:
F2 = [C(a,2)+C(b,2)+C(c,2)] 1 + (m - b) T0T1 + (ab+ac+bc - m) T1T0.

Remaining: prove it for every length. Needs the formula on non-pure prefixes (six arrangements; oriented crossing counts, since the increment of m under one letter is linear in the over/under counts) carried through the letter induction; the step identity is then a degree-2 polynomial identity in seven integer counters for each of 6 x 4 x 6 cases. Lean environment note: v4.35 has no qou olean cache (qou-cr35); import MathlibContrib.LowDimTopology.HeckeWordTransferAllLengths directly, the QOU shim cannot be imported lean-direct.
