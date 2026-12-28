---
# qou-dsce
$schema: bean/1.0.0
title: "Descent projection items and uniqueness of quantum characteristic classes"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T21:45:00Z
updated_at: 2026-12-28T01:04:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21029.

- `prop:descent-eigenspaces`: `descentProjection_split`. Item 1 corrected: lifts commute exactly when the originals do.
- `prop:quantum-characteristic-classes-unique`: `MathlibExt.FibredGerbe.CentralExtension.obstructionClass_wellDefined`, for central extensions of gerbes on a site with a final object.

## Done when
- [x] Lean and pages.
- [x] Second reading (signed 2026-12-27, condition settled; lifting criterion also signed); owner card; merged.

2026-12-27: head f8bb617e6b39fc01c363c1fb7c82dac7bd955ec3; card and second reading asked.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at f8bb617e6b: both pages, both proofs, the old versions, the Lean files, and the pages they rest on. `descentProjection_split` and `obstruction_class_unique` were recompiled from source; both use only propext, Classical.choice, Quot.sound.

**descent-eigenspaces: signed.** The new item 1 matches the algebraic filter remark, which defines bosonic by [F_A, α] = 0 and fermionic by [F_A, α] ≠ 0. The old claim that every lifted mode commutes with the curvature was false; the equivalence is right in both directions, because lifting is multiplicative and injective. The page speaks of the lift of the curvature, not of the curvature at level n+1, which is correct. The kernel is zero exactly when ℓ∘r = id, shown by the transient element id − ℓ∘r. The lift and descent maps agree with the descent lemma. No other page that names bosonic modes uses the old claim.

**quantum-characteristic-classes-unique: signed on one condition.** Items 1 to 3 and their proofs are right and match the Lean, including the sign of δ. In item 3, h_j g_jk = g'_jk h_k makes h̃_j ξ_jk h̃_k⁻¹ a lift of g'_jk with the same cocycle. In item 2, h_j = g_{ρ'(j)ρ(j)} goes from the ρ restriction to the ρ' restriction. The Lean takes arbitrary morphisms V_j → U_{r(j)} and evaluates on all T over the members, so it covers refinements on any site, with or without fibre products; surjectivity of 𝓔 → 𝓖 is not assumed.

Condition: the last paragraph concludes for every object x_n of 𝔊_n, but the items treat only an extension given by one central extension of sheaves of groups 𝓑 → 𝓔 → 𝓖 on the whole site, with lifts on the overlaps. For the general central extension of gerbes in the definition, an object x makes 𝔊 neutral, but 𝔊' need not have a global object, so there need be no global 𝓔: the ξ are then isomorphisms between local lifts of x, not sections of one sheaf. Lifts on overlaps may also exist only after refining the overlaps. Either limit the conclusion to objects given by such data, or prove the items for isomorphisms in the gerbe (the same computation works there, in a groupoid with central 𝓑).

2026-12-27: head f3a8b35fae0d7c2d7f1956b06597e2ea61ed98aa; the condition of the second reading is met by proving the statement for gerbes.

**Condition settled, read at f3a8b35fae.** The proposition is now stated and proved for a central extension of gerbes on a site with a final object, with local lifts and isomorphisms on the overlaps, so no global 𝓔 is needed, and the last paragraph names the existence of isomorphisms on whole overlaps as an assumption. `obstructionClass_wellDefined` and everything it imports from MathlibExt were recompiled; only propext, Classical.choice, Quot.sound. Item 1 (existence, uniqueness and the cocycle identity in this order of composition), the three steps of item 2, and the common refinement all match the Lean. For left torsors the order ξ_βγ ξ_αβ gives the same cocycle as ξ_αβ ξ_βγ on the existence page. Both pages are signed.

One clause still to add, because another page relies on it: `prop:quantum-characteristic-classes-exists` puts κ(g) in Ȟ²(I, 𝓑) of one cover and refers here for independence of the lifts. Item 2 states equality only in the direct limit. The first step of the proof gives the stronger fact for one family of local lifts, that the cocycles are cohomologous on the cover itself (`Gluing.rel_of_represents`); the statement and the Lean theorem should say it. The attestations of the four blocks still name the removed theorem `obstruction_class_unique`.

2026-12-27: head 132f037f81f6a71f9a6910278be3d1ad0dcd1bd7; also `prop:yekutieli-lifting`, `gerbe_lifting_criterion` (second reading asked). The other two pages are signed.

**Read at 132f037f81.** Both small points are in: item 2 of the uniqueness statement is the equality on one cover, and the Lean theorem has it as a conjunct.

`prop:yekutieli-lifting` with its proof, and the last sentences of `def:yekutieli-lifting-condition` and `rem:yekutieli-lifting-condition-cases`: **signed.** `gerbe_lifting_criterion` was compiled; only propext, Classical.choice, Quot.sound. Nothing dropped was needed. Gluing of objects on a cover is part of 𝔊' being a stack. The comparison of an arbitrary lift with the chosen local lifts holds after a refinement, because isomorphisms lift locally, and a class in the limit over covers may be computed there; it was needed only while one cover was fixed. The remaining assumption, local lifts with isomorphisms on whole overlaps of some cover, is what defines the class, and the page states it. The proof is right in both directions; the refinement on which c becomes a coboundary is needed and is mentioned.

Suggestions, not conditions: (1) the definition says "for every object x", so "satisfy the condition at x_n" is not yet defined; add to the definition "the condition holds at x if this is so for the object x". (2) The definition places κ(x) in H²(𝒮, 𝓑), the criterion in Ȟ²; the map Ȟ² → H² is injective, so vanishing means the same in both, and one sentence could say so. (3) `brings-is-qou-verification` item 3 says without restriction that central extensions of gerbes satisfy the condition; it should name the objects that have such local data.

**e28935ebd5.** The changes after 132f037f81 were read: they are the three suggestions, and they are right, including the reason for the injectivity of Ȟ² → H². The signature stands.
- 2026-12-27: signature stands at e28935ebd5. PR #21050.

Merged as PR #21050 on 2026-12-28.
