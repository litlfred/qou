---
# qou-iwfl
$schema: bean/1.0.0
title: "Iwahori's theorem: the Hecke algebra is the algebra of operators on complete flags"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:30:00Z
updated_at: 2026-12-27T05:30:00Z
parent: qou-5vkl
---

`prop:hecke-algebra-at-two-counts-flags` quotes Iwahori's theorem (iwahori1964) for GL_3.

Goal: prove it for GL_n over every finite field and every commutative ring of coefficients, and prove as much as possible for maximal chains of modular lattices.

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [ ] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at 94dc5c5fcca02d7e517e9a57116214fcaa5301f8 (not pushed; files in `/mnt/project-files/milestone-drain-2026-12-22/round5/flag-hecke/`). Issue #20475. Main declarations: `posOp_mul_flagOp`, `heckeHom_injective`, `mem_range_heckeHom`, `card_pos`, `pos_eq_iff`, `mem_range_iff_equivariant`, `card_flags`. Axioms: propext, Classical.choice, Quot.sound. Waiting for a second reader.
