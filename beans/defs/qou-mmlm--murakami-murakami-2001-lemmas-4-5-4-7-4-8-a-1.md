---
# qou-mmlm
title: 'Murakami-Murakami 2001: Lemmas 4.5, 4.7, 4.8, A.1 and Proposition 4.2, in the cited form'
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T22:30:38Z
updated_at: 2026-12-23T22:30:38Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"). qou-kmm1 proved Theorem 4.9 and its ingredients; these five statements are cited in the same files and had no Lean theorem with their claim id.

## Done when
- [ ] Each of the five is a theorem with its claim id, no sorry, standard axioms.

## Notes
- Lemma 4.5 prints the constant `s^(N^2-1)`; it is `s^((N^2-1)/2)` (N = 2: `s^(3/2)`).
- Lemma 4.8 prints no scalar; the formula needs `s^(-w(N+1)(N-3)/2)`, `w` the writhe, as Proposition 4.2 is the case of one crossing on two strands.
- Lemma A.1 needs no inverse of `N`.
- Proved on branch `w36`: `MathlibExt/KashaevJones/MurakamiLemmas.lean`.
