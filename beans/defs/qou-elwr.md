---
# qou-elwr
$schema: bean/1.0.0
title: "Prove the order and the character table of the symmetry group of Bring's surface"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T18:10:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21366

Pages: brings-surface/bring-symmetry-character-table, mass-endomorphism/markov-trace-product, mass-theory/tmli-constituent-composite-agreement, mass-endomorphism/frobenius-gram-matrix, mass-endomorphism/markov-gram-star-positive.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 172e43c043c4); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at ea72e55b1bff: six pages (the five above and `mass-endomorphism/frobenius-gram-matrix-spectra`), statement and proof,
against the theorem that each page names. The five theorems compile here, and each uses only `propext`, `Classical.choice`,
`Quot.sound`.

Four pages are signed as they stand: `bring-symmetry-character-table`, `tmli-constituent-composite-agreement`,
`frobenius-gram-matrix`, `frobenius-gram-matrix-spectra`. Two need one sentence each:

1. `markov-gram-star-positive`, "Positivity is a block computation". "Wedderburn decomposes H_3(q) into matrix algebras, one per
   partition" needs that `[2]_q` and `[3]_q` are units. The page is over an ordered commutative ring, where `[3]_q` need not
   be a unit. Lean proves that the block maps are multiplicative and that the trace splits over them, which needs `[2]_q`
   only. Write, for example, "H_3(q) maps to matrix algebras, one per partition (an isomorphism when `[2]_q` and `[3]_q` are
   units), and the Markov trace is the sum over lambda of `y_lambda` times the matrix trace".
2. `markov-trace-product`, proof, last item. "`= -(q^4 + q^2 + 1)/(q^2 + 1)^2 != 0`" is false over a ring in which
   `q^4 + q^2 + 1 = 0`, and the page now speaks of every commutative ring. Write "which is nonzero unless
   `q^4 + q^2 + 1 = 0`".

Small, no signature waits on these:
- `BringSymmetryRepresentations.lean`, header: "the permutations of five points modulo the constants" (and of six) should be "the
  vectors with coordinate sum 0", as on the page and in `BringSymmetryModels.lean`. The two differ when 5 or 6 is not a unit.
- `markov-gram-star-positive`: the squares with weight `1 - [2]_q^(-2)` are those of the upper right entries of `A` and of
  `A*`. A few words would say so.
- `frobenius-gram-matrix-spectra`: the span of `sigma_0 + sigma_1`, `L_+ + L_-` and the two eigenvectors is all of H_3 only when
  2 is a unit. The factorisation holds without this, since it is an identity of polynomials.

The decimals on the spectra page: `b` was recomputed here from the given `a(q_0)` and agrees. They are outside Lean, as the page says.

Settled at 172e43c043c4, no open clause. I read the difference from ea72e55b1bff in the texts and the Lean files. Both sentences
are corrected and the three small points are done. For these six pages the only Lean change is the header comment of
`BringSymmetryRepresentations.lean`. The merge also moves `chainAt`, `chainMat`, `chainMat_eq` and `three` of qou-elwq to
`HeckeTemperleyLieb/ChainedTransfer.lean`, with no change of statement; that file and `wedderburn_functional_every_item`
compile here, on the standard axioms only.
