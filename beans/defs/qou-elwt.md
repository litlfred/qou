---
# qou-elwt
$schema: bean/1.0.0
title: "One Lean theorem for the connection matrix of the ramified binding operator"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T19:35:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21383

Pages: mass-habiro-plancherel/c1-theta-zero-locus-and-pole-divisor.

## Done when
- [ ] The page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 38c21dbe74f4); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at de86804c94ca: `mass-habiro-plancherel/c1-theta-zero-locus-and-pole-divisor` against
`QOU.QBeta.C1Analytic.c1_connection_every_item`. The theorem compiles here and uses only `propext`, `Classical.choice`, `Quot.sound`.

Items 1 to 6 agree with the theorem, with `p = P^2` and `q = P^4`; nothing is assumed that the page does not say. The new text is
right: the theta form is invariant because numerator and denominator both gain `z^2/T` or `-z^2/T`, no numerator vanishes on the two
real orbits, and the four zeros and poles of the cross-ratio are simple. I also followed the steps of the proof by hand: the
recursion of the bracket `B_0`, the residue argument, and the cubic factors that cancel in item 6.

Two clauses, both about words on the page:

1. Item 6 calls the cross-ratio "basis-invariant". It is unchanged when each of the four solutions is multiplied by a constant, and
   not under a general change of basis of the two solution spaces. Say "unchanged when the solutions are rescaled".
2. Item 4 says that `P` is meromorphic and `P(pz) = P(z)` without a domain. `Y_0` uses the series `G_t`, so there `P` is defined for
   `0 < |z| < 1/p` only, and the identity is for `0 < |z| < p^(-2)`, as in Lean. The continuation comes in item 5. Name the domain.

Settled at 38c21dbe74f4, no open clause. I read the difference from de86804c94ca. Item 4 names the domain of `P` and of its
periodicity, as in Lean, and "basis-invariant" is gone from item 6. The Lean files of this page did not change; the theorem was
checked again in a build of this head, on the standard axioms only.
