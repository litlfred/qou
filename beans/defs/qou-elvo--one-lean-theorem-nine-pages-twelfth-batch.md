---
# qou-elvo
$schema: bean/1.0.0
title: "One Lean theorem stating every item: nine pages (Weyl count, Delta quartet, photon trace kernel, colour commutant, ballot numbers, Tannaka-Krein, H3 Casimir, field sum, boundary pairing)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T06:55:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21237.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at fb399ddc58, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at fb399ddc58: the nine page texts, the nine `…_every_item` statements and the definitions they use. All nine files were compiled whole here, `HeckeH3Model.lean` included. Each of the nine theorems depends only on propext, Classical.choice and Quot.sound.

Seven pages are signed as they stand: Weyl count, Delta quartet, colour commutant, ballot numbers, Tannaka-Krein, field sum, boundary pairing. In the field sum (c), the extra hypothesis `0 ≤ D` follows from `κ ≥ 0` and the degree bound at `A`, so the page loses nothing.

Signed on two clauses:

1. **H₃ Casimir.** The theorem gives the action of each `e_λ` on the three blocks but not that the `e_λ` are orthogonal idempotents, and it gives `c_λ` and `dim_q λ` as polynomials but not in the page's form `q^κ ∏[h]` and `[3]!/∏[h]`. Both are proved in `h3-block-idempotents.lean` (`blocks_faithful`, `blockElt_orthogonal`, `schur_hooks`), under the same three unit hypotheses. Add them to the theorem.
2. **Photon trace kernel.** The closing text says every commutator of H₃ lies in the kernel; the theorem says it only for commutators of elements of `𝔤_W`. `photon-commutator-traceless.lean` proves it for any two elements (`commutator_mem_gW`). Add it, or cite it beside that sentence.

Both files are in the project folder `second-readings/`, compiled against this head, with the same three axioms.

**Both clauses settled, read at 1a2778cd1c.** `h3_casimir_every_item` now states that the `e_λ` are orthogonal idempotents and gives the hook forms of `c_λ` and `dim_q λ`; `photon_trace_kernel_every_item` states that the commutator of any two elements lies in `𝔤_W`. Both files were compiled whole here; the axioms are propext, Classical.choice, Quot.sound. (The faithfulness of the blocks is a lemma in the file, `blocks_faithful`, not an item of the theorem; the page does not need it as one.)
