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

**Recommended (3a):** take the ℍ³ honeycomb {3,5,3} as the outward-growing icosahedral volume. Its cells are icosahedra, no gap fillers are needed, and the ball of radius n grows at the exponential rate of the Coxeter group [3,5,3]. That rate is a concrete "growth order". Its Poincaré series W(t) = Σ_w t^{ℓ(w)} is rational (Steinberg's formula) and is the natural "q-distorted" generating function, with t in the role of q. **Backups:** (3b) the 600-cell in S³, a finite positive-curvature closure with 120 vertices = the elements of 2I; (3c) Euclidean Mackay shells with strained tetrahedra, whose gaps are explicit.

**Embedding Bring's surface [P/S].** By 2a, Bring's surface already sits on an icosahedron as the small stellated dodecahedron. Whether it embeds as a totally geodesic or {5,4}-tiled surface inside a compact quotient of the {3,5,3} honeycomb is open. Bean.

## 4. A two-sided q-tower: expand outward while refining inward

**Recommended (4a) [P].** One tower indexed by q-level n ∈ ℤ:
- **outward (n → +∞):** balls B_n of the {3,5,3} honeycomb, a direct system under inclusion;
- **inward (n → −∞):** refinement of each icosahedral cell. In ℍ³ a cell cannot be cut into smaller *regular* icosahedra, so refinement goes through the 20 central tetrahedra, then the Mackay-type shells, with the curvature (equivalently q) fixed level by level.
- **coarsening:** the inverse system given by Schur complement / Kron reduction on the cell-adjacency graphs. That is the machinery of the Kirchhoff thread ("Prove Kirchhoff's laws on finite and q-tower graphs"), which should be reused, not rebuilt.

**Backups.** (4b) The spherical side: the 600-cell inside larger spherical polytopes is a finite tower only. (4c) A q-deformed Euclidean tower in which curvature ∝ (q − 1) interpolates between the frustrated Euclidean packing (q = 1) and the curved closures. **[S]**: no corpus definition fixes this map yet. The shared q-tetrahedron definition is being written in the photon-ring thread, and 4c must use it rather than a local one.

## What was proved in Lean in this round

- `QOU/Observations/LeptonFareyWords.lean`: the SL(2,ℤ) images RL, R²L, R⁴L of σ₀σ₁⁻¹, μ, τ, and Δ ↦ [[0,1],[−1,0]] with Δ² = −1.
- `QOU/BringsSurface/IcosahedralExtensions.lean`: S₅ has 25 involutions, |SL(2,𝔽₅)| = 120, and SL(2,𝔽₅) has exactly one involution.

Everything else above is cited or computed. Work items: `qou-pnzy` (1a), `qou-vhxm` (duals), `qou-0ig1` (2a/2b), `qou-o7hz` (3a), `qou-4f77` (4a), all under `qou-tpzf`.
