---
# qou-elwm
$schema: bean/1.0.0
title: "One Lean theorem for every item: Wigner coefficient from the channel split and 15 more pages"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T15:05:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21304

Pages: mass-archimedean-realisation/y-lambda-cyclotomic-factorization; mass-archimedean-realisation/mass-categorical-descent; nuclear-interactions/wigner-coefficient-from-channel-split. nuclear-interactions/chiral-holonomy-charge-symmetry; mass-archimedean-realisation/mass-states-classification; and eleven pages whose Lean reference named one part only: two-row-content-spin-casimir, separated-support-count, isospin-zero-pairs-exchange-count, bonded-tree-trace, bond-sum-trace-isospin, lowering-inverse-opposite-weights (nuclear-interactions), hecke-burau-cusp-elliptic-monodromy, tate-curve-cusp, mixed-cable-recoupling-defect, conj-psd-trace-orthogonality (mass-archimedean-realisation), markov-block-measure (mass-endomorphism). Was missing: four equal rows force S = T = 0; existence of the state with rows (m+T, m+T, m, m).

## Done when
- [x] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 13363ebf5b); merged (owner approved on a card 2026-12-28 16:15Z; PR 21320).

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at ecda55b328: the 16 page texts with their proofs, the 16 theorems named by `lean.ref`, the main definitions, the section introduction and the remark on handedness. 572 Lean files were set up from the commit; 571 compile, one does not. The other 15 theorems depend only on propext, Classical.choice and Quot.sound. **Not signed as a whole: clause 1 blocks the merge, clause 2 corrects a false sentence.**

1. **y-lambda-cyclotomic-factorization does not compile.** `YLambdaCyclotomicEveryItem.lean`, line 44: `eq_twoRow_of_rowLen_two` does not exist. The name is `eq_twoRow_of_rowLen_two_eq_zero`. With this one change the file compiles here and the theorem has the three standard axioms.
2. **hecke-burau-cusp-elliptic-monodromy, the paragraph after item 3, is false as written.** (It was on the page before this change.) In the Legendre family `y² = x(x-1)(x-λ)` a loop of `λ` around `0` or `1` moves two branch points around each other by a full turn, so its monodromy is the square of a transvection: `[[1,2],[0,1]]` and `[[1,0],[-2,1]]`. I checked both numerically from the periods `K(λ)`, `iK(1-λ)`. The matrices of item 3 belong to the half turns that exchange two neighbouring roots of `y² = (x-a)(x-b)(x-c)`. Correct the sentence, the same sentence in the proof, and the header of `HeckeBurauCusp.lean`. The items and the title stay true.
3. **y-lambda-cyclotomic-factorization, last sentence.** `P_λ/Φ₈ⁿ` need not be in lowest terms: `Φ₂(X⁴) = Φ₈`, so `Φ₈` divides `P_λ` when `λ₁ - λ₂` is odd (for `n = 1`, `y = 1`). Write "in this form the denominator depends only on n".
4. **wigner-coefficient-from-channel-split, proof, "Four equal rows".** The values of `ψ` over all positions need not generate a finitely generated group. Fix the positions first; the operators do not move them. In the paragraph on the state with rows `(m+T, m+T, m, m)` the letter `z` is the surplus of nucleons up, but on the page `z` is the coordination number; use another letter.
5. **tate-curve-cusp, item 3 (wording).** "q is a uniformiser of Δ" is not the usual meaning. The theorem gives "Δ is q times a unit of ℤ[[q]]".

Signed as they stand: mass-categorical-descent, mixed-cable-recoupling-defect, conj-psd-trace-orthogonality (the four polynomials and their signs recomputed), mass-states-classification, markov-block-measure, bond-sum-trace-isospin, bonded-tree-trace, isospin-zero-pairs-exchange-count, lowering-inverse-opposite-weights, separated-support-count, two-row-content-spin-casimir, chiral-holonomy-charge-symmetry with its remark. The cited sources were not opened. Lean for clauses 2 and 3 (squares of the transvections; `Φ₂(X⁴) = Φ₈`; the divisibility): `second-readings/legendre-squares-and-phi8.lean`.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Settled at 13363ebf5b, no open clause. I read the difference from ecda55b328 in the texts and the Lean files. All five
clauses of my first note are done: the name of the two-row lemma, the Legendre sentence (page, proof and Lean header),
the y-lambda sentence, the Wigner proof (positions fixed first, letter `d`), and item 3 of the Tate page.
`YLambdaCyclotomicEveryItem.lean` compiles here with the current lemma name, on the standard axioms only. The other
Lean change is a comment.
