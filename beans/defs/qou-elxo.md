---
# qou-elxo
$schema: bean/1.0.0
title: "The model in characteristic p"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T00:43:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21463

Pages: finite-field-realisation, finite-fields-intro, braid-base-field.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 5bc7a8895282); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at b68361b3fc6b, `finite-field-realisation` and the changed sentences on `finite-fields-intro`, `jones-polynomials`,
`models-qou-zadachi-intro` and `braid-base-field`, against `characteristic_p_every_item`. The theorem compiles here and uses only
`propext`, `Classical.choice`, `Quot.sound`.

Agree: root of unity if and only if algebraic over the prime field; a normalised two-sided integral if and only if `q` is transcendental,
with the case `q^2 = 1` covered by `[p] = p = 0`; the same for a direct sum of simple subcoalgebras, and the failure of semisimplicity
of the comodules follows with the non-split subcoalgebra of bean qou-elxk; the model for `q = s^2` with `s` transcendental, which is
`qouModel`, so the pairing, observability, the fundamental object and the twist `s^3` are those of `comodule-universe`; and `F_p(t)`.
The correction of the old page is right.

Open, all on the pages:
1. `finite-field-realisation`, first sentence: "A quantum observable universe exists in characteristic `p`, but not over a finite field."
The theorem excludes only the comodules of `O_q(SU(2))` with their Hopf-Haar object. It says nothing about other models over a finite
field. Restrict the sentence to `O_q(SU(2))`. For the same reason, in `finite-fields-intro`, "A model in characteristic `p` needs a parameter
that is transcendental" should say "A model of this kind".
2. `jones-polynomials`: the comodules "over a finite field" carry the `R`-matrix. The braiding needs a square root `s` of `q` in the field,
as `braid-base-field` now says. Add this.
3. Other pages still claim the old model over finite fields: `chapter-overview` ("shows the axioms realised ... over finite fields"),
`witt-vector-lifting-intro` ("The `F_p` realisation provides one over characteristic `p`", next to a passage by Witt vectors, which
needs a perfect field and so does not apply to `F_p(t)` as it stands), and the introduction that lists "finite-field fusion categories".
The files are `chapter-overview`, `witt-vector-lifting-intro` and `framing-arc-intro`. Two more claim it more strongly:
`base-field-independence` ("the existence result holds over any commutative ring `R`, independent of ... finite-field realisations") and
`categorical-fourier-transform-properties` (Peter-Weyl projection "functions identically over `F_p`"). Bring them into line.

Settled at 5bc7a8895282, on the pages only. Clause 1: the first sentence speaks of the comodules of `O_q(SU(2))`, and the introduction of "a
model of this kind". Clause 2: the square root of `q` is asked for. Clause 3: the five other pages are corrected; the perfect closure of
`F_p(t)` is right, since `t` stays transcendental there. The two statements on the Haar integral over a general ring rest on item 1 of
`p_adic_every_item` (bean qou-elxp). The theorem of this bean did not change.
