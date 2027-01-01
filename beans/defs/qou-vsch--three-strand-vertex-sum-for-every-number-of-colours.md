---
# qou-vsch
$schema: bean/1.0.0
title: 'Three-strand vertex sum as a character sum, for every number of colours and all weights'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T11:04:00Z
updated_at: 2026-12-27T17:42:00Z
parent: qou-5vkl
targets:
    - 'prop:vertex-sum-is-weighted-character-sum'
    - 'prop:hecke-standard-basis'
---

The scope note of `prop:vertex-sum-is-weighted-character-sum` says that the three characters and the action on three strands are only defined by formulas, and that "these are characters and a representation" is not proved.

Goal: for the Jimbo representation of `H_3(q)` on `(R^N)^{⊗3}`, every `N`, every diagonal weight `k ∈ R^N` and every commutative ring `R`: `Tr(k^{⊗3} x) = h_3(k) χ^(3)(x) + s_(2,1)(k) χ^(2,1)(x) + e_3(k) χ^(1,1,1)(x)`, with the characters as traces of the irreducible representations. Then identify the six coefficients used by the page.

## Done when

- Lean without `sorry`, the scope note replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: proved, `vsch-head` 21080b57bf (merged into `claude/project-thread-g0novz`), issue #20579. `HeckeTemperleyLieb/ThreeStrandCharacters.lean`: `wtrace_eq_characters`, `characters_word`, `wtrace_two`, `wtrace_three`. Page `braids-and-knots/vertex-sum-is-weighted-character-sum`. Second reading requested.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 21080b57bf: the page and its proof, `ThreeStrandCharacters.lean`, the definitions `rho`, `S₀`, `S₁`, `jimboDiag`, `jEnd`, `jHom`, and the statements in `StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean` that items 1 and 3 use. The Lean files were not recompiled by the reader. Signed without a condition.

1. Diagonal entry of σ0 σ1 σ0: right. After the first σ0 the vector is D(a,b)·(a,b,c) + [a ≠ b]·(b,a,c). The first part returns with D(b,c) D(a,b); the part (a,c,b) cannot return. The second part must keep its order under σ1, with D(a,c), and is then exchanged back with coefficient 1. If σ1 also exchanges, the end is (c,b,a) or (b,c,a), and neither is (a,b,c) for allowed exchanges. The sentence before the table is right: one exchange, or one at each of the two places, never gives the same triple back.
2. s_(2,1) = S_1 + S_2 + 2 S_3: right. a = b < c gives S_1, a < b = c gives S_2, and a < b < c and a < c < b give S_3 each.
3. Item 3: clear enough. The proof on the page does not depend on how the older module defines its functions, because it compares the six words with the table of characters. The author note says which functions of six coefficients are the characters, by `characters_word`; it says so under item 1 and the same functions are used in item 3.

Independent program with rational numbers, matrices built from the page: the action and the two-dimensional representation satisfy the relations; the diagonal entries of all six words and item 2 hold for N = 0, …, 5 with random k and q; item 1 at four values of z for each; item 3 for both N at three values of q.

Advice, not a condition: "let tr_z be the linear functional with" needs the six words to be a basis, while the proof only says that they span. A link to `prop:hecke-standard-basis` would settle that tr_z exists.

- 2026-12-27: second reader's advice taken in (link to `prop:hecke-standard-basis`), `vsch-head` 2f283b2b38. Owner card posted.

- 2026-12-27: PR #20597, owner card 11:27 UTC.
