# Do the two tetrahedra of the figure-eight complement give 8, and so [9] and [10]? Rule first

Date: 2027-01-02. Work item qou-vwl3. Session https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV.
Owner, verbatim (relayed by swarm manager #2): "8 from tetrahedra?" and "non-abelian stokes... on tetrahedra, ...".

## 1. The rule, committed before any value is computed

**Rule C (cusp cells).** Let M be a cusped hyperbolic 3-manifold and let D(M) be its canonical
(Epstein–Penner) ideal cell decomposition, which is an invariant of M. Truncating the ideal vertices of the
cells decomposes the cusp cross-sections into 2-cells, one for each ideal vertex of each cell. Let N(M) be
the number of these 2-cells. Non-abelian Stokes on D(M) cancels the interior faces in pairs and leaves the
cusp cross-sections, so the boundary carries N(M) cells.

**Assignment A (to be examined, not assumed true).** One strand V per boundary cell, symmetrised:
the boundary state space is the degree-N(M) part of the vacuum algebra Vac(V) (polynomial in two
variables after transcription), of q-dimension [N+1]_q; one further strand V gives [N+2]_q; the candidate is
1/α = q^a [N+1]_q [N+2]_q, with the exponent a taken from the cusp holonomy if a rule gives it.

**Variant C′ (area).** N′(M) = total area of a maximal cusp / (area √3/4 of the equilateral triangle of side 1).

**Controls, fixed now:** the Whitehead link complement, the Borromean rings complement, the 5₂ knot
complement, and the closure of the electron word σ₀σ₁σ₀ (a Hopf-link closure, not hyperbolic).

**Predictions written before computing:** N(4₁) = 8 (two regular ideal tetrahedra, 4 ideal vertices each).
Whitehead: one regular ideal octahedron, N = 6, and its cusp cells are squares, not triangles.
Borromean: two regular ideal octahedra, N = 12. 5₂: three tetrahedra, N = 12. The electron closure has no
hyperbolic structure, so the rule gives nothing for it.

## 2. Results (computed after §1 was committed in 445de92164d)

Computed with SnapPy 3.3.2 (canonize, canonical_retriangulation, cusp_areas); the numbers are data and
enter no proof.

| manifold | canonical cells | N (cusp cells) | cusp cells are | maximal cusp area / (√3/4) | rule C gives |
|---|---|---|---|---|---|
| 4₁ | 2 regular ideal tetrahedra | 8 | triangles | 8 exactly (area 2√3) | [9][10] |
| 5₂ | 4 ideal tetrahedra | 16 | triangles | 9.115 | [17][18] |
| Whitehead link | 1 regular ideal octahedron | 6 | squares | 13.86 (2 cusps; maximal cusps not unique) | [7][8] |
| Borromean rings | 2 regular ideal octahedra | 12 | squares | 27.71 (3 cusps; not unique) | [13][14] |
| electron closure σ₀σ₁σ₀ | not hyperbolic | — | — | — | nothing |

My prediction for 5₂ (3 tetrahedra) was wrong: its canonical decomposition has 4.

## 3. The five objections

1. **Invariance.** The count 8 is attached to the canonical decomposition, which is an invariant of M
   (Epstein–Penner), so "8" is well defined; for 4₁ it also equals the maximal cusp area over √3/4. But it is
   an invariant of the cell structure, not of the Stokes integral, whose value does not depend on any
   decomposition. The area variant C′ is an integer only for 4₁ in the table, so it is not a rule that
   extends. Neither follows from a rule in the model: the model has no step that picks the canonical
   decomposition.
2. **One V per cell, symmetrised.** The cusp torus of 4₁ has 8 triangles, 12 edges and 4 vertices. Putting a
   strand on each 2-cell gives 8; on each edge 12 ([13][14]); on each vertex 4 ([5][6]). Choosing 2-cells is a
   free choice. Symmetrising (the degree-8 part of Vac(V), dimension 9, q-dimension [9]) rather than taking
   V^{⊗8} (dimension 256) is a second free choice. With both, [9] = q-dim Sym⁸V and [10] = q-dim Sym⁹V is
   correct representation theory.
3. **Universality.** The rule gives a different answer for every manifold (table) and nothing for the
   electron, whose closure is not hyperbolic. A coupling that is the same for every charged particle would
   need the figure-eight complement to be singled out for all of them; in the book it enters through the
   muon mass. That is a selection.
4. **Numerator.** The cusp holonomy of 4₁ is geometric: meridian and longitude translations with cusp shape
   2√3 i. It gives no power of q without a further choice of representation and framing; the ribbon twist of
   Sym⁸V is a power of q, but which object and which framing to use is not fixed by the rule. Not derived.
5. **Control.** Stated above: the same rule gives [7][8] for the Whitehead link, [13][14] for the
   Borromean rings and [17][18] for 5₂, and its cusp cells there are squares or different in number.

## 4. Verdict

**Selected, not derived.** Rule C singles out 8 for the figure-eight complement, invariantly (canonical
decomposition; maximal cusp area 2√3 = 8 · √3/4). Getting [9] and [10] from that 8 needs two free choices
(strands on 2-cells; the symmetric power), and applying it to the fine-structure constant needs the
figure-eight complement to be chosen for every charged particle. The numerator is not produced. Nothing
here is a Lean theorem: the counts are SnapPy data and standard facts about the canonical decompositions
(Thurston's notes for the octahedral examples).

## 5. Braiding in non-abelian Stokes, and the double crossing (added 2027-01-02, after the owner's "braiding for NA-stokes")

- **Braiding.** Non-abelian Stokes writes the boundary holonomy as an ordered product of face terms, each carried to a base point along its own path. Swapping two neighbours is the Hurwitz move `(a, b) ↦ (a b a⁻¹, a)`. This is a braid-group action that leaves the ordered product unchanged. So the braiding is already part of Stokes, and `n` faces give `n` strands. This is consistent with §2 but adds no reason to pick 2-cells over edges.
- **Double crossing of `V` round `V_n`** (scale `r² q = 1`). It acts as `q^n` on `V_{n+1}` and as `q^-(n+2)` on `V_{n-1}`. Three facts are proved for every `n` in [`DoubleCrossingChannels.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/DoubleCrossingChannels.lean) (lean-direct exit 0; axioms `propext` and `Quot.sound` only):
  - The product of the two channel values, each counted once, is `q⁻²`. For a single crossing the two values multiply to `−q⁻¹`.
  - The determinant on the fibre `V_n ⊗ V` is exactly 1, because the channel dimensions are `n+2` and `n`. A determinant or torsion on fibres therefore gives no power of `q`. Using the one-per-channel product instead is a choice, unless the complex in question lives in the algebra of channels.
  - The closed double crossing satisfies `q^n [n+2] + q^-(n+2) [n] = [2n+2]`. Normalised, it is `[2n+2]/([n+1][2])`, which has `[n+1]` in its denominator, not `[n+1][n+2]`.
- **Status of the numerator.** It is still not derived. Neither a `q⁻¹` nor a `q⁻²` is produced by Stokes without a further choice. Nothing here has been compared against the fine-structure constant.

## 6. Partner result (session_01EucfRqUgHj8WssG2gQj3in, reported 2027-01-02, not yet public)

- **A Koszul complex does count each channel once.** Apply Hom(S, –) to S^(t−2) ⊗ Λ² → S^(t−1) ⊗ V → S^t. It has determinant [t] on the channel S^t and 1 on S^(t−2), up to units ±q^m.
- **It still does not give q⁻².** A torsion is defined only up to such units. The double crossing does not extend to the complex, and an automorphism that does extend has alternating determinant 1, because the complex is exact. So this complex does not give the numerator either.
- **The 6j symbol with one V edge puts strands on edges.** It gives no reason to prefer 2-cells (§3, choice 1); if anything it favours edges.
