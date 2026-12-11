---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-043-36-counting-triple-crossings-and-faces
section_title: "Counting triple crossings and faces"
section_number: 3.6
pages: 34-36
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
From Thurston [Thur04], the number of triple crossings in any triple c rossing diagram in
a disk is a function solely of the strand order along the boundary, an d can be obtained as
34
follows. Take a linear order of the strand endpoints which is consiste nt with the circular
order. Then we say two strands ac and bd, directed from a to c and b to d respectively,
have a parallel crossing if their endpoints are in the order a<b<c<d ord<c<b<a .
Lemma 3.13 ([Thur04]). In a minimal triple-crossing diagram in a disk, the number of
triple crossings is the number of pairs of strands with a para llel crossing.
Now take a triple crossing diagram on the unit square [0 , 1]2 obtained from a convex
integral polygon N as in Section 2. Let e1,...,e n∈ Z2 be the primitive sides of N.
Lemma 3.14. The number of triple crossings is twice the area of N.
Proof. A minimal triple crossing diagram can be obtained by starting with a con ﬁguration
of straight geodesics on the torus [0 , 1]2, one for each ei, and then isotoping them into
position.
We count the number of parallel crossings in a standard conﬁgurat ion of the geodesics
ei and then notice that this number is invariant when we isotope the str ands to their ﬁnal
position.
Let τ ∈ R2 be a vector with positive coordinates having irrational ratio, and let
vmin,vmax be respectively the unique vertices of N which minimize, respectively maximize
v·τ . Let NR be the set of sides of N between vmin and vmax in counterclockwise order
and NL be the set of sides of N betweenvmax and vmin in counterclockwise order. Then
after a circular re-indexing, say that e1,...,e k∈NR and ek+1,...,e n∈NL.
Let p = ετ ∈ [0, 1)2 for some suﬃciently small ε. Start by drawing all geodesics ei
in the torus through p. No geodesic contains the origin by irrationality of τ ; order the
boundary points on the square counterclockwise starting from th e origin. Then ei and
ej have a parallel crossing at p if and only if ei and ej are either both in NR or both in
NL. Moreover if p is suﬃciently close to the origin all other crossings of ei and ej will be
parallel or non-parallel according to the crossing at p.
Thus the number of parallel crossing strands in total is
∑
1≤i<j≤k
|ei∧ej| +
∑
k+1≤i<j≤n
|ei∧ej|.
However the area of the part of N below the line through vmin and vmax is 1/2 of
e1∧e2 + (e1 +e2)∧e3 +··· + (e1 +··· +ek−1)∧ek =
∑
1≤i<j≤k
|ei∧ej|,
as can be seen by triangulating this polygon using extra edges from vmin to each other v.
Similarly for the upper part of N.
Now as we isotope the geodesics ei, without letting a strand cross the origin, it is easy
to see that the number of parallel crossings does not change.
35
Let us denote by B and W the number of black and white faces for a triple point
diagram graph G on the torus arising from a Newton polygon N. Let V be the number
of vertices of G, that is the number of the triple crossings.
Proposition 3.15. One has
B =W =V = number of the triple crossings = 2(area of N ).
Proof. Euler’s formula for the triple point diagram G gives V−E +F = 0. Counting
ﬂags (vertex, edge) we get 6 V = 2E. Therefore F = 2V .
Lemma 3.11 implies that B = W . Indeed, the white (respectively black) domains of
a triple point diagram G became the white (respectively black) vertices of the bipartite
graph Γ. Thus F =B +W impliesB =W =V . Lemma 3.14 implies the last statement.
