# Chapter 18. The cellular Dirac operator

*Draft for review. Part V of the reading order in [`structure.md`](structure.md). Every result below names the Lean declaration that proves it; nothing is re-formalised here.*

A resistor network has a Laplacian on its vertices, and a two-dimensional cell complex has three: one on vertices, one on edges and one on faces. Combinatorial Hodge theory, which goes back to Eckmann [eckmann1944], packages the coboundary maps between these cochain spaces into a single operator `D = d + δ` whose square is the sum of all three Laplacians. The bridge module also cites Kenyon [kenyon2002] on Laplacian and Dirac operators on planar graphs. This chapter has two modules. The first writes the cellular Dirac operator as an explicit block matrix, proves that its square is the Hodge Laplacian, shows that passing to the dual complex exchanges vertices and faces in it, and checks the case of the tetrahedron, which is its own dual. The second shows that the same operator is an instance of a general construction in any preadditive category, the odd Dirac operator of a pair, so that the matrix identities of the first module are a special case of a theorem proved once for all such categories. Everything here is linear algebra over a commutative ring; nothing is ordered, and no physical input enters.

## The Dirac operator as a block matrix

The data of a two-dimensional cell complex, for this purpose, are its coboundaries written as matrices: `d₀ : C⁰ → C¹` is a matrix with rows indexed by edges `E` and columns by vertices `V`, and `d₁ : C¹ → C²` has rows indexed by faces `F` and columns by edges. The only axiom is `d₁ d₀ = 0`. The even cochains `C⁰ ⊕ C²` are set against the odd ones `C¹`, and a single rectangular matrix carries all the incidence information.

> **Definition (the odd-to-even block).** For coboundaries `d₀` and `d₁`, the matrix `B = [d₀ᵀ ; d₁]` has rows indexed by `V ⊕ F` and columns by `E`, the transposed vertex coboundary stacked above the edge coboundary. The cellular Dirac operator is `D = [[0, B], [Bᵀ, 0]]`.
> Lean: [`MathlibExt.Electrical.CellDirac.diracB`](../quantum-observable-universe/lean/ElectricalNetworks/CellDiracDuality.lean); the operator `D` itself appears as `oddDirac_block` in the bridge module.

The square of `D` is block diagonal with blocks `B Bᵀ` and `Bᵀ B`, so the content lies in computing those two products. The even one uses the complex axiom to kill its cross terms; the odd one needs no hypothesis at all.

> **Theorem (`D²` is the Hodge Laplacian).** Over a commutative ring, if `d₁ d₀ = 0` then `B Bᵀ = diag(d₀ᵀ d₀, d₁ d₁ᵀ)`, the vertex Laplacian beside the face Laplacian. For any `d₀` and `d₁`, `Bᵀ B = d₀ d₀ᵀ + d₁ᵀ d₁`, the edge Laplacian `Δ₁`.
> Lean: `dirac_even_sq`, `dirac_odd_sq`.

The off-diagonal blocks of `B Bᵀ` are `d₀ᵀ d₁ᵀ` and `d₁ d₀`, which is why the hypothesis appears in the even statement and only there. For a graph one takes `F` empty, as the bridge module remarks; then `B Bᵀ` reads as the vertex Laplacian `d₀ᵀ d₀` with every conductance equal to `1`, a reading that no separate declaration states.

## Duality exchanges vertices and faces

The dual of a cell complex has a vertex for each face and a face for each vertex, and its coboundaries are the transposes of the primal ones: `d₀* = d₁ᵀ` and `d₁* = d₀ᵀ`. The first fact to check is that this is again a complex, and it is, because `d₀ᵀ d₁ᵀ` is the transpose of `d₁ d₀` (`dual_complex`). The second is what duality does to the Dirac operator.

> **Theorem (the dual Dirac block is the primal one with its row blocks swapped).** For any coboundaries `d₀` and `d₁`, the block `B*` of the dual complex, built from `d₁ᵀ` and `d₀ᵀ`, equals `B` with its rows reindexed by the swap `V ⊕ F → F ⊕ V`.
> Lean: `dual_B_eq_swap`.

So the dual complex has, up to the order of the even summands, the same Dirac operator. The module docstring adds the weighted reading: with conductances `c` on the edges the weighted vertex Laplacian is `d₀ᵀ C d₀`, the dual one built from the same transposed incidence is `d₁ C⁻¹ d₁ᵀ`, and this is the `c ↦ 1/c` of the star–triangle duality in [`StarTriangleDuality`](../quantum-observable-universe/lean/ElectricalNetworks/StarTriangleDuality.lean). That weighted statement is a remark in the docstring; the declarations of this module are the unweighted identities above.

## The tetrahedron is self-dual

The boundary of a tetrahedron is the smallest closed example, and its four faces are in natural bijection with its four vertices, each face matched with the vertex opposite it. The module writes down its coboundaries over the integers: `tetD0` orients the six edges `01, 02, 03, 12, 13, 23` from the lower vertex to the higher, and `tetD1` has one row for the face opposite each vertex, with the outward orientation `∂[0123] = [123] − [023] + [013] − [012]`. A direct check gives `tetD1 · tetD0 = 0` (`tet_d1_d0`) and identifies the vertex Laplacian with `lapK4`, the Laplacian of the complete graph `K₄` (`tet_vertex_lap`).

