# Counting a fold: ordered Stokes on two joined tetrahedra

Owner, verbatim, relayed by swarm manager #2 (2027-01-02):
- *"9 from the tertrahedera symmetries that we need to rotate through?"*
- *"during a folding computaiton for example / non-abelan stokes computaiton"*
- *"or the 9 is the wick/reeb loop count for empty knot to traverse tetrahedra and do nothing"*
- *"[ ] from association of non-abelan sotkes to volume conjecutre?"*
- *"this is cap and cup applied to vaccum loop/empty loop?"*
- *"need non-abeliabn stokes written with [ ] ?"*

Earlier notes: `docs/audits/2027-01-02-ten-edges-of-two-joined-tetrahedra.md` and `docs/audits/2027-01-02-the-dual-of-the-photon-trace.md` §7. There [9] and [10] did not follow, among other reasons because numbering the edges is a choice.

## 1. Setting and rules, fixed before any count

**S1. The body.** Two tetrahedra joined along a triangle: 5 corners (3 on the rim, 2 tips), 9 edges, 6 outer faces, a closed surface (a sphere). After the 2-3 move: three tetrahedra around the new edge that joins the tips; 10 edges; the outer surface is the same.

**S2. The book's fold and its Stokes law.** The only forms used are those on the pages:
- `thm:shaped-tetrahedra-qsc-and-nonabelian-stokes` item 1, with its complement remark: edge transports g_ij in any group, facet holonomies f_ijk, and the law f₀₁₂ f₀₂₃ = f₁₂₃⁽⁰⁾ f₀₁₃;
- `prop:qtetrahedron-hinge-fold-stokes`: fold one facet across a hinge, with four face holonomies;
- `prop:kron-apex-fold-stokes`: remove the apex, leaving three kites whose product is the conjugated base loop;
- `prop:quantum-six-j-identities`: colours, loop weight (−1)^x [x+1], faces with a + b + c even and the triangle inequalities, and the 2-3 move as the pentagon identity.
No other holonomy is assumed. In particular, nothing puts a crossing σ on an edge unless a page does.

**S3. Reading off "stacked crossings".** The telescoped Stokes form σⁿ − σ⁻ⁿ = h·Σ_k σ^{n−1−2k} needs n crossings **of one pair of strands, in one order**. To read off n, the ordered Stokes product of the fold is written out, and it is checked whether its letters are crossings of one pair. If they are transports of different pairs of corners, or if they cancel, that is the answer, and no n is assigned.

**S4. Gauge.** Transports along a spanning tree of the 5 corners (4 edges) can be set to 1 by a change of frame at the corners. Only the number of independent loops after gauge counts as content: 9 − 4 = 5 before the move and 10 − 4 = 6 after it.

**S5. Walks.** A walk that uses each edge once (an Euler trail) is counted on the 1-skeleton, for two simplices joined along e corners, for general e. Its holonomy is computed for a flat connection. No cost per step is assumed unless a page gives one.

**S6. Letters or states.** Whether a step corresponds to a letter or to a state is decided from `prop:quantum-six-j-identities` (colour x = x strands, x + 1 states, loop [x + 1]). It is decided before the count, not by the result.

**S7. No rule is sought that returns 9 and 10.** If the fold gives another n, if the letters are not stacked on one pair, if the result depends on the net, or if only 5 and 6 survive gauge, that is the answer. No measured value; no comparison with 137. Note, script and Lean only; no page text.
