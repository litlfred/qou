---
doc_id: arxiv-math-0611399v4
doc_title: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE"
section_id: sec-002-21-truncated-tetrahedra-and-d-blocks
section_title: "Truncated tetrahedra and D-blocks"
section_number: 2.1
pages: 3-6
source_pdf: arxiv-math-0611399v4.pdf
source_sha256: 591ec433e81b4746
toc_source: outline
doc_brief: "6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE — W e compute the asymptotical growth rate of a large family of Uq(sl2) 6j-symbols and we interpret our results in geometric terms by"
---
empty intersection and, through the embedding of the Klein model in RP3, let Hi be the hyperplane
delimiting Π i. Let us suppose that H3 ∩Hi ∩Hj ⁄= ∅, ∀i ⁄= j and that vt
.= Hi ∩Hj ∩Hk ∈ RP3 \ H3
for all distinct i, j, k, t ∈ { 1, 2, 3, 4}. Let also Ki be hyperplanes in H3 such that Ki intersects
4 F. COSTANTINO
PSfrag replacements
G
Figure 1.
Hj, Ht, Hk orthogonally for all distinct i, j, k, t ∈ { 1, 2, 3, 4} (one can check that Ki indeed exists
using the hyperboloid model for H3) and let us suppose that H3 ∩ Ki ∩ Kj = ∅, ∀i ⁄= j.
Deﬁnition 2.1. An hyperbolic truncated tetrahedron is the compact polyhedron in H3 bounded
by H1, ∪ . . . ∪ H4 ∪ K1, ∪ . . . ∪ K4. The faces of the truncated tetrahedron T are the hyperbolic
polygons T ∩ Hi, i = 1 , . . .4, its truncation faces are the hyperbolic triangles T ∩ Ki, i = 1 . . .4,
its egdes eij are the geodesic arcs T ∩ Hi ∩ Hj, ∀i ⁄= j and its angles αij are the internal dihedral
angles between Hi and Hj for all distinct i and j. As limit cases, we allow faces Hi and Hj to be
tangent in a point in ∂H3: in this case T is not compact (it has some ideal vertex), the edge eij is
just the point at inﬁnity Hi ∩ Hj and has length 0 and the dihedral angle αij is 0.
Example 2.2. The most remarkable example is when all the dihedral angles are 0: in t hat case T
is a regular ideal octahedron and all the faces and truncation face s are ideal triangles intersecting
orthogonally.
In the following we will use the following parametrization by dihedral an gles of truncated tetra-
hedra (see for instance Theorem 2.2 of [8]):
Theorem 2.3. A truncated tetrahedron with dihedral angles given by the en tries of ⃗ α∈ [0, π)6
exists and is unique up to isometry in H3 iﬀ for each truncation face the sum of the dihedral angles
on the three edges touching the face is less than π.
Deﬁnition 2.4 (D-blocks). Let T (⃗ α) be a truncated tetrahedron with dihedral angles ⃗ α∈ [0, π)6.
If ⃗ u∈ [0, 2π)6 we call the D-block D(⃗ u) the hyperbolic 3-manifold obtained by gluing two copies
T +( ⃗ u
2 ) and T −( ⃗ u
2 ) of T ( ⃗ u
2 ) oriented diﬀerently through the identity map on their faces.
When ⃗ u∈ (0, 2π)6, D(⃗ u) is topologically S3\4B3 with an hyperbolic structure having cone angle
singularities around the arcs dotted in Figure 1. The total angle aro und the arc corresponding to
the edge eij of T ( ⃗ u
2 ) is the corresponding component of ⃗ u. When some component of ⃗ uis 0, the
hyperbolic structure on S3 \ 4B3 has an annular cusp around the corresponding arc.
In any case ∂D(⃗ u) is the union of 4 totally geodesic spheres Si, i = 1 , . . .4 (round in Figure
1) each formed by the two truncation faces K +
i and K −
i respectively of T +(⃗ α) and T −(⃗ α), where
⃗ α= ⃗ u
2 . Each Si has 3 cone-angle singularities of total angle 2 αjk , 2αjt, 2αtk where i, j, k and t are
distinct and a cone-angle 0 singularity is a cusp.
6j-SYMBOLS, HYPERBOLIC STRUCTURES AND THE VOLUME CONJECTURE 5
PSfrag replacements
G
L
0
Figure 2.
2.2. Murakamy-Y ano’s formula.Let T (⃗ α) be an hyperbolic (proper or truncated) tetrahedron
whose dihedral angles are the entries of ⃗ α∈ [0, π)6 with αi and αi+3 corresponding to opposite
angles for i ∈ {0, 1, 2}. Let Ai = Exp(√−1αi) and let
U (z, T ) = 1
2 (Li2(z)+Li2(zA0A1A3A4) +Li2(zA0A2A3A5)+Li2(zA2A1A5A4)−
−Li2(−zA0A1A2)−Li2(−zA0A4A5)−Li2(−zA3A1A5)−Li2(−zA0A4A2))
where Li2(z) = −
∫ z
0
Log(1−t)
t dt. Let z± the two non-trivial solutions to the equation:
(1) d
dz U (z, T ) = π√−1
z k k ∈ Z
It turns out that whenever T (⃗ α) is hyperbolic (proper or truncated) then the norms of z± are 1
(see the proof of the Lemma in Section 1.1 of [21]). Let us call in what f ollows z+ (z−) the solution
with positive (negative) imaginary part. Let moreover be:
ˆ∆( a, b, c) = − 1
4 (Li2(−abc−1) + Li2(−bca−1) + Li2(−acb−1) + Li2(−a−1b−1c−1)
+(Log a )2 + (Log b )2 + (Log c )2)
ˆ∆( T ) = ˆ∆( A0, A1, A2) + ˆ∆( A0, A4, A5) + ˆ∆( A3, A1, A5) + ˆ∆( A3, A4, A2)
+ 1
2 (Log A 0 Log A 3 + Log A 1 Log A 4 + Log A 2 Log A 5)
(2) V (T ) =
√−1
2 (U (z−, T ) − U (z+, T ) + Log(z+)z+
∂U (z, T )
∂z |z=z+ − Log(z−)z−
∂U (z, T )
∂z |z=z−)
Theorem 2.5 (Murakamy-Yano [21], Ushijima [27]) .
(3) V ol(T (⃗ α)) = Im(U (z+, T ) + ˆ∆( T )) = −Im(U (z−, T ) + ˆ∆( T )) = −V (T )
A very nice geometric interpretation of the above formula has been provided by P. Doyle and
G. Leibon ([7], see also Y. Mohanty’s paper [15]).
6 F. COSTANTINO
