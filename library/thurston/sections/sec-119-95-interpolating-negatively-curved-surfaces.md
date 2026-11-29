---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-119-95-interpolating-negatively-curved-surfaces
section_title: "Interpolating negatively curved surfaces"
section_number: 9.5
pages: 258-273
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Now we turn to the task of constructing a continuous family of surfaces moving out
9.29
to a geometrically inﬁnite tame end. The existence of this family, besides completing
the proof of 9.4.1, will show that a geometrically tame end has uniform geometry,
and it will lead us to a better understanding of ML0(S).
We will work with surfaces which are totally geodesic near their cusps, on esthetic
grounds.
Our basic parameter will be a family of compactly supported geodesic
laminations in ML0(S). The ﬁrst step is to understand when a family of uncrumpled
surfaces realizing these laminations is continuous and when discontinuous.
242
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
Definition 9.5.1. For a lamination γ ∈ML0(S), let Tγ be the limit set in GL(S)
of a neighborhood system for γ in ML0(S). ( Tγ is the “qualitative tangent space”
of ML0(S) at γ ).
Let ML0(S) denote the closure of the image of ML0(S) in GL(S). Clearly ML0(S)
consists of laminations with compact support, but not every lamination with compact
support is in ML0(S):
Every element of ML0 is in Tγ for some γ ∈ML0.
Let us say that an element
γ ∈ML0 is essentially complete if γ is a maximal element of ML0. If γ ∈ML0, then
γ is essentially complete if and only if Tγ = γ. A lamination γ is maximal among all
compactly supported laminations if and only if each region of S −γ is an asymptotic
9.30
triangle or a neighborhood of a cusp of S with one cusp on its boundary—a punctured
monogon.
(These are the only possible regions with area π which are simply connected or whose
fundamental group is peripheral.) Clearly, if S −γ consists of such regions, then γ is
essentially complete. There is one special case when essentially complete laminations
are not of this form; we shall analyze this case ﬁrst.
Proposition 9.5.2. Let T −p denote the punctured torus. An element
γ ∈ML0(T −p)
is essentially complete if and only if (T −p) −γ is a punctured bigon.
If γ ∈ML0(T −p), then either γ has a single leaf (which is closed), or every leaf
of γ is non-compact and dense, in which case γ is essentially complete. If γ has a
single closed leaf, then Tγ consists of γ and two other laminations:
Thurston — The Geometry and Topology of 3-Manifolds
243
9. ALGEBRAIC CONVERGENCE
9.31
Proof. Let g ∈ML0(T −p) be a compactly supported measured lamination.
First, note that the complement of a simple closed geodesic on T −p is a punctured
annulus,
which admits no simple closed geodesics and consequently no geodesic laminations
in its interior. Hence if γ contains a closed leaf, then γ consists only of this leaf, and
otherwise (by 9.3.9) every leaf is dense.
Now let α be any simple closed geodesic on T −p, and consider γ cut apart by
α. No end of a leaf of γ can remain forever in a punctured annulus, or else its limit
set would be a geodesic lamination. Thus α cuts leaves of γ into arcs, and these arcs
have only three possible homotopy classes:
If the measure of the set of arcs of type (a) is ma, etc., then (since the two boundary
components match up) we have 2ma + mb = 2mc + mb.
But cases (a) and (c)
9.32
are incompatible with each other, so it must be that ma = mc = 0. Note that γ
is orientable: it admits a continuous tangent vector ﬁeld. By inspection we see a
complementary region which is a punctured bigon.
Since the area of a punctured bigon is 2π, which is the same as the area of T −p,
this is the only complementary region.
244
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
It is now clear that a compactly supported measured lamination on T −p with
every leaf dense is essentially complete—there is nowhere to add new leaves under a
small perturbation. If γ has a single closed leaf, then consider the families of measures
on train tracks:
9.33
These train tracks cannot be enlarged to train tracks carrying measures. This can
be deduced from the preceding argument, or seen as follows. At most one new branch
could be added (by area considerations), and it would have to cut the punctured bigon
into a punctured monogon and a triangle.
The train track is then orientable in the complement of the new branch, so a train
can traverse this branch at most once. This is incompatible with the existence of a
positive measure. Therefore ML0(T −p) is two-dimensional, so τ1 and τ2 carry a
neighborhood of γ.
It follows that τγ is as shown.
□
Proposition 9.5.3. PL0(T −p) is a circle.
Thurston — The Geometry and Topology of 3-Manifolds
245
9. ALGEBRAIC CONVERGENCE
Proof. The only closed one-manifold is S1. That PL0(T −p) is one-dimensional
follows from the proof of 9.5.2. Perhaps it is instructive in any case to give a covering
of PL0(T −p) by train track neighborhoods:
9.34
or, to get open overlaps,
□
Proposition 9.5.4. On any hyperbolic surface S which is not a punctured torus,
an element γ ∈ML0(S) is essentially complete if and only if S −γ is a union of
triangles and punctured monogons.
Proof. Let γ be an arbitrary lamination in ML0(S), and let τ be any train track
approximation close enough that the regions of S −τ correspond to those of S −γ.
If some of these regions are not punctured monogons or triangles, we will add extra
9.35
branches in a way compatible with a measure.
First consider the case that each region of S −γ is either simply connected or a
simple neighborhood of a cusp of S with fundamental group Z. Then τ is connected.
Because of the existence of an invariant measure, a train can get from any part of
τ to any other. (The set of points accessible by a given oriented train is a “sink,”
246
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
which can only be a connected component.) If τ is not orientable, then every oriented
train can get to any position with any orientation. (Otherwise, the oriented double
“cover” of τ would have a non-trivial sink.)
In this case, add an arbitrary branch b to τ, cutting a non-atomic region (of area
> π). Clearly there is some cyclic train path through b, so τ ∪b admits a positive
measure.
If τ is oriented, then each region of S −τ has an even number of cusps on its
boundary. The area of S must be 4π or greater (since the only complete oriented
surfaces of ﬁnite area having χ = −1 are the thrice punctured sphere, for which ML0
9.36
is empty, and the punctured torus). If there is a polygon with more than four sides, it
can be subdivided using a branch which preserves orientation, hence admits a cyclic
train path. The case of a punctured polygon with more than two sides is similar.
Otherwise, S−γ has at least two components. Add one branch b1 which reverses pos-
itively oriented trains, in one region, and another branch b2 which reverses negatively
oriented trains in another.
There is a cyclic train path through b1 and b2 in τ ∪b1 ∪b2, hence an invariant
measure.
Thurston — The Geometry and Topology of 3-Manifolds
247
9. ALGEBRAIC CONVERGENCE
Now consider the case when S −τ has more complexly connected regions. If
9.37
a boundary component of such a region R has one or more vertices, then a train
pointing away from R can return to at least one vertex pinting toward R. If R is
not an annulus, hook a new branch around a non-trivial homotopy class of arcs in R
with ends on such a pair of vertices.
If R is an annulus and each boundary component has at least one vertex, then add
one or two branches running across R which admit a cyclic train path.
If R is not topologically a thrice punctured disk or annulus, we can add an interior
closed curve to R.
Any boundary component of R which is a geodesic α has another region R′ (which
may equal R) on the other side. In this case, we can add one or more branches in
R and R′ tangent to α in opposite directions on opposite sides, and hooking in ways
9.38
similar to those previously mentioned.
From the existence of these extensions of the original train track, it follows that
an element γ ∈ML0 is essentially complete if and only if S −γ consists of triangles
and punctured monogons. Furthermore, every γ ∈ML0 can be approximated by
essentially complete elements γ′ ∈ML0. In fact, an open dense set has the property
that the ǫ-train track approximation τǫ has only triangles and punctured monogons
248
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
as complementary regions, so generically every τǫ has this property. The characteri-
zation of essential completeness then holds for ML0 as well.
□
Here is some useful geometric information about uncrumpled surfaces.
Proposition 9.5.5.
(i) The sum of the dihedral angles along all edges of
the wrinkling locus w(S) tending toward a cusp of an uncrumpled surface S
is 0. (The sum is taken in the group S1 = R mod 2π.)
(ii) The sum of the dihedral angles along all edges of w(S) tending toward any
9.39
side of a closed geodesic γ of w(S) is ±α, where α is the angle of rotation
of parallel translation around γ.
(The sign depends on the sense of the
spiralling of nearby geodesics toward γ.)
Proof. Consider the upper half-space model, with either the cusp or the end
of ˜γ toward which the geodesics in w(S) are spiralling at ∞. Above some level (in
case (a)) or inside some cone (in case (b)), S consists of vertical planes bent along
vertical lines. The proposition merely says that the total angle of bending in some
fundamental domain is the sum of the parts.
□
Corollary 9.5.6. An uncrumpled surface realizing an essentially complete lam-
ination in ML0 in a given homotopy class is unique. Such an uncrumpled surface is
totally geodesic near its cusps.
Proof. If the surface S is not a punctured torus, then it has a unique comple-
tion obtained by adding a single geodesic tending toward each cusp. By 9.5.5, an
uncrumpled surface cannot be bent along any of these added geodesics, so we obtain
9.40
9.5.6.
Thurston — The Geometry and Topology of 3-Manifolds
249
9. ALGEBRAIC CONVERGENCE
If S is the punctured torus T −p, then we consider ﬁrst the case of a lamination
γ which is an essential completion of a single closed geodesic. Complete γ by adding
two closed geodesics going from the vertices of the punctured bigon to the puncture.
If the dihedral angles along the inﬁnite geodesics are θ1, θ2 and θ3, as shown, then
by 9.5.5 we have
θ1 + θ2 = 0,
θ1 + θ3 = α,
θ2 + θ3 = α,
where α is some angle. (The signs are the same for the last two equations because
any hyperbolic transformation anti-commutes with a 180◦rotation around any per-
pendicular line.)
9.41
Thus θ1 = θ2 = 0, so an uncrumpled surface is totally geodesic in the punctured bigon.
Since simple closed curves are dense in ML0, every element g ∈ML0 realizable in
a given homotopy class has a realization by an uncrumpled surface which is totally
geodesic on a punctured bigon. If γ is essentially complete, this means its realizing
surface is unique.
□
Proposition 9.5.7. If γ is an essentially complete geodesic lamination, realized
by an uncrumpled surface U, then any uncrumpled surface U ′ realizing a lamination
γ′ near γ is near U.
250
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
Proof. You can see this from train track approximations. This also follows from
the uniqueness of the realization of γ on an uncrumpled surface, since uncrumpled
surfaces realizing laminations converging to γ must converge to a surface realizing
γ.
□
Consider now a typical path γt ∈ML0. The path γt is likely to consist mostly of
essentially complete laminations, so that a family of uncrumpled surfaces Ut realizing
γt would be usually (with respect to t) continuous. At a countable set of values of
t, γt is likely to be essentially incomplete, perhaps having a single complementary
quadrilateral. Then the left and right hand limits Ut−and Ut+ would probably exist,
9.42
and give uncrumpled surfaces realizing the two essential completions of γt. In fact,
we will show that any path γt can be perturbed slightly to give a “generic” path in
which the only essentially incomplete laminations are ones with precisely two distinct
completions. In order to speak of generic paths, we need more than the topological
structure of ML0.
Proposition 9.5.8. ML and ML0 have canonical PL (piecewise linear) struc-
tures.
Proof. We must check that changes of the natural coordinates coming from
maximal train tracks (pp. 8.59-8.60) are piecewise linear. We will give the proof for
ML0; the proof for ML is obtained by appropriate modiﬁcations.
Let γ be any measured geodesic lamination in ML0(S). Let τ1 and τ2 be maximal
compactly supported train tracks carrying γ, deﬁning coordinate systems φ1 and φ2
from neighborhoods of γ to convex subsets of Rn (consisting of measures on τ1 and
τ2 ). A close enough train track approximation σ of γ is carried by τ1 and τ2.
9.43
The set of measures on σ go linearly to measures on τ1 and τ2. If σ is a maximal
compact train track supporting a measure, we are done—the change of coordinates
φ2 ◦φ−1
2
is linear near γ.
(In particular, note that if γ is essentially complete,
Thurston — The Geometry and Topology of 3-Manifolds
251
9. ALGEBRAIC CONVERGENCE
change of coordinates is always linear at γ ). Otherwise, we can ﬁnd a ﬁnite set of
enlargements of σ, σ1, . . . , σk, so that every element of a neighborhood of γ is closely
approximated by one of the σi. Since every element of a neighborhood of γ is carried
by τ1 and τ2, it follows that (if the approximations are good enough) each of the σi is
carried by τ1 and τ2. Each σi deﬁnes a convex polyhedron which is mapped linearly
by φ1 and φ2, so φ2 ◦φ−1
1
must be PL in a neighborhood of γ.
□
Remark 9.5.9. It is immediate that change of coordinates involves only rational
coeﬃcients. In fact, with more care ML and ML0 can be given a piecewise integral
linear structure. To do this, we can make use of the set D of integer-valued measures
supported on ﬁnite collections of simple closed curves (in the case of ML0 ); D is
analogous to the integral lattice in Rn. GLn Z consists of linear transformations of Rn
which preserve the integral lattice. The set Vτ of measures supported on a given train
track τ is the subset of some linear subspace V ⊂Rn which satisﬁes a ﬁnite number
of linear inequalities µ(bi) > 0. Thus Vτ is the convex hull of a ﬁnite number of lines,
each passing through an integral point. The integral points in U are closed under
integral linear combinations (when such a combination is in U), so they determine an
9.44
integral linear structure which is preserved whenever U is mapped linearly to another
coordinate system.
Note in particular that the natural transformations of ML0 are volume-preserving.
The structure on PL and PL0 is a piecewise integral projective structure. We will
use the abbreviations PIL and PIP for piecewise integral linear and piecewise integral
projective.
Definition 9.5.10. The rational depth of an element γ ∈ML0 is the dimension
of the space of rational linear functions vanishing on γ, with respect to any natural
local coordinate system. From 9.5.8 and 9.5.9, it is clear that the rational depth is
independent of coordinates.
Proposition 9.5.11. If γ has rational depth 0, then γ is essentially complete.
Proof. For any γ ∈ML0 which is not essentially complete we must construct a
rational linear function vanishing on γ. Let τ be some train track approximation of
γ which can be enlarged and still admit a positive measure. It is clear that the set
of measures on τ spans a proper rational subspace in any natural coordinate system
coming from a train track which carries τ.
(Note that measures on τ consist of
positive linear combinations of integral measures, and that every lamination carried
by τ is approximable by one not carried by τ.)
□
9.45
Proposition 9.5.12. If γ ∈ML0 has rational depth 1, then either γ is essentially
complete or γ has precisely two essential completions. In this case either
252
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
A. γ has no closed leaves, and all complementary regions have area π or 2π.
There is only one region with area 2π unless γ is oriented and area(S) = 4π
in which case there are two. Such a region is either a quadrilateral or a
punctured bigon.
or
B. γ has precisely one closed leaf γ0. Each region touching γ0 has area 2π.
Either
1. S is a punctured torus
or
2. γ0 touches two regions, each a one-pointed crown or a devils cap.
Proof. Suppose γ has rational depth 1 and is not essentially complete. Let τ be a
close train track approximation of γ. There is some ﬁnite set τ1, . . . , τk of essentially
complete enlargements of τ which closely approximate every γ′ in a neighborhood
of γ. Let σ carry all the τi’s and let Vσ be its coordinate system. The set of γ
corresponding to measures carried by a given proper subtrack of a τi is a proper
rational subspace of Vσ. Since γ is in a unique proper rational subspace, Vτ, the set
of measures Vτi carried on any τi must consist of one side of Vτ. (If Vτi intersected
Thurston — The Geometry and Topology of 3-Manifolds
253
9. ALGEBRAIC CONVERGENCE
both sides, by convexity γ would come from a measure positive on all branches of
τi). Since this works for any degree of approximation of nearby laminations, γ has
precisely two essential completions. A review of the proof of 9.5.4 gives the list of
possibilities for γ ∈ML0 with precisely two essential completions. The ambiguity in
the essential completions comes from the manner of dividing a quadrilateral or other
region, and the direction of spiralling around a geodesic.
□
9.47
Remark. There are good examples of γ ∈ML0 which have large rational depth
but are essentially complete. The construction will occur naturally in another context.
We return to the construction of continuous families of surfaces in a hyperbolic
three-manifold. To each essentially incomplete γ ∈ML0 of rational depth 1, we
associate a one-parameter family of surfaces Us, with U0 and U1 being the two un-
crumpled surfaces realizing γ. Us is constant where U0 and U1 agree, including the
union of all triangles and punctured monogons in the complement of γ. The two
images of any quadrilateral in S −γ form an ideal tetrahedron. Draw the common
perpendicular p to the two edges not in U0 ∩U1, triangulate the quadrilateral with 4
triangles by adding a vertex in the middle, and let this vertex run linearly along p,
from U0 to U1. This extends to a homotopy of S straight on the triangles.
254
Thurston — The Geometry and Topology of 3-Manifolds
9.5. INTERPOLATING NEGATIVELY CURVED SURFACES
The two images of any punctured bigon in S −γ form a solid torus, with the gen-
erating curve parabolic. The union of the two essential completions in this punctured
bigon gives a triangulation except in a neighborhood of the puncture, with two new
9.48
vertices at intersection points of added leaves.
Draw the common perpendiculars to edges of the realizations corresponding to
these intersection points, and homotope U0 to U1 by moving the added vertices lin-
early along the common perpendiculars.
When γ has a closed leaf γ0, the two essential completions of γ have added leaves
spiralling around γ0 in opposite directions.
U0 can be homotoped to U1 through
surfaces with added vertices on γ0.
Thurston — The Geometry and Topology of 3-Manifolds
255
9. ALGEBRAIC CONVERGENCE
9.49
Note that all the surfaces Us constructed above have the property that any point
on Us is in the convex hull of a small circle about it on Us. In particular, it has
curvature ≤−1; curvature −1 everywhere except singular vertices, where negative
curvature is concentrated.
Theorem 9.5.13. Given any complete hyperbolic three-manifold N with geomet-
rically tame end E cut oﬀby a hyperbolic surface S[ǫ,∞), there is a proper homotopy
F : S[ǫ,∞) × [0, ∞) →N of S to ∞in E.
Proof. Let Vτ be the natural coordinate system for a neighborhood of ǫ(E) in
ML0(S), and choose a sequence γi ∈Vτ limiting on ǫ(E). Perturb the γi slightly so
that the path γt [0 ≤t ≤∞] which is linear on each segment t ∈[i, i + 1] consists of
elements of rational depth 0 or 1. Let Ut be the unique uncrumpled surface realizing
γt when γt is essentially complete. When t is not essentially complete, the left and
right hand limits Ut+ and Ut−exist. It should now be clear that F exists, since one can
cover the closed set {Ut±} by a locally ﬁnite cover consisting of surfaces homotopic
by small homotopies, and ﬁll in larger gaps between Ut+ and Ut−by the homotopies
constructed above. Since all interpolated surfaces have curvature ≤−1, and they
all realize a γt, they must move out to ∞. An explicit homotopy can actually be
deﬁned, using a new parameter r which is obtained by “blowing up” all parameter
values of t with rational depth 1 into small intervals. Explicitly, these parameter
values can be enumerated in some order {tj}, and an interval of length 2−j inserted
9.50
in the r-parameter in place of tj. Thus, a parameter value t corresponds to the point
or interval
r(t) =

t +
X
{j|tj<t}
2−j, t +
X
{j|tj≤t}
2−j

.
Now insert homotopies as constructed above in each blown up interval. It is not
so obvious that the family of surfaces is still continuous when an inﬁnite family
of homotopies is inserted. Usually, however, these homotopies move a very small
distance—for instance, γt may have a quadrilateral in S −γt, but for all but a locally
small number of t’s, this quadrilateral looks like two asymptotic triangles to the naked
eye, and the homotopy is imperceptible.
256
Thurston — The Geometry and Topology of 3-Manifolds
