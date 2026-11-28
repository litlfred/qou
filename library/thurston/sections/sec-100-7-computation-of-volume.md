---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-100-7-computation-of-volume
section_title: "Computation of volume"
section_number: 7
pages: 172-184
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
for |θ| ≤π/2. However our function π(θ) is clearly a close relative, and is more
convenient to work with in practice. Compare Clausen [3]).
references are
at end of chapter
Another close relative of l(θ) is the dilogarithm function
ψ(z) =
∞
X
n=1
zn/n2
for |z| ≤1,
which has been studied by many authors. (See for example [1], [2], [8], [9], [12], [13].)
Writing
ψ(z) = −
Z z
0
log(1 −w) dw/w
(where |w| ≤1, the substitution w = e2iθ yields
7.2
log(1 −w) dw/w =
π −2θ + 2i log(2 sin θ)

dθ
for 0 < θ < π, hence
ψ(e2iθ) −ψ(1) = −θ(π −θ) + 2il(θ)
for 0 ≤θ ≤π. Taking the imaginary part of both sides, this proves the following:
7.3
Lemma 7.1.2. The Lobachevsky function has uniformly convergent Fourier series
expansion
l(θ) = 1
2
∞
X
n=1
sin (2nθ)/n2.
Apparently, we have proved this formula only for the case 0 ≤θ ≤π. However,
this suﬃces to show that l(0) = l(π) = 0. Since the derivative
dl(θ)/dθ = −2 log | sin 2θ|
is periodic of period π, this proves the following.
Lemma 7.1.3. The function l(θ) is itself periodic of period π, and is an odd
function, that is, l(−θ) = −l(θ).
It follows that the equation in 7.1.2 is actually valid for all values of θ.
The equation zn −1 = Qn−1
j=0(z −e−2πij/n) for z = e2πiu leads to the trigonometric
identity
2 sin nu =
n−1
Y
j=0
2 sin(u + jπ/n).
Integrating the logarithm of both sides and multiplying by n, this yields the following
for n ≥1, and hence for all n.
158
Thurston — The Geometry and Topology of 3-Manifolds
7.1. THE LOBACHEVSKY FUNCTION l(θ).
Lemma 7.1.4. The identity
l(nθ) =
X
j mod n
n l(θ + jπ/n)
is valid for any integer n̸ = 0. (Compare [14].)
Here the sum is to be taken over all residue classes modulo |n|. Thus for n = 2
7.4
we get
1
2l(2θ) = l(θ) + l(θ + π/2),
or equivalently
1
2l(2θ) = l(θ) −l(π/2 −θ).
As an example, for θ = π/6:
3
2l(π/3) = l(π/6).
(It is interesting to note that the function l(θ) attains its maximum,
l(π/6) = .5074 . . . ,
at θ = π/6.)
It would abe interesting to know whether there are any other such linear relations
between various values of l(θ) with rational coeﬃcients. Here is an explicit guess.
Conjecture (A). Restricting attention to angles θ which are rational multiples
of π, every rational linear relation between the real numbers l(θ) is a consequence of
7.1.3 and 7.1.4.
(If we consider the larger class consisting of all angles θ for which eiθ is algebraic
then it deﬁnitely is possible to give other Q-linear relations. Compare [4].)
A diﬀerent but completely equivalent formulation is the following.
7.5
Conjecture (B). Fixing some denominator N ≥3, the real numbers l(πj/N)
with j relatively prime to N and 0 < j < N/2 are linearly independent over the
rationals.
These numbers span a rational vector space vN, conjectured to have dimension
φ(N)/2, where it is easy to check that vN ⊂vM whenever N divides M. Quite likely
the elements l(πj/N) with 1 ≤j ≤φ(N)/2 would provide an alternative basis for
this vector space.
I have tested these conjectures to the following extent. A brief computer search
has failed to discover any other linear relations with small integer coeﬃcients for
small values of N.
Thurston — The Geometry and Topology of 3-Manifolds
159
7. COMPUTATION OF VOLUME
To conclude this section, here is a remark about computation. The Fourier series
7.1.2 converges rather slowly. In order to get actual numerical values for l(θ), it is
much better to work with the series
l(θ) = θ

1 −log |2θ| +
∞
X
n=1
Bn
2n
(2θ)2n
(2n + 1)!

,
which is obtained by twice integrating the usual Laurent series expansion for the
cotangent of θ. Here
B1 = 1
6,
B2 =
1
30, . . .
are Bernoulli numbers. This series converges for |θ| = π, and hence converges rea-
sonably well for |θ| ≤π/2.
7.6
7.2
Having discussed the Lobachevsky function, we will see how it arises in the com-
putation of hyperbolic volumes. The ﬁrst case is the ideal simplex, i.e., a tetrahedron
whose vertices are at ∞and whose edges are geodesics which converge to the vertices
at ∞. Such a simplex is determined by the dihedral angles formed between pairs of
faces. The simplex intersects any small horosphere based at a vertex in a triangle
whose interior angles are precisely the three dihedral angles along the edges meeting
at that vertex. Since a horosphere is isometric to a Euclidean plane, the sum of the
dihedral angles at an inﬁnite vertex equals 2π. It follows by an easy computation
that the dihedral angles of opposite edges are equal.
Call the three dihedral angles determining the simplex α, β, γ and denote the
simplex by Σα,β,γ. The main result of this section is:
Theorem 7.2.1. The volume of the simplex P
α,β,γ equals l(α) + l(β) + l(γ).
In order to prove this theorem a preliminary computation is necessary. Consider
the simplex Sα,β,γ pictured below, with three right dihedral angles and three other
7.7
dihedral angles α, β, γ and suppose that one vertex is at inﬁnity. (Thus α+β = π/2.)
160
Thurston — The Geometry and Topology of 3-Manifolds
7.2
It turns out that any simplex can be divided by barycentric subdivision into simplices
with three right angles so this is a natural object to consider. The decomposition of
P
α,β,γ is demonstrated below, but ﬁrst a computation, due to Lobachevsky.
Lemma 7.2.2. The volume of Sα,π/2−α,γ equals 1
4[l(α+γ)+l(α−γ)+2l(π/2−α)].
Proof. Consider the upper half-space model of H3, and put the inﬁnite vertex
of Sα,π/2−α,γ at ∞. The edges meeting that vertex are just vertical lines. Further-
more, assume that the base triangle lies on the unithemisphere (which is a hyper-
bolic plane). Recall that the line element for the hyperbolic metric in this model is
ds2 = dx2+dy2+dz2
z2
so that the volume element is dV = dz dy dz
z3
. Projecting the base tri-
angle to the (x, y) plane produces a Euclidean triangle T with angles α, π/2−α, π/2,
7.8
which we may take to be the locus 0 ≤x ≤cos γ, 0 ≤y ≤x tan α, with γ as above.
Remark. This projection of the unit hemisphere gives Klein’s projective model
for H2. The angles between lines are not their hyperbolic angles; rather, they are the
dihedral angles of corresponding planes in H3.
Now it is necessary to compute
(1).
V =
Z
x,y∈T
Z Z
z≥√
1−x2−y2
dx dy dz
z3
.
Integrating with respect to z gives
(2).
V =
Z
T
Z
dx dy
2(1 −x2 −y2).
Thurston — The Geometry and Topology of 3-Manifolds
161
7. COMPUTATION OF VOLUME
Setting a =
√
1 −x2, we have
7.9
(3).
V =
Z cos γ
0
dx
Z x tan α
0
dy
2(a2 −y2) =
Z cos γ
0
 x
4a log a + x tan α
a −x tan α

=
Z cos γ
0
dx
4a log 2(a cos α + x sin α)
2(a cos α −x sin α).
If we set x = cos θ, then a =
√
1 −x2 = sin θ and dx
a = −dθ. Then (3) becomes
(4).
V = 1
4
Z γ
π/2
−dθ log
2 sin(θ + α)
2 sin(θ −α)

= 1
4[l(γ + α) −l(γ −α) −l(π/2 + α) + l(π/2 −α)].
Since l(γ) −α) = −l(α −γ) and l(π/2 + α) = −l(π/2 −α) by 7.1.3, this is the
desired formula.
□
Suppose that two vertices are at inﬁnity in Sa,π/2−α,γ. Then α = γ. The lemma
above implies that volume
(Sα,π/2−α,a) = 1
4[l(2α) + 2l(π/2 −α)].
By lemmas 7.1.3 and 7.1.4
l(π/2 −α) = −l(π/2 + α)
and
l(2α) = 2
l(α) + l(α + π/2)

