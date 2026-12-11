---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-099-68-some-examples
section_title: "Some Examples"
section_number: 6.8
pages: 158-172
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
S3 −Ck is obtained from a solid torus, with the cell division below on its boundary,
by deleting the vertices and identifying.
6.35
To construct a hyperbolic structure for S3 −Ck, cut the solid torus into two drums.
Thurston — The Geometry and Topology of 3-Manifolds
145
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
Let P be a regular k-gon in H3 with all vertices on S2
∞. If P ′ is a copy of P obtained
by displacing P along the perpendicular to P through its center, then P ′ and P can
be joined to obtain a regular hyperbolic drum. The height of P ′ must be adjusted
so that the reﬂection through the diagonal of a rectangular side of the drum is an
isometry of the drum. If we subdivide the drum into 2k pieces as shown,
6.36
the condition is that there are horospheres about the ideal vertices tangent to three
faces. Placing the ideal vertex at ∞in upper half-space, we have a ﬁgure bounded
by three vertical Euclidean planes and three Euclidean hemispheres of equal radius r.
Here is a view from above:
146
Thurston — The Geometry and Topology of 3-Manifolds
6.8. SOME EXAMPLES
From this ﬁgure, we can compute the dihedral angles α and β of the drum to be
α = arc cos
cos π/k
√
2

,
β = π −2α.
Two copies of the drum with these angles can now be glued together to give a hyper-
bolic structure on S3−Ck. (Note that the total angle around an edge is 4α+2β = 2π.
Since the horospheres about vertices are matched up by the gluing maps, we obtain
a complete hyperbolic manifold).
From Milnor’s formula (6), p. 7.15, for the volume, we can compute some values.
6.37
k
v(S3 −Ck)
v(S3 −Ck)/k
2
0
0
(Seifert ﬁber space)
3
5.33349
1.77782
∼PSL(2, O7)
4
10.14942
2.53735
∼PSL(2, O3)
5
14.60306
2.92061
6
18.83169
3.13861
7
22.91609
3.27373
10
34.691601
3.4691601
50
182.579859
3.65159719
200
732.673784
3.66336892
1000
3663.84264
3.66384264
8000
29310.8990
3.66386238
∞
∞
3.66386238
Whitehead link
Thurston — The Geometry and Topology of 3-Manifolds
147
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
Note that the quotient space (S3 −Ck)/Zk by the rotational symmetry of Ck is
obtained by generalized Dehn surgery on the White head link W, so the limit of
6.38
v(Ck)/k as k →∞is the volume of S3 −W.
Note also that whenever k divides l, then there is a degree
l
k map from S3 −Cl
to S3 −Ck. This implies that v(S3 −Cl)/l > v(S3 −Ck)/k. In fact, from the table
it is clear that these numbers are strictly increasing with k.
The cases k = 3 and 4 have particular interest.
Example 6.8.2. The volume of S3 −C3 per cusp has a particularly low value
(1.7778). The holonomy of the hyperbolic structure can be described by
H(A) =
 1
α
0
1

H(B) =
 1 + α
α
−α
1 −α

H(C) =
 1
0
−α
1

