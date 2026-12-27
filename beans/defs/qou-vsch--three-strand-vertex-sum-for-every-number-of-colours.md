---
# qou-vsch
title: 'Three-strand vertex sum as a character sum, for every number of colours and all weights'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T11:04:00Z
updated_at: 2026-12-27T11:04:00Z
parent: qou-5vkl
---

The scope note of `prop:vertex-sum-is-weighted-character-sum` says that the three characters and the action on three strands are only defined by formulas, and that "these are characters and a representation" is not proved.

Goal: for the Jimbo representation of `H_3(q)` on `(R^N)^{⊗3}`, every `N`, every diagonal weight `k ∈ R^N` and every commutative ring `R`: `Tr(k^{⊗3} x) = h_3(k) χ^(3)(x) + s_(2,1)(k) χ^(2,1)(x) + e_3(k) χ^(1,1,1)(x)`, with the characters as traces of the irreducible representations. Then identify the six coefficients used by the page.

## Done when

- Lean without `sorry`, the scope note replaced.
- An agent other than the author reads and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: proved, `vsch-head` 21080b57bf (merged into `claude/project-thread-g0novz`), issue #20579. `HeckeTemperleyLieb/ThreeStrandCharacters.lean`: `wtrace_eq_characters`, `characters_word`, `wtrace_two`, `wtrace_three`. Page `braids-and-knots/vertex-sum-is-weighted-character-sum`. Second reading requested.
