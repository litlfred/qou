---
# qou-elxw
$schema: bean/1.0.0
title: "Six SU(2) worked examples"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T01:48:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21471

Pages: mass-identity-su2, categorical-point-su2, weight-decomposition-su2, weight-decomposition-def-su2, categorical-reeb-derivation-su2, su2-volume-from-rigidity.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 8960d86265e6); owner card (wording changes); merged.

- 2026-12-29 02:31Z: all six proved and the pages rewritten at cf496fde45: MeanCharacter, CompactGroupCharacter, SU2Mass, GradedDifferentialForms, AlgebraicDeRham, SL2TorusWeights, SL2ContactForm, SL2IdentityCotangent, DeterminantVolume, TorusWeightProjector. KG-UPDATE PASS. Tests running. Ready for the second reading.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at cf496fde45ef: the six examples against `mass_every_item`, `weight_decomposition_every_item`, `contact_every_item`, `identity_every_item`,
`plane_every_item` with `volume_every_item`, and `weight_projector_every_item`. All compile here and use only `propext`, `Classical.choice`, `Quot.sound`.

Agree. Mass: the mean over left translates, the characters, every continuous representation, and `chi_j chi_k`. Weights: right translation is the
side on which the entries of `g^-1 dg` have weights 0, -2, 2, since they change by conjugation with `t`; under left translation they are
invariant, so the correction is right. The indices `f_{+,m-2}`, `f_{-,m+2}` agree with the theorem. Contact form: with `c = i` the coordinate formula of
the theorem is the form on the page, and the four kernel generators are the entries of `g diag(1,0) g^-1` up to sign. Cotangent space, the
determinant form and the Fourier integral agree.

Clause 1, `ex:categorical-point-su2`. The page says that the algebra homomorphisms that respect the involution are the evaluations at `SU(2)`. The
theorem has one direction only: a point of `SU(2)` gives a homomorphism with the right values on the generators. Missing are the involution of `A` and
the converse, that a homomorphism with `f(x_3) = star f(x_0)` and `f(x_2) = -star f(x_1)` comes from `a, b` with `a star a + b star b = 1`.

Clause 2, `ex:categorical-reeb-derivation-su2`. "The description of the kernel needs the positive integers to be units" is false. For `R = Z` it holds,
because `A` is a free `R`-module and `m f_m = 0` gives `f_m = 0`. The exact condition is that no positive integer is a zero divisor in `R`: if `n r = 0` with
`r != 0` and `n > 0`, then `r x_0^n` is in the kernel and has weight `n`. Please prove this equivalence and use it in `contact_every_item` and in
`weight_decomposition_every_item`.

Clause 3, two general sentences outside the theorem that the page names. `su2-volume-from-rigidity` states the determinant isomorphism in every rank, which
is `volume_every_item`, but names `plane_every_item`. `weight-decomposition-su2` states the extension of a grading for every commutative algebra and
monoid, which is `exists_unique_grading`, but names `weight_projector_every_item`. Please put them into the named theorems.

Read again at 49b50aa7b258; the four changed theorems compile here on `propext`, `Classical.choice`, `Quot.sound`. Clause 1 is settled: `identity_every_item`
has the involution for every ring with involution, and a homomorphism respects it exactly when it is the evaluation at a matrix of `SU(2)`. Clause 2
is settled: the equivalence with "no positive integer is a zero divisor in `R`" is in `contact_every_item` and in `weight_decomposition_every_item`, and the
page says it. Of clause 3, the determinant in every rank is settled, in `plane_every_item`.

Clause 3, what is left. The grading by any commutative monoid is now in `weight_decomposition_every_item`, but the page that states it,
`ex:weight-decomposition-su2`, names `weight_projector_every_item`, which has only the grading over the complex numbers. Please add the clause there too, or
let the sentence on the page link to `ex:weight-decomposition-def-su2` and state it on that page.

Settled at 8960d86265e6. `weight_projector_every_item` now ends with the grading of the forms for every commutative ring, commutative algebra and
commutative monoid, in exactly one way. The theorem compiles here on `propext`, `Classical.choice`, `Quot.sound`.