so that
(5).
Volume (Sα,π/2−α,α) = 1
2l(α).
To see how P
α,β,γ decomposes into simplices of the above type, consider the
upper half-space model of H3. Put one vertex at the point at inﬁnity and the base
7.10
on the unit sphere. Drop the perpendicular from ∞to the sphere and draw the
perpendiculars from the intersection point x on the base to each of the three edges
on the base. Connect x to the remaining three vertices. Taking the inﬁnite cone on
the lines in the base gives the decomposition. (See (A) below.) Projecting onto the
(x, y) plane gives a triangle inscribed in the unit circle with x projected into its center.
Figure (B) describes the case when x is in the interior of the base (which happens
when α, β, γ < π/2). Not that the pairs of triangles which share a perpendicular are
similar triangles. It follows that the angles around x are as described.
162
Thurston — The Geometry and Topology of 3-Manifolds
7.2
7.11
Each sub-simplex has two inﬁnite vertices and three dihedral angles of π/2 so
that they are of the type considered above. Thus
Volume
X
α,β,γ

= 2
 1
2l(γ) + 1
2l(β) + 1
2l(α)

.
In the case when x is not in the interior of the base triangle, Σα,β,γ can still be
thought of as the sum of six simplices each with three right dihedral angles. However,
some of the simplices must be considered to have negative volume. The interested
reader may supply the details, using the picture below.
Thurston — The Geometry and Topology of 3-Manifolds
163
7. COMPUTATION OF VOLUME
Example. The complement of the ﬁgure-eight knot was constructed in 3.1 by
gluing two copies of Σπ/3,π/3,π/3. Thus its volume is 6l(π/3) = 2.02988 . . ..
Remark. It is not hard to see that the (π/3, π/3, π/3) simplex has volume greater
than any other three-dimensional simplex. A simplex with maximal volume must
7.12
have its vertices at inﬁnity since volume can always be increased by pushing a ﬁnite
vertex out towards inﬁnity. To maximize V = l(α) + l(β) + l(γ) subject to the
restraint α + β + γ = 0 we must have l′(α) = l′(β) = l′(γ) which implies easily that
α = β = γ = π/3. (The non-diﬀerentiability of l(α) at α = 0 causes no trouble,
since V tends to zero when α, β or γ tends to zero.)
Theorem 7.2.1 generalizes to a formula for the volume of a ﬁgure which is an
inﬁnite cone on a planar n-gon with all vertices at inﬁnity. Let the dihedral angles
formed by the triangular faces with the base plane be (α1, . . . , αn) and denote the
ﬁgure with these angles by Σα1,...,αn.
164
Thurston — The Geometry and Topology of 3-Manifolds
7.3
Theorem 7.2.3. (i) Pn
i=1 αi = π. (ii) Volume (Σα1,...,αn) = Pn
i=1 l(αi).
Proof. The proof is by induction. The case n = 3 is Theorem 1. Suppose the
theorem to be true for n = k −1. It suﬃces to prove it for n = k.
7.13
Consider the base k-gon for Σα1,...,αk and divide it into a k −1-gon and a triangle.
Take the inﬁnite cone on each of these two ﬁgures. If the new dihedral angle on the
triangle side is β, the new angle on the k −1-gon side in π −β. By the induction
hypothesis

