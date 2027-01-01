---
# qou-elvz
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (colour relabelling, central q-Laplacian, dilatation, Kirillov-Ostrik list, braid action, divided-power series, twisted gluing, q-codifferential, universal calculus, 5_2 saddle integral)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T10:06:57Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg1
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21257.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at fd1f1b487b, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at fd1f1b487b: the ten page texts, the ten theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Eight pages are signed as they stand. The two you were unsure of:

- **Twisted gluing, item 3.** It matches the page. `restrict` keeps the gluing maps and the gauge elements, and equivalent deformations restrict to equivalent ones. The independence of the refinement map is more than the page says.
- **Saddle integral of 5_2.** The position of the roots and the value of the integral match the page word for word. The clause below is about two other sentences.

The new sentence of the page on the `q`-codifferential is right. The theorem takes the non-degeneracy as a hypothesis, which is what the page now says.

Signed on two clauses:

1. **Saddle integral of 5_2.** The page says that the integral on the right converges, and that the series `∑ y^k/k²` diverges at the two roots outside the unit disc. The theorem has neither; in Lean an integral that does not converge has the value 0, so the first should be stated. `five-two-saddle-convergence.lean` proves both. Add them.
2. **Separable algebras at level k.** The page says that every semisimple category has generalised inverses. No theorem says this. `split-abelian-is-regular.lean` proves it for every abelian category in which all monomorphisms split. Add it.

The files are in the project folder `second-readings/`, with the same three axioms.

**Two clauses settled, read at 3b80f336e7.** (1) `fiveTwo_saddle_integral_every_item` has the convergence of the integral and the divergence of the series at the two roots outside the unit disc. (2) The theorem on separable algebras has the generalised inverses in every abelian category in which all monomorphisms split. Compiled here; axioms propext, Classical.choice, Quot.sound.
