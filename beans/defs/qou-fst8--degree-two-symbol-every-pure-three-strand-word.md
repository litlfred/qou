---
# qou-fst8
$schema: bean/1.0.0
title: 'Degree-2 Hecke symbol of every pure three-strand word: prove the census formula for every length'
status: completed
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-30T12:42:08Z
updated_at: 2026-12-31T17:23:07Z
parent: qou-fst0
---

Owner, 2026-12-17: "can we prove iteratively all L?" Next degree after #15429/#17107 (degree 1) and #17466 (degree 2 on zero-linking words).

Draft PR #21751 (branch claude/filtration-story-second-order-all-lengths-2026-12-30, session_01EucfRq5DQ2E9WYR3PV4nNj): Lean HeckeWordTransferSecondOrder (eval w = delta + h firstOrder + h^2 secondOrder + h^3 r, any group, every length); preregistered probe computations/probes/filtration_story_degree2; audit docs/audits/2026-12-30-filtration-story-degree-two.md.

Census result (all 3,329 pure freely reduced words, L <= 8), a = lk01, b = lk02, c = lk12, m = gaussTriple:
F2 = [C(a,2)+C(b,2)+C(c,2)] 1 + (m - b) T0T1 + (ab+ac+bc - m) T1T0.

Remaining: prove it for every length. Needs the formula on non-pure prefixes (six arrangements; oriented crossing counts, since the increment of m under one letter is linear in the over/under counts) carried through the letter induction; the step identity is then a degree-2 polynomial identity in seven integer counters for each of 6 x 4 x 6 cases. Lean environment note: v4.35 has no qou olean cache (qou-cr35); import MathlibContrib.LowDimTopology.HeckeWordTransferAllLengths directly, the QOU shim cannot be imported lean-direct.

## 2026-12-31 proved for every length; PR #22221 (session_01EucfRq5DQ2E9WYR3PV4nNj)
#21751 merged 2026-12-30 (census formula, abstract degree-2 induction). Draft PR #22221, branch claude/filtration-story-degree2-all-lengths-2026-12-31, head dd35cec65408c23a45161ec8a78d4d7f3ceb8631: QOU/BraidsAndKnots/HeckeSecondOrderThreeStrands.lean proves two_mul_secondOrder (every three-strand word, any length: 2 secondOrder w g = quadratic in four letter-by-letter counters, tables keyed by arrangement and basis element) and two_mul_secondOrder_pure (the census formula for every pure word). Method: polynomials as 11 coefficient vectors, one letter = affine shift with explicit pull-back, one-letter identities by decide. Probe D5/D6 preregistered and passing. lean-direct exit 0, sorry-free (v4.35). Strangler and KG running. Lean + compute: waits on the owner's approval. Close this bean when #22221 merges. Still open beyond this bean: more than three strands; trace of pure words with non-zero linking through degree 4.

## 2026-12-31 closed: merged
PR #22221 merged into main as d827a837bf62abe090446a71e9b68a74721f2117 (owner card "A Approve", relayed by the acting merge manager session_01EucfRmMzrEARLFNgZfhwsQ). two_mul_secondOrder and two_mul_secondOrder_pure prove the degree-2 symbol formula for every three-strand word of any length. Not covered, for a later bean under qou-fst0: more than three strands; the trace of a pure word with non-zero linking through degree 4.