2
X
i=1
αi

+ β = π
and

n
X
i=3
αi

+ π −β = π.
Part (i) follows by adding the two equations. Similarly by the induction hypothesis,
Vol(Σα1,α2,β) =

2
X
i=1
l(αi)

+ l(β)
and
Vol(Σα3,...,αn,π−β) =

n
X
i=3
l(αi)

+ l(π −β).
Part (ii) follows easily since l(π −β) = −l(β).
□
Example. The complement of the Whitehead link was constructed from a regular
ideal octahedron which in turn, is formed by gluing two copies of the inﬁnite cone
on a regular planar quadrilateral. Thus its volume equals 8l(π/4) = 3.66386 . . ..
Similarly, the complement of the Borromean rings has volume 16l(π/4) = 7.32772 . . .
since it is obtained by gluing two ideal octahedra together.
7.3
It is diﬃcult to ﬁnd a general pattern for constructing manifolds by gluing in-
ﬁnite tetrahedra together. A simpler method would be to reﬂect in the sides of a
tetrahedron to form a discrete subgroup of the isometries of H3. Unfortunately this
method yields few examples since the dihedral angles must be of the form π/a, a ∈Z
in order that the reﬂection group be discrete with the tetrahedron as fundamental
domain. The only cases when the sum of the angles is π are Σπ/2,π/4,π/4, Σπ/3,π/3,π/3
7.14
and Σπ/3,π/3,π/6 corresponding to the three Euclidean triangle groups.
Here is a construction for polyhedra in H3 due to Thurston. Take a planar regular
n-gon with vertices at inﬁnity on each of two distinct planes in H3 and join the
corresponding vertices on the two ﬁgures by geodesics. If this is done in a symmetric
way the sides are planer rectangles meeting each other at angle β and meeting the
bases at angle α. Denote the resulting polyhedra by Nα,β. Note that 2α + β = π
since two edges of an n-gon and a vertical edge form a Euclidean triangle at inﬁnity.
Thurston — The Geometry and Topology of 3-Manifolds
165
7. COMPUTATION OF VOLUME
7.15
In order to compute the volume of Nα,β consider it in the upper half-space model
of H3. Subdivide Nα,β into n congruent sectors Sα,β by dividing the two n-gons into n
congruent triangles and joining them be geodesics. Call the lower and upper triangles
of Sα,β, T1 and T2 respectively. Consider the inﬁnite cones C1 and C2 on T1 and T2.
They have the same volume since they are isometric by a Euclidean expansion. Hence
the volume of Sα,β is equal to the volume of Q = (Sα,β ∪C2) −C1.
Evidently Q is an inﬁnite cone on a quadrilateral. To ﬁnd its volume it is necessary
to compute the dihedral angles at the edges of the base. The angles along the sides
are β
2. The angle at the front face is α + γ where γ is the angle between the front
face and the top plane of Nα,β. Consider the inﬁnite cone on the top n-gon of Nα,β.
7.16
By (1) of Theorem 7.2.3 the angles along its base are π/n. Thus γ = π/n and the
front angle is α + π/n. Similarly the back angle is α −π/n.
166
Thurston — The Geometry and Topology of 3-Manifolds
7.4
By (2) of Theorem 7.2.3 we have
(6).
Vol(Nα,β) = n Vol(Q) = n
2l(β/2) + l(α + π/n) + l(α −π/n)

