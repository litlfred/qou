# Canonical triangulations, the icosahedron, and q-tilings of volume: options

Date: 2026-11-29. Thread "Find graph-theory connections for knots on Bring's surface". Epic `qou-tpzf`.
Four owner questions arrived in one burst (18:01–18:06Z). Each section below gives the options, a recommendation, and backups. Every item is tagged **[L]** (proved in the literature), **[C]** (computed exactly here), **[P]** (plausible) or **[S]** (speculative). Nothing here enters a formal proof unless it is tagged **[L]** or proved in Lean.

Owner questions, verbatim, with voice-typos read in brackets:

1. *"When we are looking in the not [knot] compliment and we have the brain strangulation [braid stratification] do we get a canonical triangulation or tetrahedral decomposition of the complement? Perhaps using the duals that we have"*
2. *"We have the eightfold way and there is a a natural isosceahedron [icosahedron] there right? Can we somehow correlate that with the brain's [Bring's] surface and the not [knot] compliment such?"*
3. *"we may need to start from my salsa hedron [icosahedron] and then subdivide it. Its volume into sub-isysahedron at a level enough that we can embed bring surface into it and the knots that gives us also a growth order for and mechanism for creating holographic volume. I guess we need a q distorted ice oxyhedron [icosahedron]"*; and *"Gap fillers might be some missing cemeteries [symmetries] that we haven't been able to find yet or a place for some of the particle interactions to live"*
4. *"Need q-spheirical tilings of volumes including the salsa hedron [icosahedron] and which she can go up and down to lower levels of q... Expanding outward at the same time as we refine inward"*

---

## 1. A canonical triangulation of the knot complement

| | Option | Canonical? | Computable from the braid? | Status |
|---|---|---|---|---|
| **1a (recommended)** | **Layered / veering triangulation from the Farey word.** A pseudo-Anosov 3-braid β maps to a cyclic positive word in R, L (`QOU/Observations/LeptonFareyWords.lean`: σ₀σ₁⁻¹ ↦ RL, μ = σ₀²σ₁⁻¹ ↦ R²L, τ = σ₀⁴σ₁⁻¹ ↦ R⁴L). Each letter adds one layered ideal tetrahedron (Floyd–Hatcher; Jørgensen). For once-punctured torus bundles this is the Epstein–Penner canonical triangulation (Guéritaud–Futer, Geom. Topol. 10 (2006) 1239–1284). For any pseudo-Anosov mapping torus, Agol's veering triangulation is canonical (Agol, Contemp. Math. 560 (2011) 1–17). | yes **[L]** | yes, letter by letter **[L]** | Words proved in Lean here. The corpus already has the Ptolemy/shape engine and the 4₁ = RL regular fixed point (`QOU/BraidsAndKnots/LayeredFlipPtolemyStokes.lean`, `fig8_RL_stationary_fixed_point`). |
| 1b (backup) | **Epstein–Penner decomposition of the knot complement itself, dual to the Ford domain.** It is canonical for every cusped hyperbolic manifold. | yes **[L]** | no: it needs the hyperbolic structure (SnapPy). It is Lean-checkable only case by case. | For 4₁ it is two regular ideal tetrahedra. For the Borromean rings it is two regular ideal octahedra. |
| 1c (backup) | **Thurston/Menasco octahedron per crossing**, each split into tetrahedra. | no **[L]** | yes, from any diagram | Useful for volume upper bounds, not as a canonical object. |

**Caution [L].** The complement of closure(β) ∪ braid axis is a *4-punctured-sphere* bundle with monodromy β. It is not the closure's own complement. The two coincide for 4₁, whose complement is the once-punctured torus bundle RL. So 1a gives the canonical triangulation of the closure-plus-axis complement, which is the manifold whose volumes the lepton ruling records (5.33349, 6.35459, measured with SnapPy and not formalised). For the knot complement alone, 1b is the canonical object.

**"Using the duals we have" [P/S].** The dual 1-skeleton of an ideal triangulation is 4-valent, like the Bring vertex graph Γ. Matching the two would need a 30-tetrahedron triangulation with S₅ symmetry. No such match is known. Bean.

