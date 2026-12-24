---
# qou-mmlm
$schema: bean/1.0.0
title: 'Murakami-Murakami 2001: Lemmas 4.5, 4.7, 4.8, A.1 and Proposition 4.2, in the cited form'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T22:30:38Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"). qou-kmm1 proved Theorem 4.9 and its ingredients; these five statements are cited in the same files and had no Lean theorem with their claim id.

## Done when
- [x] Each of the five is a theorem with its claim id, no sorry, standard axioms.

## Notes
- Lemma 4.5 prints the constant `s^(N^2-1)`; it is `s^((N^2-1)/2)` (N = 2: `s^(3/2)`).
- Lemma 4.8 prints no scalar; the formula needs `s^(-w(N+1)(N-3)/2)`, `w` the writhe, as Proposition 4.2 is the case of one crossing on two strands.
- Lemma A.1 needs no inverse of `N`.
- Proved on branch `w36`: `MathlibExt/KashaevJones/MurakamiLemmas.lean`.

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-9905075v2#lemma:4.5`: `murakami_lemma_4_5`, `MathlibExt/KashaevJones/MurakamiLemmas.lean`
- `arxiv-math-9905075v2#lemma:4.7`: `murakami_lemma_4_7`, `MathlibExt/KashaevJones/MurakamiLemmas.lean`
- `arxiv-math-9905075v2#proposition:4.2`: `murakami_proposition_4_2`, `MathlibExt/KashaevJones/MurakamiLemmas.lean`
- `arxiv-math-9905075v2#lemma:4.8`: `murakami_lemma_4_8`, `MathlibExt/KashaevJones/MurakamiLemmas.lean`
- `arxiv-math-9905075v2#lemma:A.1`: `murakami_lemma_A_1`, `MathlibExt/KashaevJones/MurakamiLemmas.lean`