.
If α and β are of the form π/a, a ∈Z then the group generated by the reﬂections
in the sides of Nα,β form a discrete group of isometries of H3.
Take a subgroup
Γ which is torsion free and orientation preserving. The quotient space H3/Γ is an
oriented, hyperbolic three-manifold with ﬁnite volume.
Since 2α + β = π the only choices for (α, β) are (π/3, π/3) and (π, 4, π/2). As
long as n > 4 both of these can be realized since β varies continuously from 0 to
n −2/n as the distance between the two base planes of Nα,β varies from 0 to ∞.
7.16
Thus we have the following:
Theorem 7.3.1. There are an inﬁnite number of oriented three-manifolds whose
volume is a ﬁnite rational sum of l(θ) for θ’s commensurable with π.
7.4
We will now discuss an arithmetic method for constructing hyperbolic three-
manifolds with ﬁnite volume. The construction and computation of volume go back
to Bianchi and Humbert. (See [5], [7], [10].) The idea is to consider Od, the ring
of integers in an imaginary quadratic ﬁeld, Q(
√
−d), where d ≥1 is a square-free
integer. Then PSL(2, Od) is a discrete subgroup of PSL(2, C). Let Γ be a torsion free
subgroup of ﬁnite index in PSL(2, Od). Since PSL(2, C) is the group of orientation
preserving isometries of H3, H3/Γ is an oriented hyperbolic three-manifold. It always
has ﬁnite volume.
Example. Let Z[i] be the ring of Gaussian integers.
A fundamental domain
for the action of PSL(2, Z[i]) has ﬁnite volume. Diﬀerent choices of Γ give diﬀerent
manifolds; e.g., there is a Γ of index 12 such that H3/Γ is diﬀeomorphic to the
Thurston — The Geometry and Topology of 3-Manifolds
167
7. COMPUTATION OF VOLUME
complement of the Whitehead link; another Γ of index 24 leads to the complement
of the Borromean rings. (N. Wielenbert, preprint).
Example. In case d = 3, Od is Z[ω] where ω =
−1+√−3
2
and there is a sub-
group Γ ⊂PSL(2, Z[ω]) of index 12 such that H3/Γ is diﬀeomorphic to the comple-
ment of the ﬁgure-eight knot. (R. Riley, [11]). In order to calculate the volume of
H3/ PSL(2, Od) in general we recall the following deﬁnitions. Deﬁne the discriminant,
7.18
D, of the extension Q(
√
−d) to be
D =
n d
if d ≡3(mod 4),
4d
otherwise.
If Od is considered as a lattice in T, then
√
D/2 is the area of T/Od . The Dedekind
ζ-function for a ﬁeld K is deﬁned to be
ζK(S) =
X
a
1/N(a)S
where
a runs through all ideals in O and N(a) = |O/a| denotes the norm of ζ(S) is also
equal to
Y
P
1
1 −
1
N(P)S
taking all prime ideals of P.
Theorem 7.4.1 (Essentially due to Humbert).
Vol
H3/ PSL(2, Od)

