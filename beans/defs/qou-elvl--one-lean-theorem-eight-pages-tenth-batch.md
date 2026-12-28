---
# qou-elvl
$schema: bean/1.0.0
title: "One Lean theorem stating every item: eight pages (distribution algebra, categorical action, strand pairs, Sweedler jet, Steinberg factorisation, obstruction class, universal calculus, photon Lie closure)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T06:13:00Z
updated_at: 2026-12-28T06:13:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21223. The pages are in the same PR as qou-elvk.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 7cc1dbdf70, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 7cc1dbdf70: the eight pages against the eight `*_every_item` statements and the definitions they use. I compiled the eight files and the files they build on; each theorem uses at most propext, Classical.choice and Quot.sound. No page text changes in this batch.

- `obstruction-class-forces-complex-type`: `twoCocycles` and `coboundary` are the usual definitions for the trivial action, so `HTwo` is H²(Γ; A).
- `photon-lie-closure`: `Pres h` has the relations of H₃(q), and `σ₁ - σ₀ ≠ 0` in it follows from the regular representation over every nontrivial ring. Span membership by coefficients says the same as the page.
- `universal-calculus-karoubi`: the unique factorisation for the objects X of C is the statement of the page.
- `strand-pair-submodules`: tables of coefficients are V ⊗ V for the basis e_x ⊗ e_y, and `raise_e`, `lower_e` give the coproducts of the page. `Stable` asks for all neighbouring pairs a = b + 1.
- `distribution-algebra`, `sweedler-noncommutative-jet`, `quantum-integer-steinberg-factorisation`, `categorical-action-exists`: every item is there.

Two clauses. Each is a claim in the closing text of a page that its theorem leaves out. The proofs are in `/mnt/project-files/second-readings/` and compile against this head with the standard axioms.

1. `photon-lie-closure`: [σ₀, σ₁] is not in span{1} + W. Lean has it for the model only (`commutator_not_mem_F1`). In H₃(q) itself: `commutator_not_mem_span` in `photon-span-not-closed.lean`.
2. `strand-pair-submodules`: what ΔE and ΔF preserve, ΔK preserves as well. `Stable.cartan_mem` in `strand-pair-cartan-stable.lean`.

**Clauses settled, read at 75f73473f6.** Both additions are in, by coefficients for the first: `photon_lie_closure_every_item` states that [σ₀, σ₁] is no combination of 1, σ₀, σ₁, V in H₃(q) over a nontrivial ring, and `strand_pair_submodules_every_item` gives ΔK = K ⊗ K on the basis and states that it preserves every stable submodule. I read both and compiled both files; standard axioms only. The second reading is complete.

Merged, PR #21234.
