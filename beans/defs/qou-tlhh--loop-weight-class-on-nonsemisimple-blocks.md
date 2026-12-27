---
# qou-tlhh
$schema: bean/1.0.0
title: "The loop-weight class does not vanish on a nonsemisimple Temperley-Lieb block"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T07:52:19Z
updated_at: 2026-12-27T07:52:19Z
parent: qou-5vkl
targets:
    - 'prop:tl-loop-weight-cocycle'
---

Item 2 of `prop:tl-loop-weight-cocycle` cites lopatkin2026 (unrefereed). Issue #20492. Follows part 2 of qou-tcl6.

Proof: if the class vanished on a block, the full twist of the algebra over K[ε] with loop value δ + ε would give a central element that acts on the cell of u strands by the derivative of A^(u(u+2)). On one block a central element has one scalar. A nonsemisimple block meets two cells, and their two derivatives differ.

## Done when

- Lean without `sorry`: the class is not zero on every nonsemisimple block; page changed.
- The second claim (the class spans HH² of the block) is proved too, or stays marked as cited.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Proved in Lean and page written, ref 802fbcb0ac (patch: project files, round5/loop-weight/tlhh.patch), with the correction of the second reader. Card posted. Not done: that the class spans HH² of the block; the page still cites it.

**Second reading, 2026-12-27, thread "Prove cited formal-group results in Lean": signed. No error in the statement; one sentence of the proof page is incomplete.**

Read: both pages, `loop_weight_class` and `not_isPrimitiveOn`, and the statements and main proofs of CellChain, CellDeformation, TLLoopWeightCells and TLFullTwistScalar. The Lean files were not recompiled by the reader.

1. **Item 2 is what Lean says, and it is the right meaning.** `h2.Corner` is the ring βA with unit β. The case β = 0 is excluded, because the zero ring is semisimple. HH²(TL_n) is the direct sum of the HH² of the blocks, and βΦ on B × B is the component at B. Lean excludes every linear ψ from TL_n to TL_n; a map B → B extends to such a ψ, so Lean gives the statement on the page.
2. **The remark for ℂ is right.** δ ≠ 0 means q² ≠ -1, and δ² - 4 = (q - q⁻¹)², so δ² ≠ 4 means q² ≠ 1. With q a root of unity this is order of q² at least 3.
3. **The proof page**, step by step: the scalar of a central element, the block with one cell, the central element y and its scalar, the derivative -2A⁻³(A⁴ - 1), the exponent u(u+2), the linear functionals from L to K, and the factor 4k(u+k+1) with k and u+k+1 at most n are all correct. See the first change below for the extension of ψ.
4. **The citation is in the right place.** The spanning claim is outside the numbered items and is marked as not proved.

Checked with a separate program (exact linear algebra over the field with 1000003 elements, all diagrams, blocks found from the centre): is βΦ a coboundary on the block?

| algebra | block dimension | radical | coboundary |
|---|---|---|---|
| TL_3(1) | 5 (whole algebra) | 3 | no |
| TL_4(1) | 5 | 3 | no |
| TL_4(1) | 9 | 0 | yes |
| TL_3(5) | 4 and 1 | 0 | yes |

Please change:

- *Extension of ψ.* The page says that one uses the cocycle identity for (β,f,g) and for (βf,β,g). These two are not enough: the term βΦ(βf,β)g is left over, and Lean also uses the equation for ψ at (βf,β). Best to give the map: φ(f) = βΦ(β,f) + βψ(βf) - fβψ(β).

Optional:

- *Item 2* does not say where ψ goes. "No linear map ψ: B → B" is clearer.
- *Twist of one strand.* The curl of the Kauffman bracket with this crossing is -A'³. The page uses A'³, as Lean does. Both choices commute with all morphisms, since they differ by the sign (-1)^u, and u has the parity of n. A half sentence on this would keep a reader from seeing an error.
- *Comment in TLLoopWeightCocycle.lean*, "When the class vanishes": it leaves out the condition n! ≠ 0.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20509 opened.

- 2026-12-27: merged to main as #20509.
