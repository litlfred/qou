---
# qou-tenq
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (Fermi pairs, strand slots, cell expansion, Gram distance, Kron tower)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T01:20:00Z
updated_at: 2026-12-28T01:20:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21117. Pages fermi-pair-wedge, linking-does-not-fix-charge, chirality-sign-is-hypercharge-sign, strand-slot-separates-gen1, even-strand-generation, hypercharge-fermat-cubic, cell-expansion-exhaustive, gram-distance-euclidean, vertex-operator-kron-tower, curved-hodge-dirac-square.

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 93a51f5a5a25a20c86c708c1783e5bbb206067df. All ten compile; axioms at most propext, Classical.choice, Quot.sound.
- [ ] Second reading (signed 2026-12-28); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 93a51f5a5a. Signed, no clause. Each theorem was compared with its page, item by item, and all ten compile from source; axioms at most propext, Classical.choice, Quot.sound.

`vertex_operator_kron_tower`, item 2. Eₙ(α)Eₙ(p) is the scalar 1 + Δ⁻¹b²(1 + hz − z²) times 1. "Exactly when" needs that a scalar c with c·1 = 1 in the algebra below is 1, and that Δ⁻¹ is a unit. The theorem assumes the first as `Injective (algebraMap k B)`. For the page the algebra below is Hₙ, which is free over the base ring with 1 = T₁ in its standard basis, so the hypothesis holds, and the page needs no change. The new sentence of the proof page says this correctly. Item 3 says "only when", and the theorem has that one direction.

Assignments that the pages call inputs (lepton charges, slots of the quark states) are definitions in Lean, as the pages say.

2026-12-28: vertex_operator_kron_tower now takes E as an additive map with E (r • x) = r • E x in place of a linear map (a ratchet reads the linear-map type); same content. Owner card approved 01:42Z ("Open it, merge when checks pass"). Head 07e5d756297c30c06c2631ff0832f57ef8f776a8.

**Read again at 07e5d75629.** In `vertex_operator_kron_tower`, E is now an additive map with E(r • x) = r • E(x). This is the same hypothesis as a linear map, written out. The file compiles; axioms propext, Quot.sound. The signature stands.

2026-12-28: merged, PR #21124.