= D3/2
24 ζQ(
√
−d) (2)/ζQ(2).
This volume can be expressed in terms of Lobachevsky’s function using Hecke’s
formula
ζQ (
√
−d)(S)/ζQ(S) =
X
n>0
−D
n

ns .
Here
−D
n

is the quadratic symbol where we use the conventions:
(i) If n = p1, . . . , pt, pi prime then
−D
n

=
−D
p1
−D
p2

. . .
−D
pt

.
(ii) If p | D then
−D
p

= 0;
−D
1

= +1.
(iii) for p an odd prime
−D
p

=

+1
if −D ≡X2(mod p) for some X,
−1
if not.
168
Thurston — The Geometry and Topology of 3-Manifolds
7.4
(iv) For p = 2
−D
p

=
 +1
if −D ≡1 (mod 8),
−1
if −D ≡5 (mod 8).
(Note that −D̸ ≡3 (mod 4) by deﬁnition.)
The function n 7→
−D
n

is equal to 1/
√
−D times its Fourier transform;∗i.e.,
(1).
X
k mod D
−D
k

e2πikn/D =
√
−D
−D
n

.
Multiplying by 1/n2 and summing over n > 0 we get
(2).
X
n>0
1/n2
n−1
X
k=0
−D
k

e2πikn/D =
√
−D
X
n>0
−D
n

n2 .
For ﬁxed k the imaginary part of the left side is just the Fourier series for 2l(πk/D).
Since the right side is pure imaginary we have:
(3).
2
X
k mod D
−D
k

l(πk/D) =
√
D
X
n>0
−D
n

1/n2.
Multiplying by D/24 and using Hecke’s formula leads to
(4).
D/12
X
k mod D
−D
k

l(πk/D) = Vol
H3/ PSL(2, Od)

.
7.20
Example. In the case d = 3, 7.4.4 implies that the volume of H3/
PSL(2, Z[ω]

is 1
4
l(π/3) −l(2π/3)

= 1
2l(π/3). Recall that the complement of the ﬁgure-eight
knot S3 −K is diﬀeomorphic to H3/Γ where Γ had index 12 in PSL(2, Z[ω]). Thus it
has volume 6l(π/3). This agrees with the volume computed by thinking of S3 −K
as two copies of Σπ/3,π/3,π/3 tetrahedra glued together.
Similarly the volumes for the complements of the Whitehead link and the Bor-
romean rings can be computed using 7.4.4. The answers agree with those computed
geometrically in 7.2.
This algebraic construction also furnishes an inﬁnite number of hyperbolic man-
ifolds with volumes equal to rational, ﬁnite linear combinations of l (a rational
multiple of π). Note that Conjectures (A) and (B) would imply that any rational
relation between the volumes of these manifolds could occur at most as a result of
common factors of the integers, d, deﬁning the quadratic ﬁelds. In fact, quite likely
they would imply that there are no such rational relations.
∗Compare Hecke, Vorlesangen ¨uber algebr. Zahlen, p. 241. I am grateful to A. Adler for help
on this point.
Thurston — The Geometry and Topology of 3-Manifolds
169
7. COMPUTATION OF VOLUME
