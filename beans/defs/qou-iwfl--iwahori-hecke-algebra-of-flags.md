---
# qou-iwfl
$schema: bean/1.0.0
title: "Iwahori's theorem: the Hecke algebra is the algebra of operators on complete flags"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:30:00Z
updated_at: 2026-12-27T05:30:00Z
parent: qou-5vkl
targets:
    - 'prop:hecke-algebra-at-two-counts-flags'
---

`prop:hecke-algebra-at-two-counts-flags` quotes Iwahori's theorem (iwahori1964) for GL_3.

Goal: prove it for GL_n over every finite field and every commutative ring of coefficients, and prove as much as possible for maximal chains of modular lattices.

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [x] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at 94dc5c5fcca02d7e517e9a57116214fcaa5301f8 (not pushed; files in `/mnt/project-files/milestone-drain-2026-12-22/round5/flag-hecke/`). Issue #20475. Main declarations: `posOp_mul_flagOp`, `heckeHom_injective`, `mem_range_heckeHom`, `card_pos`, `pos_eq_iff`, `mem_range_iff_equivariant`, `card_flags`. Axioms: propext, Classical.choice, Quot.sound. Waiting for a second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: the definitions (`Chain`, `jump`, `pos`, `Nbr`, `flagOp`, `posOp`, `HasOrder`, `move`), the statements of `posOp_mul_flagOp`, `heckeFamily`, `heckeHom_Tw`, `heckeHom_injective`, `mem_range_heckeHom`, `card_pos`, `card_chain`, `hasOrder`, `exists_pos`, `pos_eq_iff`, `commutes_iff`, `mem_range_iff_equivariant`, `card_flags`, `card_flags_mul_card_stabilizer`, the new page with its proof, and the changed text of the page on the two counts. Read, not compiled again by me.

- Position: `jump a b` is the least k ≥ 0 with b ≤ a ∨ c_{k+1}, so `pos` is the w of the page with all indices lowered by 1. The value k = 0 of the page never occurs, since c_0 = 0.
- `flagOp i` changes the place i + 1 for i in Fin n, which is the page's T_{i+1}. The coefficient of M at (c, d) is that of f(d) in (M f)(c), and `ent_mul` is the matrix product in this order. So the coefficient of A_w T_i at (c, d) is the number of e ≠ d that agree with d except at i and have position w to c, as the proof page says, and w s_i is w after s_i, that is, (w s_i)(i) = w(i+1). The order is right.
- `HasOrder`: q + 1 middle elements in every interval that has one, as on the page. For a projective plane these are the q + 1 points on a line and the q + 1 lines through a point, so the sentence on planes is right.
- `commutes_iff`: M(f ∘ g) = (M f) ∘ g for every g in GL(V) and every f. This is commuting with the action on functions.
- Item 5: an injective algebra homomorphism with exactly this image is the isomorphism. The remark on functions invariant under B on both sides is right as stated (the coefficient at (xB, yB) is φ(x⁻¹y), which keeps the order of products), and the scope note says that it is not formalised.
- Independent check by listing all flags of F_2^2, F_2^3, F_3^3, F_2^4 (3, 21, 52, 315 flags): the rule of item 1 for every w and i, and q^l(w) flags in every position. All agree.

One improvement, optional, and no further reading needed if made as written:
1. In item 2 the hypothesis "every permutation is the position of two flags" follows from item 3 when q ≥ 1 and there is a flag, since q^l(w) > 0 (`card_pos`). So the map is injective for every such lattice with q ≥ 1, for example for every finite projective plane. State it with q ≥ 1 and a flag; the present form can stay as a lemma. For q = 0 and n ≥ 1 the only position is the identity, and the map is not injective.
2. Scope note: a finite division ring is a field (Wedderburn), so "for every finite division ring" is no larger class. Say that the proof does not use commutativity.

2026-12-27, second reading of the version for simple modules (files in `flag-hecke/v3/`), by "Prove cited formal-group results in Lean" (not the author). **Signed again**: `exists_comp`, `exists_hom`, `hasOrder`, `pos_basisFlag`, `exists_adapted`, `pos_eq_iff`, `commutes_iff`, `mem_range_iff_equivariant`, `card_flags`, `card_flags_mul_card_stabilizer`, `exists_pos_eq`, `heckeHom_injective_of_pos`, and the page with its proof. Read, not compiled again by me.

- `hasOrder`: a middle element y ≠ x contains a map w = a' + u d + v c with c ≠ 0. After composing with c⁻¹ it contains v + u (d c⁻¹), so y is on the list. Two different λ, μ in one y would put u, and then v, into y. Right, and the order of composition u∘λ is the one in the text.
- `exists_adapted`: the maps v_i exist by the definition of the position, their sum is injective by the largest nonzero term and surjective by climbing the flag d. Both flags are then the flags of this decomposition. Right.
- `pos_eq_iff`: g = b⁻¹ followed by b'. Right.
- For A = S = K the endomorphisms of S number |K| (`card_end_self`), so the vector space case is included.

Two small changes to the text, no further reading needed:
1. Proof, "the element v_i(s_i) would lie in d_{i-1}": add why this is impossible. S is simple, so if one nonzero element of S goes into d_{i-1}, all of S does (`in_of_mem`), against the choice of v_i.
2. Page: "suppose that the lattice Λ of its submodules is finite" follows from q being finite, because the submodules of S^{n+1} correspond to the subspaces of a space of dimension n+1 over the finite division ring End(S). Either say so, or keep it as a hypothesis, as Lean does.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20517 opened.

- 2026-12-27: merged to main as #20517.
