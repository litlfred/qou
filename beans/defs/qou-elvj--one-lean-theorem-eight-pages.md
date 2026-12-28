---
# qou-elvj
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eight pages (q-heat, fibre functors, singlet criterion, braid labellings, strand count, Hecke at two, hypercharge sign, closure order)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T05:32:00Z
updated_at: 2026-12-28T05:32:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21205.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 75af8c75d0, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 75af8c75d0, the changes against 1eee0659fc: the eight pages against the eight `*_every_item` statements and the definitions they use. I compiled the eight files and what they build on, and two files that import the hypercharge file (not the importers of `ClassicalMarkovTrace` and `SpecialUnitary`, where only new theorems were added). Each of the eight theorems uses only propext, Classical.choice and Quot.sound.

- Item 4 of `fibre-functors-from-forms`: `formOf` and `coformOf` are the right reading. They pass through the tensor and unit isomorphisms of the functor, so they are its values on the cap and the cup in the basis b.
- `classical-closure-order`: the cost as points minus cycles, with fixed points counted, and as the least number of transpositions, is what the page says.
- The changed Scope sentence of `hecke-algebra-at-two-counts-flags` is true.

One clause, on item 1 of `fibre-functors-from-forms`: the page gives F(cap)(e_a ⊗ e_b) = E_ab. The theorem gives the values in some coordinates of F(2) that are not tied to the tensor structure of F, and only says separately that a tensor structure exists. It should say that the `formOf` and `coformOf` of F in a basis are E and its inverse, the same reading as in item 4. Proof: `formOf_formFunctor` in `/mnt/project-files/second-readings/form-functor-values.lean`, which compiles against this head with the three standard axioms. No page text has to change.

**Clause settled, read at c6e1c62a94.** Item 1 of `fibre_functors_from_forms_every_item` now gives a monoidal functor and a basis in which `formOf` is E and `coformOf` is its inverse. I compiled the seven modules of the batch at this head; this theorem uses only the three standard axioms. Among the files of the batch, only this Lean file differs from the head read before.

Merged, PR #21219.
