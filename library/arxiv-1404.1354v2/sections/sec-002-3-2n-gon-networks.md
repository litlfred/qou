---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-002-3-2n-gon-networks
section_title: "2n-gon networks"
section_number: 3
pages: 6-8
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
On the cubic lattice, initial conditions are stepped surfaces, with moves from one stepped
surface to another corresponding to the addition or removal of a cube. The Boolean lattice
is a cell complex and although its dimension is not 3, addition and removal of a 3-cube still
represents a well deﬁned family of moves between 2-chains in a family of 2-chains sharing a
common boundary. These two-chains, which correspond to initial conditions, are described
by tilings of a 2n-gon, as we now describe. One of these tilings is called the standard tiling
and is shown in Figure 3 (ignore the dotted lines for now).
1 a
b
c
d
e
f
g h
i
jkl m
n
o p
Figure 3: The standard network. White vertices will be those with σ(v) =−1.
6
LetPn be the regular 2n-gon with unit length edges, oriented so that it has a horizontal
edge. Let v0 be the vertex of Pn which is the left endpoint of the lower horizontal edge.
Place Pn so that v0 is at the origin in R2. The polygon Pn is the projection to the plane of
then-cube [0, 1]n with the property that for each j∈ [n], the basis vector ej projects to the
vectorej :=eπi(j−1)/n.
The tilings of Pn we consider are tilings by translations of the set Wn of tiles, whereWn
is the set of rhombi Rjk with unit edges parallel to two distinct edges ej and ek of Pn. The
setWn has cardinality
(n
2
)
. Each tile in Wn occurs precisely once in each tiling. It may
not be obvious that there exist such tilings (or even that the areas of tiles in Wn sum to the
area of Pn) but the following construction of the standard tiling shows there to be at least
one such tiling. Deﬁne the standard tiling T0 by placing all rhombi Ri,i+1 with their lowest
point at the origin (in the case of R12, the leftmost lowest point). In the n− 2 gaps between
the uppermost extensions of these, place the rhombi Ri,i+2, and continue this way until the
rhombus R1n is placed, ﬁlling the last hole in P2n. This tiling has the property that the
vertices are precisely the points v0 +∑
j∈Gej for some set G of consecutive elements of [n].
A “cube move” consists in taking three tiles of T whose union is a hexagon and replacing
them with the three same tiles in the other order, eﬀectively “pushing” the tiling across a
3-cube. Lifting back to Bn, one sees that all the 2-chains have the same boundary, which is
the lifting of the boundary of Pn toBn. Each vertex v of the tiling lifts to a lattice point in
Bn, which is the sum of ej for all j such that ej is on the path from the origin to v using
edges of the tiling. The space of all tilings of Pn byWn is connected under cube moves:
see [Ken93].
Labeled tilings
A 2n-gon network is a labeled 2n-gon tiling. Formally, this means it is a pair ( T,F ) where
T is a tiling and F is a real or complex function on U(T ), the set of faces and vertices of T .
(In the last section we consider quaternionic networks and matrices.)
Two networks are equivalent if one can be obtained from the other by a sequence of
cube moves, in which the tiles are replaced by a cube move and the vertex and face values
undergo a hexahedron transformation, meaning that the values on the center vertex a0 and
the facesa1,a 2,a 3 are transformed toa∗
0,a∗
1,a∗
2,a∗
3 on the new network or vice versa. We also
allow as an equivalence move multiplication of all values by a single nonzero constant; the
hexahedron relations are homogeneous, hence always preserved by such scaling. We say that
a 2n-gon network is generic if it and all equivalent networks have only nonzero labels.
Proposition 3.1. The equivalence class of a generic network contains precisely one network
(T,F ) for a given T such that F (v0) = 1.
7
In other words, if two sequences of cube moves lead to the same tiling, then the resulting
network does not depend on the sequence of cube moves leading to it. The proof will follow
from Theorem 4.2 below; see the remarks after the proof of that theorem.
