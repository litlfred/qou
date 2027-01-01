# Does Bring's curve force flavour conductor 7?

Date: 2026-12-27. Thread "Derive why flavour picks conductor 7". Asked: do the new Bring results
(PR #20344 theta characteristics, PR #20292 automorphisms and Weierstrass points, PR #20309
osculating divisors, PR #20199 no-go for Bring's 5) force conductor 7?

## Answer: no

The conductor `N` of `FlavourLevelSelection` is the order of an element of the flavour image `G`
(the image of a crossing). Conductor 7 is the complex primitive case `G = PSL(2,7)`.

Every statement in the four PRs has Bring's automorphism group `S₅` as its symmetry. No element of
`S₅` has order 7, since 7 does not divide 120. So:

* a flavour image that embeds in `S₅`, or any homomorphic image in `S₅`, has no element of order 7
  (Lean `QOU.EightfoldWay.FlavourBringNoSeven.no_order_seven_of_embeds`, `image_order_ne_seven`);
* the theta-characteristic orbits of #20344 have sizes `1, 5, 10, 20, 30, 60` (odd `20+20+20+60`,
  even `1+5+5+5+10+10+10+30+30+30`), all divisors of 120. The number of orbits is 14 = 2 · 7, but a
  count of orbits is not an element of order 7, and nothing in the proof attaches a cyclic group of
  order 7 to them;
* #20309 (osculating planes at Weierstrass points) and #20199 (Bring's `5 = W ⊕ V` gives no natural
  colour object) carry the same `S₅` symmetry and say nothing about order 7.

What Bring's symmetry can carry is the real primitive case `A₅ ⊂ S₅`, conductor 5, which the
selection theorem excludes by requiring a complex (non-self-dual) image.

## The one link that does exist

#20292 proves (Braden–Disney-Hogg, Theorem 3.4) that a surface whose automorphism group is
transitive on its `g³ − g` Weierstrass points is Bring's curve (`S₅`), Klein's quartic (`PSL(2,7)`),
or a genus-3 surface with group `S₄`. The Bring/Klein alternative matches the `A₅` / `PSL(2,7)`
alternative of `FlavourLevelSelection`: conductor 5 with Bring, conductor 7 with Klein's quartic
`X(7)`. So conductor 7 points to Klein's quartic, not to Bring's curve. The framework's genus-4
Bring surface does not select it; a derivation would need a reason for the flavour sector to live on
the genus-3 Klein quartic instead. That is a reading, not proved, and not adopted.

## Lean

`folio/quantum-observable-universe/lean/QOU/EightfoldWay/FlavourBringNoSeven.lean`: `card_perm_five`,
`perm_five_orderOf_ne_seven`, `no_order_seven_of_embeds`, `image_order_ne_seven`. No sorry,
standard axioms, no field, no measured value.
