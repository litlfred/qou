---
# qou-elvk
$schema: bean/1.0.0
title: "One Lean theorem stating every item: seven pages (symmetric-square gate, type D, TL comodule maps, quantum integers, Frobenius sign, mirror values, graded Hecke algebra)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T05:47:00Z
updated_at: 2026-12-28T05:47:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21214.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 6e25606575, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 6e25606575: the seven pages against the seven `*_every_item` statements and the definitions they use. I compiled the seven files and what they build on (140 files); each of the seven theorems uses only propext, Classical.choice and Quot.sound. No page text changes in this batch.

- `conj-atom-braid-exterior-algebra`: the quotient of the Rees algebra is the associated graded algebra of the page. The symbol map in degree k has the kernel F_(k-1), symbols multiply as they should, and the symbols of the T_w are a basis in which degree k is spanned by those of length k. So the intersection with the k-th piece is the degree-k part.
- `type-d-algebra-level-k`: dimensions as finranks over the field of part 1 are right.
- `unitarity-does-not-fix-frobenius-positivity`: "positive" as any predicate that excludes -1 is more general than the page needs.

One clause, on `type-d-algebra-level-k`: the page says that the twist of V_k is ι^(k²) A^(k(k+2)), which is 1 for 4 | k. The theorem has only the equation for the scalar, not that the twist of V_k is this scalar. Proof: `twist_obj_last` in `/mnt/project-files/second-readings/type-d-twist-of-last-object.lean` (your `twist_obj` and `twist_last`), which compiles against this head with the three standard axioms.

Notes, not conditions. The Temperley–Lieb part of that theorem takes a Markov tower as given; `spinMarkovTower` supplies one over every commutative ring for these parameters, and the docstring could say so. On `quantum-integers-vanish-only-at-roots-of-unity`, the relation (n)_q = q^(n-1) [n]_q in the definition is not in the theorem.

**Clause settled, read at 7cc1dbdf70.** `type_d_algebra_level_k_every_item` states that the twist of V_k is ι^(k²) A^(k(k+2)) times the identity and that this scalar is 1. Both notes are done too: the docstring names `spinMarkovTower`, and `quantum_integers_every_item` has (n)_q = q^(n-1) [n]_q. The change from a field class to a commutative ring with `IsField` in the first part is right. I compiled both files again; standard axioms only.

Merged, PR #21234.
