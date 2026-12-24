---
# qou-kf23
$schema: bean/1.0.0
title: 'Kauffman 1987 Lemma 2.3: the bracket state sum on a bigon, and the second Reidemeister move'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T06:09:58Z
updated_at: 2026-12-24T14:25:28Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`1-s20-0040938387900097-main#lemma:2.3`, cited in `kauffman-crossing.md`. The bracket is the state sum on a link diagram,
with A, B, d in any commutative ring. The same pull request corrects three wrong locators in Lean comments (Vojta,
Isaev-Ogievetsky, Nguyen-Tran). No scored value uses the result.

## Done when

- [x] The state sum is defined on diagrams, and Lemma 2.3 is proved for it
- [x] Three locators corrected
- [ ] No sorry, standard axioms only, ratchets clean, merged

## Progress 2026-12-24

Proved: `KauffmanStateBracket.kauffman_lemma_2_3`. PR #18738, head 44639a3fa4, with the merge steward. Close when it merges.

## Closed 2026-12-24T14:25:28Z (post-merge bean hygiene sweep #3, qou-bstl)

Completed via merged PR #18738 (`0eb32d229cc`): `KauffmanStateBracket.kauffman_lemma_2_3` and three locator fixes landed on `origin/main`.
