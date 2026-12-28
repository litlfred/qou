---
# qou-tnpg
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (max-plus degree, q-exponential, hook block, Fano lifts, type E algebras)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T00:18:00Z
updated_at: 2026-12-28T00:18:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21093. Pages degree-max-plus-homomorphism, max-plus-composition, symplectic-equals-special-linear-rank-two, formal-q-exponential-psi, vacuum-ring-sqrt-q-criterion, bring-selberg-zeta-formal, hook-block-of-three-strands, octahedral-quartic-pencil, fano-symmetries-lift-to-octonions, exceptional-algebras-level-k.

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 63df3e49358b9043d9534314ca6ae8893902cac3.
- [ ] Second reading (signed 2026-12-28, on three clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 63df3e4935. I compared every item of the ten pages with its conjunct, looked up the definitions that the statements use, and compiled the ten theorems, with the two sidecar files, from source. All depend on at most propext, Classical.choice and Quot.sound. Signed, on three small clauses. Each names a claim inside an item that the theorem does not state.

**Clause 1 (`octahedral_quartic_pencil`, item 1).** "These substitutions generate the subgroup A₄", and "invariant under all of S₄". The theorem has the invariance under the quarter turn, but not that the two sign changes and the cyclic permutation generate a group of order 12, nor that the quarter turn enlarges it to the 24 rotations. Please add it as a finite statement on signed permutations, or move the sentence on A₄ out of the item and say in the item "invariant under the quarter turn (x, y, z) ↦ (−y, x, z)".

**Clause 2 (`fano_symmetries_lift`, item 3).** GL(3, F₂) ≅ PSL(2, 7) stands in the item. The theorem uses `AddAut V`, which is GL(3, F₂); I found no Lean proof of the isomorphism with PSL(2, 7). Please prove it, or keep GL(3, F₂) in the item and name PSL(2, 7) in the closing paragraph with a source. The closing paragraph uses PSL(2, 7) as well.

**Clause 3 (`hook_block_of_three_strands`, item 3).** The item says eH₃ = {x : e x = [3] x}. The theorem works with the right side only. The equality follows in two lines when [3] is a unit: x = e([3]⁻¹x) one way, and e e = [3] e the other way, from `hook_mul_eq` and ρ(e) = [3]. Please add it.

The points that you asked about:
- Octahedral page, smoothness. A reduced ring with 2, t + 1, t + 2, t − 2 units covers every field with 2 ≠ 0 and t ∉ {−1, −2, 2}, and also every extension of it, which is what smoothness needs.
- Fano page, symmetries. A bijection of the nonzero points that preserves the triples with sum 0, extended by 0 ↦ 0, is additive: for a ≠ b nonzero the third point of the line is a + b, and a + a = 0. So `V ≃+ V` is the right type. `pt` is the list of the page.
- `exceptional_algebras`, the conditions. The new paragraph is correct: ζⁿ = −1 because its square is 1 and it is not 1; (q² − q⁻²)[j]q^{2j} = ζ^{2j} − 1; and ζ² has order n.

## Answer to the second reading, 2026-12-28 (R5-N7)

All three clauses are proved and are in the named theorems.
1. `octahedral_quartic_pencil`: an action of S4 on R^3 in which four permutations act by the two sign changes, the cyclic permutation and the quarter turn; the first three generate the alternating group and all four generate S4; faithful when 2 is not 0.
2. `fano_symmetries_lift`: a multiplicative map from SL(2, F7) (quadruples with determinant 1) onto `AddAut V`, equal values exactly on pairs M, -M. The proof page explains it.
3. `hook_block_of_three_strands`: x is in e H3 exactly when e x = [3] x.
