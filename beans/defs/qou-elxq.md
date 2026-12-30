---
# qou-elxq
$schema: bean/1.0.0
title: "Independence of the axioms of a quantum universe"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T00:57:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21465

Pages: axiom-independence.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 2b8cfa82d975); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 5bc7a8895282, `axiom-independence` against `axiom_independence_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: the trivial coaction is natural, coassociative and counital in every balanced braided monoidal category, with convolution action
`int (x) X`; length-first order is well-founded and the alphabetical order is not; the two traces agree for all `f` exactly when
`nu^2 = id`, over every commutative ring; the twist by `K`; a copairing forces a finite module, and the group algebra of an infinite group;
the truncated polynomial ring with its copairing.

Open:
1. Page, first paragraph and "This is a genuine restriction". The page says that axiom 3 restricts the pair `(C, A)`. The example does not
show this: `a -> lambda(Ka)` on the group algebra of `S_3` is a Frobenius form, but it is not an invariant functional for the Hopf
structure, whose integral is a multiple of "coefficient of `1`" and symmetric. It shows that trace symmetry does not follow from a
Frobenius form. Either say only that, or give a Hopf-Haar example. `O_q(SU(2))` in the category of modules, with `q^4 != 1` and the quantum
integers units, is one: `h(xy) = h(y sigma(x))` with `sigma(alpha) = q^{-2} alpha`, so `sigma^2 != id` on the finite truncations. That
needs item 3 for a bilinear pairing on a finite module instead of an algebra.
2. Page, last sentence: jet thickenings as admissible models. A quantum universe asks that `int(1)` is invertible, but the form "top
coefficient" on `R[x]/(x^n)`, `n >= 2`, has `lambda(1) = 0`. So this example is no Hopf-Haar object. A correct example is the group algebra
of `Z/p` over `F_p`: it is `F_p[x]/(x^p)` with `x = g - 1`, "coefficient of `1`" is a normalised symmetric integral, and it is not
semisimple. Use it, with its Lean statement, or drop the conclusion on models.
3. Lean, item 4: the page says that `K` is a 3-cycle, and the theorem says only that some unit `K` exists. Name it.

Settled at 2b8cfa82d975. Clause 1: item 3 is now for a bilinear form on a module, and item 7 gives the Hopf-Haar example. The Haar pairing
of `O_q(SU(2))` has dual bases on every truncation, and for `N >= 2`, that is spin at least `1/2`, the two traces of some endomorphism differ
for every choice of dual bases, because `nu^2 alpha = q^{-4} alpha` and `q^4 - 1` is a unit. The page names the category, the modules with
the flip, and says that the form on the group algebra of `S_3` is not the Haar integral. Clause 2: the sentence on jet thickenings is gone;
"coefficient of 1" is a two-sided, normalised, symmetric integral of `R[G]`, and `R[G]` semisimple forces `|G|` to be a unit (item 8), so
`Z/p` over `F_p` is an example. Clause 3: item 4 names the 3-cycle. The theorem compiles here on `propext`, `Classical.choice`, `Quot.sound`.
