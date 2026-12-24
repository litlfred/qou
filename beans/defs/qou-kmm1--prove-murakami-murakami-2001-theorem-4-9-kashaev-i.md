---
# qou-kmm1
$schema: bean/1.0.0
title: Prove Murakami–Murakami 2001, Theorem 4.9 in Lean (Kashaev's invariant is the coloured Jones polynomial at a root of unity)
status: completed
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T19:35:00Z
updated_at: 2026-12-23T19:33:17Z
parent: qou-5vkl
---

Claim: `arxiv-math-9905075v2#theorem:4.9` in `library/arxiv-math-9905075v2/candidates.json`. The citation audit counts it as not stated.

2026-12-23, claimed by "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

Plan, over a commutative ring R with a unit r (s = r², q = s²):

1. For every r: the matrix R_J of section 3, its inverse, the Yang–Baxter equation, the Markov constants of Lemma 4.5, and that the operator trace T_{S_J,1} of a braid is a scalar that depends only on the Markov class. No root of unity is needed for this part.
2. For r a root of the cyclotomic polynomial Φ_{4N} and N invertible in R: Proposition 4.2 (R_K is a conjugate of R_J up to a unit), and Theorem 4.9 for every braid.

Misprint found in the source: Lemma 4.5 and the quadruple S_J give the constant s^(N²−1). It is s^((N²−1)/2). Checked numerically for N = 2, 3, 4, 5; the constant −s of Lemma 4.7 and Proposition 4.2 are right as printed.

## Done when

- The Lean statement carries `Cited result: arxiv-math-9905075v2#theorem:4.9` and an agent other than its writer has read it against the source and signed here.
- The proof is complete (no sorry, standard axioms), and `python3 scripts/library-claim-citation-audit.py` shows the result as proved.

Second reading (2026-12-23, https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): the four statements in Statement.lean match arxiv-math-9905075v2 §§1, 3, 4. Independent numerical check for N = 2..5: Yang-Baxter, commutation with mu, both partial traces for S_J (constant s^((N^2-1)/2), the printed s^(N^2-1) is a misprint) and S_K (constant -s); equal open traces for the trefoil and the figure eight (5, 13, 27, 50.472).

2026-12-23, proof complete (no sorry, standard axioms), on a local branch, not yet in a pull request. Files: `lean/MathlibExt/KashaevJones/` (copies in `/mnt/project-files/milestone-drain-2026-12-22/round5/murakami/`). Theorem 4.9 is `openInv_kashaev_eq_jones`, with the signed statement `theorem_4_9`; the only change since the signature is that `sBinom` is now written with the existing `QuantumWeight.qBinom`. Proposition 4.2 is `kashaev_twist`. Also proved: `kashaev_lhopital`, the invariant as a quotient of formal derivatives at the simple zero of the quantum dimension, for every braid (owner, 2026-12-07: "Murakami–Murakami show that the Kashaev invariant is exactly that limit, which is L'Hôpital in q. --> lean prove"). Markov's theorem is not proved; the invariance is for Markov equivalence of braids.

2026-12-23, in PR 18510 (cb5e31c83b): also proved for links in R^3 (`murakami_murakami`, using `markovTheorem_linkTypes` and `alexanderTheorem_linkTypes` on main; this corrects the sentence above on Markov's theorem), and the comparison with the state sum of the closed diagram (`unnorm_eq_cj`, `kashaev_eq_cj`).

2026-12-23 21:22Z: PR 18510 merged (069d178167). Done.