> **Theorem (the tetrahedron is self-dual at the cochain level).** The face Laplacian of the tetrahedron equals its vertex Laplacian, `tetD1 · tetD1ᵀ = tetD0ᵀ · tetD0`. Moreover the dual coboundary is the primal one read through the opposite-edge relabelling `01 ↔ 23`, `02 ↔ 13`, `03 ↔ 12`, up to a sign on each edge: `tetD1ᵀ e v = oppSign e · tetD0 (oppEdge e) v` for every edge `e` and vertex `v`.
> Lean: `tet_face_lap_eq_vertex_lap`, `tet_self_dual`.

All four statements about the tetrahedron are finite checks, proved by evaluating every entry. The sign vector `oppSign` carries the orientation signs of the correspondence, and the relabelling `oppEdge` is the map that sends each edge of `K₄` to the one disjoint from it.

## The odd Dirac operator of a pair

The second module explains where the block matrix comes from. It imports a short module of generic category theory, `MathlibExt.CategoryTheory.OddDirac`, which lies outside this library and works in any preadditive category. There an *odd pair* on objects `V₀` and `V₁` is a pair of morphisms `x₊ : V₀ ⟶ V₁` and `x₋ : V₁ ⟶ V₀`, with no adjoint relation between them, and given a biproduct presentation of `V₀ ⊕ V₁` the odd Dirac operator `oddDirac` is `fst ≫ x₊ ≫ inr + snd ≫ x₋ ≫ inl`, which the docstring writes as the block matrix `[[0, x₋], [x₊, 0]]` in the column-vector convention. Its square is block diagonal with `x₊ ≫ x₋` and `x₋ ≫ x₊` (`oddDirac_sq`), and it anticommutes with the grading `id ⊕ (−id)` (`oddDirac_anticomm_grading`). For a two-step complex `d₀ ≫ d₁ = 0` with a codifferential satisfying `δ₁ ≫ δ₀ = 0`, the Hodge pair `x₊ = [d₀, δ₁]`, `x₋ = [δ₀; d₁]` (`hodgePlus`, `hodgeMinus`) has as its odd Dirac operator the operator `d + δ`, and its square is the Hodge Laplacian `((d₀ ≫ δ₀) ⊕ (δ₁ ≫ d₁)) ⊕ (δ₀ ≫ d₀ + d₁ ≫ δ₁)` (`oddDirac_hodge_sq`). The cited sources there are [connes1994] for odd operators on graded spaces and [eckmann1944].

## The cell complex inside the category of matrices

To specialise, the bridge module works in Mathlib's category `Mat R` of matrices over a commutative ring `R`: objects are finite types, a morphism `X ⟶ Y` is a matrix indexed by `X` and `Y`, and composition `f ≫ g` is the product `f * g`, the row-vector convention. The module builds the block biproduct explicitly, with projections and inclusions given by block matrices.

> **Theorem (block matrices form a biproduct in `Mat R`).** For finite types `X` and `Y`, the block projections and inclusions of `X ⊕ Y` form a binary bicone, and it is a biproduct: `fst ≫ inl + snd ≫ inr = 𝟙`. Read through this bicone, a diagonal pair of morphisms is the matrix `fromBlocks A 0 0 B`, and an off-diagonal pair is `fromBlocks 0 A B 0`.
> Lean: [`CellDiracBridge.blockBicone`](../quantum-observable-universe/lean/ElectricalNetworks/CellDiracBridge.lean), `blockBicone_total`, `blockBicone_diag`, `blockBicone_offdiag`.

With this bicone the coboundaries of the cell complex become morphisms of `Mat R`. Because of the row-vector convention the coboundary from vertices to edges is the morphism `d₀ᵀ : V ⟶ E` and the codifferential is the untransposed `d₀ : E ⟶ V`, and similarly for `d₁`. The module docstring stresses that this transpose is a combinatorial operation on incidence matrices, not a dagger: the generic construction asks for no adjoint, and none is supplied. Under these identifications the Hodge pair is `(B, Bᵀ)` (`hodgePlus_block`, `hodgeMinus_block`), and the odd Dirac operator of `(B, Bᵀ)` is the block matrix `[[0, B], [Bᵀ, 0]]` of the first module (`oddDirac_block`).

> **Theorem (the square of the ring-level Dirac operator is the Hodge Laplacian).** Over a commutative ring, for coboundaries with `d₁ d₀ = 0`, the generic Hodge theorem in `Mat R` gives `D² = diag(diag(d₀ᵀ d₀, d₁ d₁ᵀ), d₀ d₀ᵀ + d₁ᵀ d₁)`, and its two diagonal blocks equal `B Bᵀ` and `Bᵀ B` as computed directly in the first module.
> Lean: `cellDirac_hodge_sq`; the five facts are bundled as `cell_dirac_bridge`.

The point of the bridge is that the two computations agree: the matrix identities `dirac_even_sq` and `dirac_odd_sq`, proved by multiplying blocks, coincide with what the category-level `oddDirac_hodge_sq` yields when specialised to matrices. Throughout this module the ring `R` is taken in `Type`, the lowest universe.

## The modules of this chapter

[`CellDiracDuality`](../quantum-observable-universe/lean/ElectricalNetworks/CellDiracDuality.lean) defines the odd-to-even block of the cellular Dirac operator of a two-dimensional cell complex, proves that its two squares are the vertex and face Laplacians and the edge Laplacian, shows that duality swaps the vertex and face blocks, and verifies the self-duality of the tetrahedron by finite checks over the integers. [`CellDiracBridge`](../quantum-observable-universe/lean/ElectricalNetworks/CellDiracBridge.lean) realises block matrices as biproducts in the category `Mat R` and shows that the generic odd Dirac operator of a Hodge pair, imported from `MathlibExt.CategoryTheory.OddDirac`, is that same block matrix, with the generic Hodge theorem agreeing with the direct matrix computation.
