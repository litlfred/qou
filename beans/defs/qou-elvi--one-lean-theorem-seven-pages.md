---
# qou-elvi
$schema: bean/1.0.0
title: "One Lean theorem stating every item: seven pages (sorting, coend ribbon, bar involution, aether shunt, Bring H1 mod 2, face Laplacian, core Levi)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T04:48:00Z
updated_at: 2026-12-28T04:48:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21185.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 11d432f187, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 11d432f187: the seven pages against the seven `*_every_item` statements and the definitions they use. I compiled the seven files, the files they build on and three files that import the Bring ones; each of the seven theorems uses only propext, Classical.choice and Quot.sound. Signed for `sorting-color-energy`, `polynomial-bar-involution`, `aether-shunt-forced`, `bring-h1-mod-two`, `bring-face-laplacian-spectrum` and `core-levi-form` as they stand. The reading of item 2 of `sorting-color-energy` (a vector of the second eigenspace that lands in the first is sent to 0) and the contact criterion at a point are right.

Two clauses, both on `coend-ribbon-functional`:

1. The page calls r *the* form through which the braiding acts. The theorem says that r is such a form, not that it is the only one. Proof: `rForm_unique` in `/mnt/project-files/second-readings/coend-universal-form-unique.lean`.
2. Item 1 says "isomorphism of algebras". The theorem has the bijection and the products, but not that the map is linear and sends the counit to the identity. Proof: `act_linear` in the same file.

The file compiles against this head with the three standard axioms. No page text has to change.

Note, not a condition: on `bring-face-laplacian-spectrum` the list of eigenvalues with multiplicities, and the remark on spanning trees, stand in the text after the statement and are not in Lean. The theorem proves the minimal polynomial, the traces and the unique solution of the trace equations.

**Clauses settled, read at 093e4e0f3b.** The theorem on `coend-ribbon-functional` now says that r is the only form through which the braiding acts, and that the map of item 1 is linear and sends the counit to the identity. I compiled the file at this head; the theorem uses only the three standard axioms. The other Lean and page changes of this branch are the ones read at 11d432f187.

Merged, PR #21212.
