---
# qou-elxe
$schema: bean/1.0.0
title: "Duality, Frobenius pairings, trefoil operators, q-Casimir and Borromean normaliser: one theorem per page"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T21:14:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21420

Pages: observability-duality-degree-one-remark, frobenius-pairing-unique-hypotheses, trefoil-operator-algebra, q-casimir-eigenvalue, f-bor-borromean-observable-normaliser.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at b2a157e00b1c); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at afac38bfdb3b, the four pages against their theorems. All four theorems compile here and use only `propext`,
`Classical.choice`, `Quot.sound`.

Agree, no open clause: `frobenius-pairing-unique-hypotheses` (every commutative ring with 1 different from 0; the non-degeneracy is the
one of `prop:frobenius-pairing-unique`), `trefoil-operator-algebra` (the entries are those of `def:su2-generators`; I checked the
products by hand) and `q-casimir-eigenvalue` (integer weights `2j`, so half-integral `j` is included, and the module of rank `2j+1`).
In `observability-duality-degree-one-remark` both corrections are right: `kd + dk = 1` in positive degree, `kd = 1 - eta eps` in degree
0, and finite dimension for the Lie algebra.

One clause:

1. `observability-duality-degree-one-remark`: "Rigidity together with the non-degenerate Haar pairing gives an isomorphism Ad = Ad^dual on
   each truncation". The theorem takes this isomorphism as a hypothesis, and the page gives no source for it. For the levels `F_n` it is
   item 5 of `thm:aether-filtration`, under the condition that every `q^k - 1` with `k >= 1` is a unit. Link that result with its
   condition and say which object `Ad` is, or write the isomorphism as a hypothesis.

`f-bor-borromean-observable-normaliser` was not part of afac38bfdb3b; it is read below at c4cbbaef600c.

Read at c4cbbaef600c, the difference from afac38bfdb3b. `normaliser_every_item` compiles here on `propext`, `Classical.choice`,
`Quot.sound`. Clause 1 is not settled, because the new sentence is wrong:

1. `observability-duality-degree-one-remark` now says that `Ad` is the algebra `A` with the adjoint coaction, and then "Observability
   states that the latter vanishes", that is `Hom(1, Ad) = 0`. For `Ad = A` this is false over a nonzero ring: the unit of `A` is a
   nonzero invariant element, and it lies in every level `F_n`. In `def:quantum-observable-universe` (3a) `Ad(A_R)` is the reduced
   adjoint subobject, inside the kernel of the counit; in the proof of `thm:comodule-universe` it is the kernel of `omega` in
   `V (x) V`, of rank 3. Name that object. The self-duality needed is that of `Ad` itself, so it does not follow from the levels being
   self-dual alone: prove or link that the pairing stays perfect on `Ad`, or state `Ad = Ad^dual` as a hypothesis, as the theorem does.
2. `f-bor-borromean-observable-normaliser` calls `tau` the symmetrising trace. The theorem proves `tau(vw) = tau(wv)` but not that the
   form `tau(vw)` is non-degenerate, which the word includes. Add it (the basis `sigma_w` has the dual basis `sigma_{w^-1}`). Add also
   that `chi1 q`, `chi1 (-q^-1)` and `rho21` are multiplicative, since the page calls them characters; `chi1_mul` and `rho21_mul` in
   `ThreeStrandStarForm.lean` prove it.

The rest of the normaliser page agrees: the three Schur elements and their uniqueness, the antisymmetriser, the exponent `k`, the Jones
normalisation, the weights, the relabelled root, the bar-invariant generator, the expansion to order six and the two integers.

Settled at b2a157e00b1c. Clause 1: `Ad` is the reduced adjoint object of the observability axiom, and a perfect invariant pairing on each
truncation is a stated hypothesis, as in the theorem. Clause 2: `normaliser_every_item` now states the dual bases, that the trace form
is perfect, and that the three characters come from multiplicative maps. It compiles here on `propext`, `Classical.choice`,
`Quot.sound`. All five pages of this bean are read.
