---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-001-2-the-hexahedron-relation-and-matrix-minors
section_title: "The hexahedron relation and matrix minors"
section_number: 2
pages: 4-6
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
Let a be a function on the set of vertices and faces of a cube. Label the vertices and faces
of a cube by indices 0 thorugh 9 and 0 ∗, 1∗, 2∗ and 3∗ so that the values of a, denoted by
a0,...,a 9,a∗
0,...,a ∗
3 are arranged on the cube as in Figure 1.
a0
*
a1
*
a2
* a3
*
a4
a5a6
a7
a8 a9
a0
a1
a2a3
a4
a5a6
a7
a8 a9
Valley view Peak view
Figure 1: The variables in the hexahedron relation
The functiona is said to satisfy the hexahedron relation on this cube if the following four
polynomial identities hold.
a∗
1a1a0 = a1a2a3 + a7a8a9 + a0a4a7 (1)
a∗
2a2a0 = a1a2a3 + a7a8a9 + a0a5a8 (2)
a∗
3a3a0 = a1a2a3 + a7a8a9 + a0a6a9 (3)
a∗
0a2
0a1a2a3 = ( a1a2a3)2 + a1a2a3(2a7a8a9 + a0a4a7 + a0a5a8 + a0a6a9) +
+(a8a9 + a0a4)(a9a7 + a0a5)(a7a8 + a0a6). (4)
Note that the relation is symmetric under cyclic rotation around the a0a∗
0 axis; one can
check that this relation is also “top-down” symmetric: symmetric under the reversal
a∗
0↔a0, a∗
1↔a1, a∗
2↔a2, a∗
3↔a3, a4↔a7, a5↔a8, a6↔a9.
4
This relation was introduced in [KP13], where the cube was taken to vary over cells of the
cubic lattice Z3 and the hexadron relations taken to deﬁne translation invariant relations on
a function on vertices and faces of the cubic lattice. The relations were shown there to be
compositions of six cluster mutations. Initial conditions in this case correspond to stepped
surfaces in the cubic lattice and the cluster structure implies that all variables are Laurent
polynomials in any set of initial variables.
In the present work, we show that the hexahedron relation is the relation satisﬁed by the
minors of a matrix. This requires placing the hexahedron relations on the Boolean lattice
Bn (then-cube{0, 1}n with its natural partial order) in place of the cubic lattice Z3. We do
so by allowing the cube in Figure 1 to vary over Boolean intervals of rank 3 in the rank- n
Boolean lattice. We do this in a way that obtains the picture in Figure 2, which we now
explain.
-M13
13
-M13
23
M3
1 -M12
13
M1
1
-M123
123M3
3
-M23
23
1 -M12
12
M2
2
M2
1
-M12
23M3
2
M1
1
-M123
123M3
3
-M23
23
1 -M12
12
Figure 2: Arrangement of principal and near principal minors on B3
Fixn and an intervalI := [S,S∪D] of rank three inBn. The order preserving bijection α
between{1, 2, 3} andD induces a bijection betweenB3 andI, explictly α∗(A) = (S∪α[A]).
The notation for matrix minors becomes less cluttered if we use MB
A in place of Mα∗(B)
α∗(A)
when the set S can be understood. Using this abbreviation, write the principal minor MA
A
at the element A∈B 3. Interpreting the Hasse diagram of B3 as a cube, each of the six
faces is a rank-2 interval. If A and B are the two middle-rank elements of such an interval,
then associate with the corresponding face the almost principal minor MB
A orMA
B , choosing
whichever one of these is odd. We now have a set of eight principal and six odd almost
principal minors of M associated with the eight vertices and six faces of B3. We need to
change the signs of seven of these, namely the vertices of rank 2 and 3 and the upper faces.
Invoking the hexahedron recurrence is now a matter of matching to Figure 1, which we do
in a slightly non-intuitive manner, matching M∅
∅ to a8, M 1
1,M 2
2 and M 3
3 to a4,a 0 and a6
respectively, and so on (there is only one way to extend this graph isomorphism to the whole
cube). The result is Figure 2.
5
Lemma 2.1. Under the correspondence between the diagrams in Figures 1 and 2, the minors
of M satisfy the hexahedron relation.
Proof. Whenn = 3, the only choice for S isS =∅ and the abbreviation and actual notation
MB
A coincide. In this case the proof is a quick algebraic veriﬁcation. Muir’s law of extensible
minors [Mui83], states that “a homogeneous determinantal identity for the minors of a
matrix remains valid when all the index sets are enlarged by the same disjoint index set.”
(See [BB08] for this wording and [BS83, Section 7] for a proof). Here, homogeneity means
that every monomial in the identity is a product of determinants of degrees summing to the
same value. In the ﬁrst three hexahedron identities (1)–(3) every monomial has degree 4,
while in (4), every monomial has degree 8. The conclusion of Muir’s law is the conclusion of
the lemma.