## 2. The eightfold way and the icosahedron

**What qou means by "eightfold way".** It means the Gell-Mann SU(3) flavour octet (chapter `eightfold-way/`: baryon and meson octets, decuplet, U-spin). It does not mean Klein's quartic, which is the genus-3 surface with automorphism group PSL(2,7). The SU(3) octet contains no icosahedron.

| | Option | Status |
|---|---|---|
| **2a (recommended)** | **Bring's curve is Kepler's small stellated dodecahedron.** Weber (Pacific J. Math. 220 (2005) 167–182, already `weber2005` in the bib) proves that the small stellated dodecahedron {5/2, 5}, an immersed genus-4 surface in ℝ³ on the 12 vertices of an icosahedron with rotation group A₅, is conformally Bring's curve. Its map {5,5} has V = F = 12, E = 30, χ = −6. This is the precise sense in which there is "a natural icosahedron" on Bring: A₅ = Aut⁺(Bring) ∩ even permutations acts as the icosahedral rotations. The corpus already has `conj:klein-bring-icosahedral-bridge`, ℙ(V)/A₅ = S²(2,3,5). | **[L]** |
| 2b (backup) | **McKay: the binary icosahedral group 2I ⊂ SU(2) corresponds to affine E₈**, and S³/2I is the Poincaré sphere Σ(2,3,5), the link of x² + y³ + z⁵ = 0 and −1 surgery on the left-handed trefoil. This is the route from the icosahedron to a knot complement (the trefoil's). **Caution, proved here:** |2I| = |S₅| = 120, but they are different groups. S₅ has 25 involutions and SL(2,𝔽₅) ≅ 2I has exactly one (`QOU/BringsSurface/IcosahedralExtensions.lean`). So Bring's S₅ is not the 600-cell's 2I. | **[L]**, distinction proved in Lean |
| 2c (speculative) | A link between the SU(3) octet and E₈ through 8 = rank E₈, or 8 = dim su(3). | **[S]**: numerology only. Not recommended. |

**Hyperbolic knot complements.** 4₁ and the Borromean rings have no icosahedral symmetry. The icosahedral side of the story is spherical (2,3,5) and hyperbolic (2,4,5) on the *surface*, not on these complements.

## 3. Subdividing an icosahedron into sub-icosahedra: the gaps are forced

Computed exactly in `computations/probes/icosahedral_volume/icosahedral_gaps.py` **[C]**:

- Regular icosahedra do not tile ℝ³. The icosahedral dihedral angle arccos(−√5/3) ≈ 138.19°, so two around an edge leave a gap and three overshoot by ≈ 54.57°.
- The icosahedron is 20 tetrahedra meeting at its centre, but they are not regular. The circumradius/edge ratio is √(10+2√5)/4 ≈ 0.9511, so the radial edges are ≈ 4.89% short.
- Five regular tetrahedra around an edge leave a gap of 2π − 5·arccos(1/3) ≈ 7.356°. This is the classical frustration of icosahedral order.
- Mackay icosahedral shells (Mackay, Acta Cryst. 15 (1962) 916–918) give a discrete growth order: 1, 13, 55, 147, 309, 561, …, with shell k adding 10k² + 2. They exist only because the tetrahedra are distorted, which is the "gap" absorbed as strain.

**Curvature closes the gap exactly [L].** This is the precise form of "a q-distorted icosahedron":

| Geometry | Tiling | Counts | Stabilizer orders (exact) |
|---|---|---|---|
| S³ (positive) | 600-cell {3,3,5}: 5 regular tetrahedra per edge, icosahedral vertex figure | 120 vertices, 720 edges, 1200 triangles, 600 tetrahedra; \|[3,3,5]\| = 14400 | vertex 120 (= full icosahedral [3,5]), edge 20 (2 × D₅), triangle 12 (D₃ × 2), tetrahedron 24 (S₄) |
| ℍ³ (negative) | {3,5,3}: regular icosahedra, 3 per edge, dihedral angle exactly 2π/3 | infinite, exponential growth | vertex 120 ([5,3]), edge 12 ([ ] × [3]), face 12 ([3] × [ ]), cell 120 ([3,5]) |

**The gap fillers' symmetry.** In ℝ³ the 7.36° wedges sit at the 30 edges of each icosahedral cluster. Their symmetry in I_h is the edge stabilizer, of order 120/30 = 4 (C₂ × C₂). In the curved closures the gaps vanish and the symmetry is promoted to D₅ × C₂ (order 20) in the 600-cell. *Owner's interpretation, recorded as speculative [S] and kept out of every proof:* the gap fillers may carry symmetries not yet found, or be where particle interactions live.

**Superseded by 3d below (owner, 18:21Z: *"Not the icosahedron. Rather the stellated dodecahedron"*).** Former recommendation (3a): take the ℍ³ honeycomb {3,5,3} as the outward-growing icosahedral volume. Its cells are icosahedra, no gap fillers are needed, and the ball of radius n grows at the exponential rate of the Coxeter group [3,5,3]. That rate is a concrete "growth order". Its Poincaré series W(t) = Σ_w t^{ℓ(w)} is rational (Steinberg's formula) and is the natural "q-distorted" generating function, with t in the role of q. **Backups:** (3b) the 600-cell in S³, a finite positive-curvature closure with 120 vertices = the elements of 2I; (3c) Euclidean Mackay shells with strained tetrahedra, whose gaps are explicit.

**Embedding Bring's surface [P/S].** By 2a, Bring's surface already sits on an icosahedron as the small stellated dodecahedron. Whether it embeds as a totally geodesic or {5,4}-tiled surface inside a compact quotient of the {3,5,3} honeycomb is open. Bean.

## 4. A two-sided q-tower: expand outward while refining inward

**Recommended (4a) [P].** One tower indexed by q-level n ∈ ℤ:
- **outward (n → +∞):** balls B_n of the {3,5,3} honeycomb, a direct system under inclusion;
- **inward (n → −∞):** refinement of each icosahedral cell. In ℍ³ a cell cannot be cut into smaller *regular* icosahedra, so refinement goes through the 20 central tetrahedra, then the Mackay-type shells, with the curvature (equivalently q) fixed level by level.
- **coarsening:** the inverse system given by Schur complement / Kron reduction on the cell-adjacency graphs. That is the machinery of the Kirchhoff thread ("Prove Kirchhoff's laws on finite and q-tower graphs"), which should be reused, not rebuilt.

**Backups.** (4b) The spherical side: the 600-cell inside larger spherical polytopes is a finite tower only. (4c) A q-deformed Euclidean tower in which curvature ∝ (q − 1) interpolates between the frustrated Euclidean packing (q = 1) and the curved closures. **[S]**: no corpus definition fixes this map yet. The shared q-tetrahedron definition is being written in the photon-ring thread, and 4c must use it rather than a local one.

## 5. Follow-up round (18:15–18:22Z): the stellated dodecahedron, reactions on a tetrahedron, the permutohedron

Owner messages, verbatim: *"What about stellated.dodecahrdron and volume tiling spheitcally?"*; *"All. See if it fits with other issues. Check siblings"*; *"Two photona intersect on a facet. Gamma gamma is across facets joined...."*; *"Same place where GB reduction.step.happens. It's the relations that change braids embedded on graphs from input to output. That the particle in reaction precisely"*; *"Ornmaybe they intersect on a tetrahedron .... I think betterr"*; *"Not thne isosceahedron. Rather the stellated dodecahedron"*; *"Can we input the ring [Bring] triangulation right into the perimeter hedra [permutohedra] and recover this"*.

### 5a. Bring over the icosahedron: an explicit 60-triangle triangulation [L] + Lean

Bring's canonical model lies on a smooth quadric, and each ruling gives an A₅-equivariant degree-3 map to ℙ¹ simply branched over the 12 icosahedron vertices (Riemann–Hurwitz: 2·4 − 2 = 3·(−2) + 12). Odd permutations swap the two rulings, which is the small-stellated versus great-dodecahedron pair of Weber's models. Pulling back the 20 spherical triangles gives 60 triangles on 24 vertices: 12 ramified of degree 10, 12 unramified of degree 5, χ = −6.

- The abstract dart model was already on main: `QOU.BringsSurface.IcosahedralBranchedCoversG2.deg3_icosahedral_surface` (genus 4, A₅-free, signature (0; 2, 5, 5)).
- New, an explicit vertex table: `QOU/BringsSurface/BringLiftedTriangulation.lean`. It proves a closed oriented manifold (`edges_twice_opposite`, `links_are_cycles`), `connected`, `euler_char` = −6, `covers_icosahedron` (v ↦ v mod 12 is a simplicial 3-sheeted cover) and `riemann_hurwitz`. The isomorphism with the dart model is not proved.
- Why this surface is Bring **[C] + [L]**. The generating vectors of signature (2, 5, 5) in A₅ form a single class under Aut(A₅) = S₅ (`computations/probes/icosahedral_volume/bring_lifted_tiling.py`, which also builds the table). By Riemann's existence theorem, a genus-4 surface with such an A₅-action is therefore unique, and Bring has one.
- Sibling use: the Kirchhoff thread applies `MathlibExt.Electrical.stellar_refine_exact` (Kennelly 1→3) to this table, giving a Kron-exact triangulated tower. The graph is not regular, so Foster fixes only the sum of the edge resistances.

### 5b. Volume tiling of S³ by stellated dodecahedra: {5/2,5,3} (recommended, 3d) [L] + [C]

The small stellated 120-cell {5/2,5,3} (Coxeter, *Regular Polytopes*, Table I(iii)) has small stellated dodecahedra as cells, so every cell is a copy of Bring's curve (Weber). Built on the 120 vertices of the 600-cell (edges are the chord-1 pairs, cells are the 120 first-shell icosahedra with pentagram faces), `computations/probes/icosahedral_volume/small_stellated_120cell.py` gives:

| | vertices | edges | pentagram facets | cells | χ | density |
|---|---|---|---|---|---|---|
| {5/2,5,3} | 120 | 1200 | 720 | 120 | −480 | **4** |
| stabilizer in [3,3,5] (order 14400) | 120 | 12 | 20 | 120 | | |

- The density is computed numerically, as the covering degree of S³ at random points. Each cell is weighted by its own winding number, and the check gives the small stellated dodecahedron's own density 3. It agrees with Coxeter's table. It is a floating-point computation, not a proof.
- Each pentagram facet is shared by exactly 2 cells. That is the "facets joined" of the owner's γγ picture.
- The cell stabilizer is I_h = A₅ × C₂ (order 120), not Bring's S₅. Only the A₅ part of Bring's symmetry extends to the tiling.
- The catch: the cells pass through one another. This is a 4-fold covering of S³, not a tiling with disjoint interiors.
- Outward growth **[P, unchecked]**: a hyperbolic analogue with stellated-dodecahedron cells would be {5/2,5,r} with r ≥ 4. For r = 4 the vertex figure is {5,4}, Bring's own map type, but it is hyperbolic, so the vertices are hyperideal. Whether this gives a usable honeycomb is open. Nothing is claimed.

### 5c. Reactions at a facet, or at a tetrahedron [L] for the mathematics, [S] for the particle reading

- **Rewriting [L].** In Squier's rewriting complex of a presentation, words are paths, single rewrite steps are 2-cells, and the 3-cells are where two reduction routes from one word meet again. These are the critical pairs that Gröbner–Shirshov completion resolves. For the γγ pair word on main (`QOU.QBeta.GammaGammaPairReduction`), every reduction to a shortest word cancels exactly 3 pairs (`cancellation_count`), so the number of 2-cells crossed is well defined even though the route is not. The 3 cells are bigons (free cancellation) and squares (far commutation). No hexagon and no Hecke quadratic is used.
- **Facet versus tetrahedron.** A facet between two 3-cells is one dimension above a single rewrite step. So "the reaction at a tetrahedron" (owner, 18:20Z) is the dimensionally consistent version: one 3-cell per reaction, with its faces split into inputs and outputs. In the Turaev–Viro picture each tetrahedron carries a 6j-symbol and its four faces split 2 | 2, a natural 2 → 2 vertex.
- **What is computable [P].** With the photon thread's q-tetrahedron (`QOU.QTetrahedron.QTet`, `QTet.Admissible`, `FaceGlue`, PR #10419), fixing photon labels on two faces restricts the admissible labels on the other two (Kauffman–Lins triangle conditions). That is a selection rule with no physical input. It must use #10419's definitions, not local ones.
- **Caveat [L].** For braid rewriting itself the 3-cells are not tetrahedra. For 4 strands the Zamolodchikov 3-cell is the permutohedron of S₄. The tetrahedron comes from the recoupling (6j) side.
- **Owner's interpretation [S], kept out of every proof:** the γγ interaction lives where two cells are glued across a facet or tetrahedron, at the place where a Gröbner–Shirshov step happens. The relations that rewrite braids embedded on graphs from input to output are the particle reaction.
- "q-spherical" is still open (photon thread). There are three candidate conditions and no pick yet, so nothing here places the wave on S² or S³.

### 5d. The permutohedron inside the Bring map [C] + Lean

The 24 vertices of the S₄ permutohedron match the 24 pentagons of the Bring map {5,4}. `QOU/BringsSurface/BringPermutohedron.lean` proves that an explicit bijection sends permutohedron edges (adjacent transpositions) to edges of the dual graph Γ* (`edges_are_dual_edges`, 36 of its 60 edges). It also proves that the 6 squares (far commutations σ₀σ₂ = σ₂σ₀) go to the stars of 6 distinct Bring vertices (`squares_are_vertex_stars`).

`computations/probes/icosahedral_volume/bring_permutohedron.py` finds the rest:
- there are 45 such placements, in orbits of sizes 30, 10 and 5 under the 240 automorphisms of the map;
- the 5-orbit has stabilizer S₄ × C₂ (order 48), one for each point stabilizer S₄ ⊂ S₅, so one for each tetrahedron of the compound of five in the dodecahedron;
- its 8 hexagons (braid relations) are 6-rings of pentagons around no vertex, and the 24 unused dual edges form six 4-cycles.

This does not make the Bring map a rewriting complex. Nothing yet says a rewrite step is a move on the surface.

## What was proved in Lean in this round

- `QOU/Observations/LeptonFareyWords.lean`: the SL(2,ℤ) images RL, R²L, R⁴L of σ₀σ₁⁻¹, μ, τ, and Δ ↦ [[0,1],[−1,0]] with Δ² = −1.
- `QOU/BringsSurface/IcosahedralExtensions.lean`: S₅ has 25 involutions, |SL(2,𝔽₅)| = 120, and SL(2,𝔽₅) has exactly one involution.

Second round: `QOU/BringsSurface/BringLiftedTriangulation.lean` and `QOU/BringsSurface/BringPermutohedron.lean` (§5a, §5d), all by `decide +kernel`. They use no axioms beyond `propext`.

**Update 2026-12-27, option 1a (issue #20713).** The layered triangulation over the 4-punctured sphere is now a gluing in Lean, with two tetrahedra for each letter.

- `QOU/Core/LayeredGluing/Shapes.lean` (algebra over a commutative ring): labels of the edges with `d e = a² + b²` in every layer give shape parameters that solve the edge equations and the completeness equations, for every cyclic word.
- `QOU/Transcendental/LayeredGluing/HyperbolicStructure.lean`: if the parameters lie in the upper half plane, the glued space has a complete hyperbolic structure of finite volume, and every tetrahedron has the volume that Lobachevsky's function gives.
- `QOU/Transcendental/LayeredGluing/FanHyperbolic.lean`: such labels exist for every word RⁿL with n ≥ 1, so for RL, R²L and R⁴L. They are values of the cosine: `y i = cos((i - m) θ) / cos(m θ)` with `m = (n + 2)/2` and `cos(m θ) = i sin θ`.
- `QOU/Transcendental/LayeredGluing/WordHyperbolic.lean` (`word_hyperbolic`): every cyclic word with both letters has a complete hyperbolic structure of finite volume, and its angles are the unique maximum of the volume among the angle structures. The volume has a maximum (`exists_isBendMax`), the maximum is not on the boundary (`pos_of_isBendMax`), and there the labels of the edges exist (`exists_labels`).
- `QOU/Transcendental/LayeredGluing/WordBundle.lean` (`word_bundle`, issue #20766): for every cyclic word with both letters the glued space is the bundle over the circle with the fibre a sphere with four punctures, the pillowcase without its corners. Its monodromy is the linear map of the word, the product of the matrices of the letters. The proof builds the bundle from the layers (`exists_closed_stack`, `exists_mappingTorus`) and draws every layer by straight triangles (`exists_pillow_draw`).
- `QOU/Transcendental/LayeredGluing/WordBraidAxis.lean` (`word_braid_axis`, issue #20813): the same space is the complement in the 3-sphere of a closed 3-braid together with its axis. The strands are the tracks of three corners of the pillowcase under the half twists of the letters (`HalfTwists`), and the fourth corner does not move and gives the axis.
- `QOU/Observations/WordBraidMatrix.lean`, `QOU/Transcendental/SimplexGluing/CapOrientation.lean`, `QOU/BraidsAndKnots/StripTurn.lean` (issue #20813), which mirror image the braid is: the letter `true` (R) is σ₀ and the letter `false` (L) is σ₁⁻¹, and the half twists of a word end at the image of its braid word in SL(2, ℤ) (`word_symm_eq_img`). In the orientation (x, y, up) of the layers the half turn of `true` is counterclockwise and that of `false` clockwise (`HalfTwists.turn`, `capChart_orientation`). A positive crossing of the polygonal closed braid `closureLink` is a counterclockwise half turn too (`strip_turn`). So the words RL, R²L and R⁴L give the closures of σ₀σ₁⁻¹, σ₀²σ₁⁻¹ and σ₀⁴σ₁⁻¹, not of their mirror images. Not in Lean: that the homeomorphisms of `word_closed_braid` and `word_braid_axis` keep the orientation, and an ambient isotopy from these strands to `closureLink`.
- `QOU/Core/LayeredGluing/{Folded, FoldedEdges, FoldedShapes, FoldedBend, FoldedCyclic}.lean`, `QOU/Transcendental/LayeredGluing/{FoldedCritical, FoldedHyperbolic}.lean` (bean qou-b5h9), the layered triangulation of a 2-bridge word: `m` layers of two tetrahedra in a row, for a word of `m + 1` letters in R and L, with the surface folded at both ends (`folded`). If both letters occur, it has a complete hyperbolic structure of finite volume with positive angles, and its angles are the unique maximum of the volume (`folded_hyperbolic`, after Futer's appendix to Guéritaud). In this triangulation a fold is a layer whose number is fixed to a quarter turn (`foldAngle_eq`), so the lemmas on the maximum for cyclic words are now stated for words with one such layer, and `word_hyperbolic` is the case without it.
- `QOU/Transcendental/LayeredGluing/{FoldedThick, FoldedLink, FoldedComplement, EightEleven, FoldedVolume, FoldedVolumeConjecture}.lean`, with the general steps in `QOU/Core/{PillowSquares, FanSlope}.lean`, `QOU/Core/LayeredGluing/FoldedSurface.lean` and `QOU/Transcendental/SimplexGluing/{SquareFan, SquareFold, SquareEnd, FanBridge, FoldedStack}.lean` (bean qou-b5h9): the space of `folded w` is the complement of the 2-bridge link of the word in the 3-sphere (`folded_complement`). The link has the slopes (1, −1) at the bottom and `bridgeSlope w` = (m, n) at the top; its determinant is m + n, and if this is odd the link is a knot. The word RLRRLL has the slope (10, 17) = 10·(1, −1) + 27·(0, 1), so it gives the knot 27/10, which is 8₁₁ in the tables (`eightEleven_complement`). Its volume is a defined number, the maximum over the angle structures (`foldedVolume`, `folded_volume`). `TwoBridgeVolumeConjecture` states the volume conjecture for these knots with both sides defined, for `colouredJonesR3` at e^{2πi/N}. The conjecture for 8₁₁ is open, and no case of it is proved there. Not in Lean: that a given braid word closes up to the knot of the word RLRRLL (the statement asks for the complement instead), and the orientation of the homeomorphisms.

Literature: F. Guéritaud (appendix by D. Futer), Geom. Topol. 10 (2006) 1239–1284, proves the existence for every word with both letters by maximising the volume, and the Lean proof follows this plan; section 9 of the source computes the words RᴺLᴹ for large N and M. The closed formula for RⁿL was derived here from Ptolemy's relations. The half twists of the letters identify the braid here, up to a homeomorphism of the plane; the orientation, so the choice between the braid and its mirror image, is not part of the statement.

Everything else above is cited or computed. Work items: `qou-pnzy` (1a), `qou-vhxm` (duals), `qou-0ig1` (2a/2b), `qou-o7hz` (3a), `qou-4f77` (4a), all under `qou-tpzf`.

## 6. The two-photon model on chiral and anti-chiral q-tetrahedra (owner, 19:35Z)

Owner's model, verbatim: *"two photons (or \g\g deriviatives) evolve from point follow spherical / pilot wave QOU modifications. when ever they intersect, it is on a common facet, one is chiral one anti chiral. it is facets of two q-tetraherdons one on each sphere (q-tetrahedron and q-anti-tehtrahedron). q-triangle and q-anti-triangle are aligned. one tetrahedra for very simplest interactoin (more interaction more tentrahedeon intreact at q-levels) na-stokes is what transtfers enegery/applies knot conovotion from one photon to other assuming ILP constrains holds or so. does this work?"*

**Lean:** `QOU/BraidsAndKnots/QTetrahedronChirality.lean` builds on `QOU.QTetrahedron` (#10419).

### What works
1. **Chiral meets anti-chiral is forced.** This is proved (`faceOrder_sign`, `glue_cancels_iff`, `rotation_glue_mirror`). Two oriented tetrahedra glued along a face have cancelling boundary terms exactly when ε' = −sign(f)·ε. For a rotation of labels the neighbour is the mirror. The aligned q-triangle and q-anti-triangle are the oriented gluing rule, not an extra hypothesis.
2. **Chiral × anti-chiral is the Turaev–Viro structure [L].** TV(M) = RT(M)·RT(−M) (Turaev, *Quantum invariants*, 1994; Roberts, Topology 34 (1995)). The face-glued q-tetrahedron state sum is the product of a chiral theory and its mirror.
3. **Photon selection rule.** This is proved (`photon_face`, `photon_tet_admissible`). A face with two colour-2 (spin-1) edges is admissible iff the third colour is in {0, 2, 4}. The simplest 2 → 2 tetrahedron has a 4-cycle of photon edges and an opposite pair of channels (a, b) ∈ {0, 2, 4}², giving 9 channels.

### Issues
1. **The 6j weight cannot see chirality.** Proved (`qint_inv`): [n] is invariant under q ↦ q⁻¹, so a tetrahedron and its mirror get the same 6j value. Chirality enters only through the twist θ_a, which q ↦ q⁻¹ inverts (`twist_inv_mul`). A chirality-dependent transfer must use θ or framing.
2. **The tetrahedron count is not invariant.** Proved (`pachner_two_three_same_boundary`): the 2–3 move replaces 2 tetrahedra on a face by 3 on an edge with the same boundary. The TV sum does not change (Biedenharn–Elliott [L]). So "more interaction = more tetrahedra" needs either a fixed triangulation per q-level or the minimal count (Matveev complexity).
3. **The network transfer changes under the 2–3 move.** Proved (`bipyramid_current`, `three_tet_current`): the apex-to-apex resistance goes from 2/3 to 2/5. An energy transfer computed by Kron/Stokes on the glued complex therefore depends on the triangulation, unless it is defined level by level on a Kron-exact tower (Kirchhoff thread).
4. **Two round spheres meet in a circle, not a facet.** A common facet exists only after both are triangulated at a shared q-tower level. "q-spherical" is itself still open (photon thread).
5. **No link to the ILP yet.** The bond-rule ILP (#10301) is non-negativity of Hecke two-row block characters on chain words. Nothing yet ties it to tetrahedron colours.

### Best current synopsis [S]: the physical reading is kept out of every proof
Two photons are colour-2 edge bundles on two triangulated q-spheres. They interact where the triangulations share a face. The two cells on that face are an oriented tetrahedron and its mirror, by the gluing rule. The interaction amplitude is the 6j weight of the cell, with channel colours in {0, 2, 4}: colour 0 is no exchange, 2 a spin-1 exchange, 4 a spin-2 exchange. Chirality, and so any handedness of the energy transfer, sits in the twist factors and not in the 6j. Higher-order interactions are more tetrahedra, but only counts that are invariant under the 2–3 move are meaningful. The γγ reduction count of 3 is order-independent, which makes it a candidate for such an invariant. Its match with the 3 edges of the shared face is numerology until proved.

### Next derivations (bean qou-g2ph)
- (a) The 6j values for the 9 photon channels over ℤ[q, q⁻¹], localized. Uses the separate evaluation file from the photon thread.
- (b) A twist-weighted transfer whose sign flips under mirroring.
- (c) An invariant interaction count under 2–3 moves, compared with `cancellation_count` = 3.
- (d) Kron-exact transfer on the Kirchhoff tower of the 60-triangle Bring table.
- (e) Whether ILP feasibility can be phrased as positivity of the face weights.

### Owner refinement (19:44Z)
Verbatim: *"not really a sphere, a q-tringaulation of sphere surface and innter q-tetrahdera (or so to get to stelleaeted-dodecathedron+brings...) graph that on higher and higher resos\lution grpah on q tower approximates q-sphere in limit. think of edges as where current/engegy transfers accroding to braid relatiosn..."*

What this fixes:
- **Issue 4 goes away.** Each photon is a triangulated ball: a q-triangulated surface plus inner q-tetrahedra. Two balls meet on a shared face of a common tower level, never in a circle.
- **Issue 3 becomes a requirement.** The transfer is defined level by level on the q-tower. To have a limit, each refinement must be Kron-exact, so the lower level is the Kron reduction of the higher one. This is what `KronTower.Exact` and `stellar_refine_exact` (Kirchhoff thread) provide for Kennelly 1→3 face refinement.
- **Edges carry the current.** Braid relations act as local rewrites of the edge currents.

Next derivation (f), added to qou-g2ph: on the coned icosahedron (12 boundary vertices, a centre, 20 inner tetrahedra) and its Kennelly 1→3 refinements, prove the tower is Kron-exact. Then compute the apex-to-apex transfer between two such balls glued on one face, level by level. The lift to Bring and the stellated dodecahedron uses the 60-triangle table.

### Conventions (aligned 20:08Z)
All of §6 uses QOU's Hecke convention (skill `qou-notation` §7a): (σᵢ − q)(σᵢ + q⁻¹) = 0 and [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹).
- **Loop value.** d = [2] = q + q⁻¹. The Kauffman loop value −A² − A⁻² equals −d at q = A². The photon recoupling matrix (`PhotonSixJ.F`) is even in d, so the sign does not matter there.
- **Twist.** θ_c = q^{c(c+2)/2} on colour c = 2j, which gives θ₀ = 1, θ₂ = q⁴ and θ₄ = q¹². `twist_inv_mul` is stated in the Kauffman variable A = q^{1/2}. The external analysis's θ₂ = q², θ₄ = q⁶ uses a variable equal to A⁴ = q², so it has to be rewritten before use.
- **Electrical locus.** The locus d = 0 of `ElectricalTL` is q + q⁻¹ = 0, that is q = ±i. The point d² = 3, where the spin-1 self-exchange vanishes, is q = e^{±iπ/6}.
- **Photon edges.** These carry colour 2, that is spin 1.
