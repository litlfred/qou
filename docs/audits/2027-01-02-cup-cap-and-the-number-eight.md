# Do a cup and a cap, as two tetrahedra, single out degree 8?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.

Owner, 2027-01-02: "the 8 is the cap and cup two triangle faced tetrahead joined to do non-abenal stokes.   funadmental part of volume/mass/geom/kashev conj etc."

## 1. Rules, fixed before any computation

Degree 8 counts as singled out by the cup and the cap only if all of these hold. No comparison with the measured coupling is made.

- **R1, count.** The number 8 must belong to the glued object, not to the way it is cut: it must survive the moves between triangulations (2-3 and 1-4).
- **R2, one strand for each side.** A rule valid for every face must put exactly one V on a side: a nonzero natural map from V to what the face carries.
- **R3, symmetry.** The closed evaluation must see the symmetric part V_8 of the eight strands, not only the invariant part.
- **R4, division.** The tetrahedral symbol of the pair must give 1/([9][10]) and no other 1/([n][n+1]).
- **R5, Kashaev.** The form sum |(q)_k|^2 must occur for the pair of a tetrahedron and its mirror in general, not only for the figure-eight.

If R2 or R3 fails, 8 is a count and not the reason for [9][10].

The rules were committed in 10541b5385, before the checks below.

## 2. Answer

**8 is a true count for this picture, and not the reason for [9][10].** R1, R3 and R4 fail. R2 fails for a simple fibre; for the algebra A of the book there is a map, but it does not select V. R5 is shown only for its analogue with the ordinary 6j symbol.
What the cup and the cap do give is the division, more simply than in the earlier note (section 6).

## 3. R1, the count: fails

Glue a tetrahedron to its mirror along all four faces. The result is the 3-sphere, cut into 4 vertices, 6 edges, 4 faces and 2 tetrahedra. It has 8 face sides, and the corners cut off 8 triangles, two on each of four spheres.

Every closed gluing of T tetrahedra has 4T face sides and 4T corner triangles. So "8" says T = 2. The moves that leave a state sum unchanged change T: 2-3 gives 12, 1-4 gives 20.
The same holds for the figure-eight: its 8 is a property of the cut, here the canonical one. In the double, the 8 corner triangles lie on four spheres; in the figure-eight complement they lie on one torus.

The gluing used in the orthogonality of the 6j symbols is another one: two faces are glued, the edge between them is summed over, and 2 x 2 = 4 sides stay outside. They fold onto two triangles.

## 4. R2, one V on each side: not selected

*State sum.* A face carries the space Hom(V_i x V_j, V_k). For V this is 0 or one-dimensional. It is a number space, not a strand.

*Curvature.* The curvature on a face is an endomorphism of a fibre E. For a simple E, End E contains only strands of even degree: End V = 1 + V_2, and in general V_0 + V_2 + ... . So there is no nonzero natural map from V to End E.
Reason: the sign -1 acts on V as -1 and on End E trivially. This excludes one V for each side, for every simple E.

*The book's fibre is not simple.* There the Dirac operator lies in End(A), and A contains V: multiplication gives a nonzero natural map V -> End(A). The same holds for a sum of strands of even and odd degree.
But such a map exists for every strand that A contains. So R2 does not fail there; it leaves the strand on a side free, and does not select exactly one V. (Found by the independent check.)

*A near miss.* End V = V x V* is two strands. With one curvature for each of the 4 faces this is again 8 strands. That is a second way to read 8 into the picture, found after the fact. It meets the same problem at R3.
With a curvature on each of the 8 sides the count would be 16.

The two countings in the lead also differ: 8 = one tetrahedron, 4 faces, each with F and F'; and 8 = two tetrahedra with 4 faces each.

## 5. R3, the symmetric part: fails

V^(x8) contains V_8 once and the unit 14 times. Suppose the eight strands are the eight legs of one invariant vector, one leg for each side. That is a map from the unit: it sees only the 14 invariant parts.
At generic q there is no nonzero map from the unit to V_8, so the symmetric part contributes exactly 0. In diagrams: a symmetriser kills every cup.
In this case one gets [9] only by putting a symmetriser on an edge by hand, and then 8 is its colour, chosen again.

*Eight parallel strands, closed up,* are another case. The trace is [2]^8, and it sees every part: [9] occurs in it once, from V_8, together with all the other parts.
The closure of n strands contains [n+1] in the same way for every n. So R3 fails as a selection here too. (Found by the independent check.)

## 6. R4, the division: holds for every n

A cup or a cap is a tetrahedron with one trivial edge. Its symbol is, with b and c the degrees on the other edges (55 exact cases, and a standard formula):

> symbol^2 = 1 / ([b+1][c+1])

One V joins b and c, so c = b + 1. With n = b + 1 strands the value is **1/([n][n+1])**. This is the division in the formula, from a cup and a cap, with V opposite the trivial edge.
It holds for every n. If only V and the trivial edge are allowed, the possible values are 1, 1/[2] (n = 1) and 1/[2]^2. So the cup and cap of the strand V alone give n = 1, not n = 9.

The square is unchanged by q -> 1/q, so it supplies no factor q.

## 7. R5, Kashaev: only the analogue is shown

|(q)_k|^2 = (q)_k (1/q)_k has the form of a symbol times its mirror. For the ordinary 6j symbol this form is general: it is the orthogonality relation (158 exact cases), and its value is 1.
For Kashaev's own symbol, at a root of unity, this was not checked.
Geometrically, a tetrahedron and its mirror, glued along all faces, have signed volume v - v = 0.
The figure-eight also has two tetrahedra, but its faces are glued in another way. Its volume is 2v, and its sum grows. So the volume comes from the gluing, and the figure-eight is not an instance of cup and cap glued along all faces.
In ordered triangulations the two tetrahedra of the figure-eight carry opposite signs. That sign belongs to the ordering, not to the volume. (By hand; the growth is in Lean in the corpus, `tendsto_kashaev_constant`.)

## 8. What is left

| Part of q[9][10] | Source found | Open |
|---|---|---|
| division by [n][n+1] | cup and cap, section 6 | why this symbol, and why squared, is the coupling |
| n = 9 | none | yes |
| factor q | none | yes |

What would reopen it: a rule that puts a colour on an edge, and not on a face, and fixes the colour 8 without a choice.

## 9. Checks and literature

Script: `scripts/cup_cap_eight_check.py`, exact. Sections 4, 5 and 7 were corrected after an independent reading. By hand, not in Lean: sections 3 to 5 in general, the formula of section 6 beyond the cases, section 7.

- V. Turaev, O. Viro, *State sum invariants of 3-manifolds and quantum 6j-symbols*, Topology 31 (1992): state sum, colours on edges. In the corpus as `turaev-viro1992`; not reread.
- L. Faddeev, R. Kashaev, *Quantum dilogarithm*, and R. Kashaev, *Quantum dilogarithm as a 6j-symbol*, arXiv:hep-th/9411147: the sum |(q)_k|^2. Seen in a search result only.
- Corpus: `2026-12-06-kashaev-4_1-explained-and-proved.md`, `2027-01-02-what-can-produce-nine-ten.md` section 6, and the cusp-cell note on #22776 (reported to me, not reread). Search by text patterns, not the full six-path check.