where α = −1+√−7
2
. Thus π1(X3 −C3) is a subgroup of PSL(2, O7) where Od is the
ring of integers in Q
√
−d. See §7.4. Referring to Humbert’s formula 7.4.1, we ﬁnd
v(H3/ PSL(2, O7) = .8889149 . . ., so π1(S3 −C3) has index 6 in this group.
Example 6.8.3. When k = 4, the rectangular-sided drum becomes a cube with all
dihedral angles 60◦. This cube may be subdivided into ﬁve regular ideal tetrahedra:
6.39
148
Thurston — The Geometry and Topology of 3-Manifolds
6.8. SOME EXAMPLES
Thus S3−C4 is commensurable with S3−ﬁgure eight knot, since π1(S3−C4) preserves
a tiling of H3 by regular ideal tetrahedra.
commensurable with PSL(2, O3)
S3 −Ck is homeomorphic to many other link complements, since we can cut along
any disk spanning a component of Ck, twist some integer number of times and glue
back to obtain a link with a complement homeomorphic to that of Ck. Further-
more, if we glue back with a half-integer twist, we obtain a link whose complement
is hyperbolic with the same volume as S3 −Ck. This follows since twice-punctured
spanning disks are totally geodesic thrice-punctured spheres in the hyperbolic struc-
ture of S3 −Ck. The thrice-punctured sphere has a unique hyperbolic structure, and
all six isotopy classes of diﬀeomorphisms are represented by isometries.
6.40
Using such operations, we obtain these examples for instance:
Example 6.8.4.
commensurable with C3
The second link has a map to the ﬁgure-eight knot obtained by erasing a compo-
nent of the link. Thus, by 6.5.6, we have
v(S3 −C3) = 5.33340 . . . > 2.02988 = v(S3 −ﬁgure eight knot).
These links are commensurable with C3, since they give rise to identical tilings of
H3 by drums. As another example, the links below are commensurable with C10:
Example 6.8.5.
Thurston — The Geometry and Topology of 3-Manifolds
149
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
k = 5 Commensurable with C10
v = 34.69616
6.41
The last three links are obtained from the ﬁrst by cutting along 5-times punctured
disks, twisting, and gluing back. Since this gluing map is a diﬀeomorphism of the
surface which extends to the three-manifold, it must come from an isometry of a
6-punctured sphere in the hyperbolic structure. (In fact, this surface comes from the
top of a 10-sided drum).
The compex modulus associated with a cusp of Cn is
1
2

1 +
s
1 + sin2 π
n
cos2 π
n
i

.
Clearly we have an inﬁnite family of incommensurable examples.
By passing to the limit k →∞and dividing by Z, we get these links commensu-
rable with S3 −W and S3 −B, for instance:
Example 6.8.6.
Many other chains, with diﬀerent amounts of twist, also have hyperbolic struc-
tures. They all are obtained, topologically, by identifying faces of a tiling of the
boundary of a solid torus by rectangles. Here is another inﬁnite family D2k(≥3)
which is easy to compute:
6.42
Example 6.8.7.
150
Thurston — The Geometry and Topology of 3-Manifolds
6.8. SOME EXAMPLES
Hyperbolic structures can be realized by subdividing the solid torus into 4 drums
with triangular sides:
6.43
Regular drums with all dihedral angles 90◦can be glued together to give S3 −Dk.
By methods similar to Milnor’s in 7.3, the formula for the volume is computed to be
v(S3 −D2k) = 8k
µ(π
4 + π
2k) + µ(π
4 −π
2k)

.
Thus we have the values
k
v(S3 −D2k)
v(S3 −D2k)/(2k)
3
14.655495
2.44257
4
24.09218
3.01152
5
32.55154
3.25515
6
40.59766
3.38314
100
732.750
3.66288
1000
7327.705
3.66386
∞
∞
3.66386
Thurston — The Geometry and Topology of 3-Manifolds
151
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
The cases k = 3 and k = 4 have algebraic signiﬁcance. They are commensu-
rable with PSL(2, O1) nad PSL(2, O2), respectively. When k = 3, the drum is an
octahedron and v(S3 −D2k) = 4v(S3 −W).
Note that the volume of (S3 −D12) is 20 times the volume of the ﬁgure-eight knot
complement.
6.44
Two copies of the triangular-sided drum form this ﬁgure:
The faces may be glued in other patterns to obtain link complements. For instance,
if k is even we can ﬁrst identify
the triangular faces, to obtain a ball minus certain arcs and curves on the boundary.
6.45
If we double this ﬁgure, we obtain a complete hyperbolic structure for the com-
plement of this link, El:
Example 6.8.8.
152
Thurston — The Geometry and Topology of 3-Manifolds
6.8. SOME EXAMPLES
Alternatively, we can identify the boundary of the ball to obtain
Example 6.8.9.
In these examples, note that the rectangular faces of the doubled drums
6.46
have complete symmetry, and some of the link complements are obtained by gluing
maps which interchange the diagonals, while others preserve them. These links are
generally commensurable even when they have the same volume; this can be proven
by computing the moduli of the cusps.
There are many variations. Two copies of the drum with 8 triangular faces, glued
together, give a cube with its corners chopped oﬀ. The 4-sided faces can be glued,
to obtain the ball minus these arcs and curves:
The two faces of the ball may be glued together (isometrically) to give any of these
link complements:
6.47
Thurston — The Geometry and Topology of 3-Manifolds
153
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
Example 6.8.10.
v = 12.04692 = 1
2v(S3 −D8) > v(C3) (commensurable with PSL(2, Z√−2))
The sequence of link complements, Fn below can also be given hyperbolic struc-
tures obtained from a third kind of drum:
Example 6.8.11.
6.48
The regular drum is determined by its angles α and β = π −α. Any pair of
angles works to give a hyperbolic structure; one veriﬁes that when the angle α =
arc cos(cos π
2n −1
2), the hyperbolic structure is complete. The case n = 1 gives a
trivial knot. In the case n = 2, the drums degenerate into simplices with 60◦angles,
and we obtain once more the hyperbolic structure on F2 = ﬁgure eight knot. When
n = 3, the angles are 90◦, the drums become octahedra and we obtain F3 = B.
Passing to the limit n = ∞, and dividing by Z, we obtain the following link, whose
complement is commensurable with S3 −ﬁgure eight knot:
154
Thurston — The Geometry and Topology of 3-Manifolds
6.8. SOME EXAMPLES
Example 6.8.12.
v = 4 −05977 . . .
With these examples, many maps between link complements may be constructed.
The reader should experiment for himself. One gets a feeling that volume is a very
good measure of the complexity of a link complement, and that the ordinal structure
is really inherent in three-manifolds.
Thurston — The Geometry and Topology of 3-Manifolds
155
William P. Thurston
The Geometry and Topology of Three-Manifolds
Electronic version 1.1 - March 2002
http://www.msri.org/publications/books/gt3m/
This is an electronic edition of the 1980 notes distributed by Princeton University.
The text was typed in TEX by Sheila Newbery, who also scanned the ﬁgures. Typos
have been corrected (and probably others introduced), but otherwise no attempt has
been made to update the contents. Genevieve Walsh compiled the index.
Numbers on the right margin correspond to the original edition’s page numbers.
Thurston’s Three-Dimensional Geometry and Topology, Vol. 1 (Princeton University
Press, 1997) is a considerable expansion of the ﬁrst few chapters of these notes. Later
chapters have not yet appeared in book form.
Please send corrections to Silvio Levy at levy@msri.org.
CHAPTER 7
Computation of volume
by J. W. Milnor
7.1. The Lobachevsky function l(θ).
This preliminary section will decribe analytic properties, and conjecture number
theoretic properties, for the function
l(θ) = −
Z θ
0
log |2 sin u| du.
Here is the graph of this function:
Thus the ﬁrst derivative l′(θ) is equal to −log |2 sin θ|, and the second derivative
l′′(θ) is equal to −cot θ. I will call l(θ) the Lobachevsky function. (This name is not
quite accurate historically, since Lobachevsky’s formulas for hyperbolic volume were
expressed rather in terms of the function
Z θ
0
log(sec u) du = l(θ + π/2) + θ log 2
Thurston — The Geometry and Topology of 3-Manifolds
157
