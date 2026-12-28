---
# qou-elvh
$schema: bean/1.0.0
title: "One Lean theorem stating every item: five pages (quantum gap, nucleon q-tensor, shaped tetrahedra, observer colimit, adiabatic boundary)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T04:40:00Z
updated_at: 2026-12-28T04:40:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21176. Pages quantum-gap-collapse, nucleon-q-tensor-element, shaped-tetrahedra-qsc-and-nonabelian-stokes, aether-as-observer-colimit, adiabatic-boundary-observational-uncertainty.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over an ordered commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 079f80aa24, on three clauses); owner card; merged, PR #21188.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

**Signed at 079f80aa24, on three clauses.** I read the five pages, the five theorems and the definitions they use, and the written proofs of the nucleon and gap-collapse pages in full, the others not or only in part. I compiled the changed files, the sidecar, the importer `BringStokesArea` and the imports that belong to this repository, 17 files, without an error. I did not compile `QOU.lean`. The five theorems use only `propext`, `Classical.choice`, `Quot.sound`.

Every item is stated except for the three points below. For each of them I wrote a Lean proof that compiles with the same three axioms. The files are in the project folder `second-readings/`.

1. **Nucleon tensor element: the step from three quarks to the block.** Item 1 speaks of the magnetic moment and the axial current, and item 3 of `Σ_i σ_z^(i) τ_3^(i)`. These act on three quarks. The theorem starts with an operator that is already on the block `V ⊠ V`, so Step 4 of the proof is not in Lean, and the file header says so in (iii). `nucleon_block_of_module` in `nucleon-block-of-module.lean` closes this. `W` is any module with a spin and an isospin action, `w` a copy of the block in `W`, and `p` a module map from `W` to the block. If `A` has weight (0, 0) and is a sum of values of `ad_E` and `ad_F` for both actions, then its matrix is `β Z ⊗ Z`. The spin-1 part consists of such sums when `[2]` is a unit, because `Z = ad_E F` and `ad_E Z = -q [2] E`. The proof needs neither semisimplicity nor `[3] ≠ 0`. Please add it to the theorem, and correct the header, whose points (i) and (ii) are now proved.
2. **Gap collapse, item 3: a limit, not only a value.** The page says `R(q) → id ⊗ id`. Lean proves that the `R`-matrix at `q = 1` is the identity. That does not give the limit by itself, because the coefficients contain inverses of quantum factorials. `rMat_tendsto_one` in `r-matrix-tends-to-identity.lean` proves over ℝ that all matrix entries on `V_m ⊗ V_m'` tend to those of the identity, along every filter on which `s` tends to 1 (`q = s²`). Please add it as a clause. The value at `q = 1` over a commutative ring can stay.
3. **Adiabatic boundary, item 4: the matrices are a representation.** The page calls them the two-dimensional irreducible representation of `H₃(q)`. The theorem computes the norm of their commutator but does not say that they satisfy the relations. In `h3-seminormal-relations.lean`, `h3_relations` proves both quadratic relations and the braid relation over a commutative ring, and `h3_no_common_eigenvector` proves over an ordered commutative ring with `1 < q` that a common eigenvector is 0. Please add both.

What I checked for the rest:

- **Shaped tetrahedra.** The group laws of `U₃` and `U₄`, the two shape relations and the two transport relations are those of the page. The unique lift assumes only surjectivity and a kernel with product zero. The changed sentence is right: with both slots equal to `W(0)` the relation is `(1 - q_a) W(0) = 0`, and over ℤ/4 with `q_a = 3`, `W(0) = 2` the old sentence fails.
- **Aether as observer colimit.** The coend and the colimit are the quotients on the page. The comultiplication formula is stated for every finite-free retract, so it does not depend on the choice. The hypotheses of the pairing and of the reduction (naturality, compatibility with evaluation) are the ones the page calls natural and compatible with trace evaluation. The category and the ring are in one universe, which is a restriction of the Lean statement only.
- **Adiabatic boundary, items 1 to 3.** In item 2 the Lean index `N - r` is cut off at 0 for `r > N`. This adds no hypothesis, because the condition at 0 is assumed already.
- **Gap collapse, items 1, 2 and 4**, and the double braiding: as on the page.
- Small: the docstring of the adiabatic theorem says `prop:`, and the label is `thm:adiabatic-boundary-observational-uncertainty`.

**Clauses settled, read at c8ce389d86.** All three clauses are met, so the signature holds at this head without a condition. The changed files and the sidecar compile, and the five theorems use only `propext`, `Classical.choice`, `Quot.sound`.

1. Nucleon: the third clause of `nucleon_q_tensor_element` is the step from three quarks to the block. The ten relations of `BlockCoeff` are the right ones for `c i j x = p i (x (w j))`. I compiled a proof that a copy `w` of `V` in a module, with a module map `p` to `V`, satisfies all ten (`blockCoeff_of_module`, not in the PR). So the hypothesis is not empty, and the module form follows.
2. Gap collapse: the limit of all matrix entries is a clause of the theorem, for every filter along which `s` tends to 1. The new sentences of the proof agree with the coefficients in Lean, with `q = s²`. One suggestion on wording: the next sentence begins "Its content is seen on the double braiding", and "Its" now reads as the limit. "The content of the clause is seen" would be clear.
3. Adiabatic boundary: the quadratic relations, the braid relation and the absence of a common eigenvector are clauses of the theorem. The label is corrected.
