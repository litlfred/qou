---
# qou-fccg
$schema: bean/1.0.0
title: 'Prove that the cubic lattice Green functions are squares of Heun functions (Guttmann 2010, eq. 20-23)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - cited-result
created_at: 2026-12-23T04:30:02Z
updated_at: 2026-12-23T07:56:03Z
parent: qou-fpjy
---

Library: arxiv-1004.1435v1, equation 22 (and 20, 21, 23 of the same section).

## Done when
Each is a Lean theorem with standard axioms only, as general as it holds, and the library entry points to it.

2026-12-23: PROVED on branch `claude/fcc-green-heun-2026-12-23` (thread "Clear stalled milestone items, part 1",
https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE).
- `QOU/MathlibExt/Heun/`: Heun's equation over a commutative ring, the equation of the square, walks on the lattices.
- `QOU/Transcendental/MathlibExt/LatticeGreen/`: the integrals over the zone for |z| < 1.
- (22) and (21) are misprinted in the source; corrected forms are proved, (22) as printed is refuted.
- Next: ratchets, knowledge-graph check, owner card.

2026-12-23: PR #18051 merged (fdaa85abbc99), issue #18042 closed.
