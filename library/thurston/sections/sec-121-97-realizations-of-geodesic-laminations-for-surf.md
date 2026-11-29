---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-121-97-realizations-of-geodesic-laminations-for-surf
section_title: "Realizations of geodesic laminations for surface groups with extra cusps, with a digression on stereographic coordinates"
section_number: 9.7
pages: 277-293
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
A cusp-preserving homeomorphism from N to some Ni, hence to N0, can be
constructed by using an approximate isometry of N ′ with a submanifold of Ni −Pi,
for high enough i. The image of N ′ is homotopy equivalent to Ni, so the fundamental
group of each boundary component of N ′ must map surjectively, as well as injectively,
to the fundamental group of the neighboring component of (Ni, Pi)−N ′. This implies
that the map of N ′ into Ni extends to a homeomorphism from N to Ni.
There is a special case remaining.
If any pair of the surfaces S′
i constructed
in N −P is homotopic, perform all such homotopies. Unless N −P is homotopy
equivalent to a product, the argument continues as before—there is no reason the
cover of S′
i must be a connected component of ∂N0 −P0.
When N −P is homotopy equivalent to the oriented surface S′
1 in it, then by
a standard argument N0 −P0 must be homeomorphic to S′
1 × I. This is the case
essentially dealt with in 9.2. The diﬃculty is to control both ends of N −P—but
the argument of 9.2 shows that the ending or bending laminations of the two ends
of Ni −Pi cannot converge to the same lamination, otherwise the limit of some
intermediate surface would realize χi. This concludes the proof of 9.6.1a.
□
9.7. Realizations of geodesic laminations for surface groups with extra
cusps, with a digression on stereographic coordinates
In order to analyze geometric convergence, and algebraic convergence in more
general cases, we need to clarify our understanding of realizations of geodesic lami-
nations for a discrete faithful representation ρ of a surface group π1(S) when certain
non-peripheral elements of π1(S) are parabolic.
Let N = Nρπ1S be the quotient
three-manifold. Equip S with a complete hyperbolic structure with ﬁnite area. As in
§8.11, we may embed S in N, cutting it in two pieces the “top” N+ and the “bottom”
N−. Let γ+ and γ−be the (possibly empty) cusp loci for N+ and N−, and denote by
S1+, . . . , Sj+ and S1−, . . . , Sk−the components of S −γ+ and S −γ−(endowed with
complete hyperbolic structures with ﬁnite area). Let E1+, . . . , Ej+ and E1−, . . . , Ek−
denote the ends of N −P, where P is the union of horoball neighborhoods of all
cusps.
A compactly supported lamination on Si+ or Si−deﬁnes a lamination on S. In
particular, ǫ(Ei±) may be thought of as a lamination on S for each geometrically
inﬁnite tame end of Ei±.
Proposition 9.7.1. A lamination γ ∈GL0(S) is realizable in N if and only if γ
contains no component of γ+, no component of γ−, and no ǫ(Ei+) or ǫ(Ei−).
Proof. If γ contains any unrealizable lamination, it is unrealizable, so the ne-
cessity of the condition is immediate.
Thurston — The Geometry and Topology of 3-Manifolds
261
9. ALGEBRAIC CONVERGENCE
Let γ ∈ML0(S) be any unrealizable compactly supported measured lamination.
If γ is not connected, at least one of its components is unrealizable, so we need only
consider the case that γ is connected. If γ has zero intersection number with any
components of γ+ or γ−, we may cut S along this component, obtaining a simpler
surface S′. Unless γ is the component of γ+ or γ−in question, S′ supports γ, so we
pass to the covering space of N corresponding to π1S′. The new boundary components
of S′ are parabolic, so we have made an inductive reduction of this case.
We may now suppose that γ has positive intersection number with each com-
ponent of γ+ and γ−.
Let {βi} be a sequence of measures, supported on simple
closed curves non-parabolic in N which converges to γ. Let {Ui} be a sequence of
uncrumpled surfaces realizing the βi. If Ui penetrates far into a component of P
9.60
corresponding to an element α in γ+ or γ−, then it has a large ball mapped into P;
by area considerations, this ball on Ui must have a short closed loop, which can only
be in the homotopy class of α. Then the ratio
lS(βi)/i(βi, α) ≥lUi(βi)/i(βi, α)
is large. Therefore (since i(γ, α) is positive and lS(γ) is ﬁnite) the Ui, away from their
cusps, remain in a bounded neighborhood of N −P in N. If γ+ (say) is non-empty,
one can now ﬁnd a compact subset K of N so that any Ui intersecting N+ must
intersect K.
By the proof of 8.8.5, if inﬁnitely many Ui intersected K, there would be a convergent
subsequence, contradicting the non-realizability of γ. The only remaining possibility
is that we have reached, by induction, the case that either N+ or N−has no extra
cusps, and γ is an ending lamination.
9.61
A general lamination γ ∈GL(S) is obtained from a possibly empty lamination
which admits a compactly supported measure by the addition of ﬁnitely many non-
compact leaves. (Let δ ⊂γ be the maximal lamination supporting a positive trans-
verse measure. If l is any leaf in γ −δ, each end must come close to δ or go to ∞
262
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
in S, otherwise one could enlarge δ. By area considerations, such leaves are ﬁnite in
number.) From §8.10, γ is realizable if and only if δ is.
□
The picture of unrealizable laminations in PL0(S) is the following. Let ∆+ consist
of all projective classes of transverse measures (allowing degenerate non-trivial cases)
on χ+ = γ+ ∪Uiǫ(Ei+). ∆+ is convex in a coordinate system Vτ coming from any
train track τ carrying χ+.
To see a larger, complete picture, we must ﬁnd a larger natural coordinate system.
This requires a little stretching of our train tracks and imaginations. In fact, it is
possible to ﬁnd coordinate systems which are quite large.
For any γ ∈PL0, let
∆γ ⊂PL0 denote the set of projective classes of measures on γ.
Proposition 9.7.2. Let γ be essentially complete. There is a sequence of train
tracks τi, where τi is carried by τi+1, such that the union of natural coordinate systems
Sγ = UiVτi contains all of PL0 −∆γ.
The proof will be given presently.
Since τi is carried by τi+1, the inclusion Vτi ⊂Vτ+1 is a projective map (in ML0,
9.62
the inclusion is linear). Thus Sγ comes naturally equipped with a projective structure.
We have not made this analysis, but the typical case is that γ = ∆γ. We think of Sγ
as a stereographic coordinate system, based on projection from γ. (You may imagine
PL0 as a convex polyhedron in Rn, so that changes of stereographic coordinates
are piecewise projective, although this ﬁnite-dimensional picture cannot be strictly
correct, since there is no ﬁxed subdivision suﬃcient to make all coordinate changes.)
Corollary 9.7.3. PL0(S) is homeomorphic to a sphere.
Thurston — The Geometry and Topology of 3-Manifolds
263
9. ALGEBRAIC CONVERGENCE
Proof that 9.7.2 implies 9.7.3. Let γ ∈PL0(S) be any essentially complete
lamination. Let τ be any train track carrying γ. Then PL0(S) is the union of two
coordinate systems Vτ ∪Sτ, which are mapped to convex sets in Euclidean space.
9.63
If ∆γ̸ = γ, nonetheless the complement of ∆γ in Vτ is homeomorphic to Vτ −γ, so
PL0(S) is homeomorphic to the one-point compactiﬁcation of Sγ.
□
Corollary 9.7.4. When PL0(S) has dimension greater than 1, it does not have
a projective structure. (In other words, the pieces in changes of coordinates have not
been eliminated.)
Proof that 9.7.3 implies 9.7.4. The only projective structure on Sn, when
n > 1, is the standard one, since Sn is simply connected. The binary relation of
antipodality is natural in this structure. What would be the antipodal lamination
for a simple closed curve α? It is easy to construct a diﬀeomorphism ﬁxing α but
moving any other given lamination. (If i(γ, α)̸ = 0, the Dehn twist around α will
do.)
□
Remark. When PL0(S) is one-dimensional (that is, when S is the punctured
torus or the quadruply punctured sphere), the PIP structure does come from a pro-
jective structure, equivalent to RP 1.
The natural transformations of PL0(S) are
necessarily integral—in PSL2(Z).
Proof of 9.7.2. Don’t blink. Let γ be essentially complete. For each region Ri
of S −γ, consider a smaller region ri of the same shape but with ﬁnite points, rotated
so its points alternate with cusps of Ri and pierce very slightly through the sides of
Ri, ending on a leaf of γ.
9.64
264
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
By 9.5.4, 9.5.2 and 9.3.9, both ends of each leaf of γ are dense in γ, so the regions
ri separate leaves of γ into arcs. Each region of S −γ −Uiri must be a rectangle
with two edges on ∂ri and two on γ, since ri covers the “interesting” part of Ri. (Or,
prove this by area, χ). Collapse all rectangles, identifying the ri edges with each
other, and obtain a surface S′ homotopy-equivalent to S, made of Uiri, where ∂ri
projects to a train track τ. (Equivalently, one may think of S −Uiri as made of very
wide corridors, with the horizontal direction given approximately by γ).
9.65
If we take shrinking sequences of regions ri,j in this manner, we obtain a sequence
of train tracks τj which obviously have the property that τj carries τk when j > k.
Let γ′ ∈PL0(S) −∆γ be any lamination not topologically equivalent to γ. From the
Thurston — The Geometry and Topology of 3-Manifolds
265
9. ALGEBRAIC CONVERGENCE
density in γ of ends of leaves of γ, it follows that whenever leaves of γ and γ′ cross,
they cross at an angle. There is a lower bound to this angle. It also follows that
γ ∪γ′ cuts S into pieces which are compact except for cusps of S.
When Ri is an asymptotic triangle, for instance, it contains exactly one region of
S −γ −γ′ which is a hexagon, and all other regions of S −γ −γ′ are rectangles. For
suﬃciently high j, the rij can be isotoped, without changing the leaves of γ which
they touch, into the complement of γ′. It follows that γ′ projects nicely to τj.
□
Stereographic coordinates give a method of computing and understanding inter-
section number. The transverse measure for γ projects to a “tangential” measure νγ
on each of the train tracks τi: i.e., νγ(b) is the γ-transverse length of the sides of the
rectangle projecting to b.
266
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
It is clear that for any α ∈ML0 which is determined by a measure µα on τi
9.7.5.
i(α, γ) =
X
b
µα(b) · νγ(b).
Thus, in the coordinate system Vτi in ML0, intersection with γ is a linear function.
To make this observation more useful, we can reverse the process of ﬁnding a fam-
ily of “transverse” train tracks τi depending on a lamination γ. Suppose we are given
9.67
an essentially complete train track τ, and a non-negative function (or “tangential”
measure) ν on the branches of b, subject only to the triangle inequalities
a + b −c ≥0
a + c −b ≥0
b + c −a ≥0
whenever a, b and c are the total ν-lengths of the sides of any triangle in S −τ. We
shall construct a “train track” τ ∗dual to τ, where we permit regions of S −τ ∗to be
bigons as well as ordinary types of admissible regions—let us call τ ∗a bigon track.
Thurston — The Geometry and Topology of 3-Manifolds
267
9. ALGEBRAIC CONVERGENCE
τ ∗is constructed by shrinking each region Ri of S −τ and rotating to obtain a region
R∗
i ⊂Ri whose points alternate with points of Ri. These points are joined using one
more branch b∗crossing each branch b of τ; branches b∗
1 and b∗
2 are conﬂuent at a
vertex of R∗whenever b1 and b2 lie on the same side of R. Note that there is a bigon
in S −τ ∗for each switch in τ.
The tangential measure ν for τ determines a transverse measure deﬁned on the
branches of τ ∗of the form b∗. This extends uniquely to a transverse for τ ∗when S
is not a punctured torus.
9.68
When S is the punctured torus, then τ must look like this, up to the homeomorphism
(drawn on the abelian cover of T −p):
Note that each side of the punctured bigon is incident to each branch of τ. Therefore,
the tangential measure ν has an extension to a transverse measure ν∗for τ ∗, which
is unique if we impose the condition that the two sides of R∗have equal transverse
measure.
268
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
9.69
A transverse measure on a bigon track determines a measured geodesic lamination,
by the reasoning of 8.9.4. When τ is an essentially complete train track, an open
subset of ML0 is determined by a function µ on the branches of τ subject to a
condition for each switch that
X
b∈I
µ(b) =
X
b∈O
µ(b),
where I and O are the sets of “incoming” and “outgoing” branches. Dually, “tangen-
tial” measure ν on the branches of τ determines an element of ML0 (via ν∗), but two
functions ν and ν′ determine the same element if ν is obtained from ν′ by a process
of adding a constant to the incoming branches of a switch, and subtracting the same
constant from the outgoing branches—or, in other words, if ν −ν′ annihilates all
transverse measures for τ (using the obvious inner product ν · µ = P ν(b)µ(b)). In
fact, this operation on ν merely has the eﬀect of switching “trains” from one side of
a bigon to the other.
(Some care must be taken to obtain ν′ from ν by a sequence of elementary “switching”
operations without going through negative numbers. We leave this as an exercise to
9.70
the reader.)
Given an essentially complete train track τ, we now have two canonical coordinate
systems Vτ and V ∗
τ in ML0 or PL0. If γ ∈Vτ and γ∗∈V ∗
τ are deﬁned by measures
µγ and νγ∗on τ, then i(γ, γ∗) is given by the inner product
i(γ, γ∗) =
X
b∈τ
µγ(b)νγ∗(b).
Thurston — The Geometry and Topology of 3-Manifolds
269
9. ALGEBRAIC CONVERGENCE
To see this, consider the universal cover of S. By an Euler characteristic or area
argument, no path on ˜τ can intersect a path on ˜τ ∗more than once. This implies the
formula when γ and γ′ are simple geodesics, hence, by continuity, for all measured
geodesic laminations.
Proposition 9.7.4. Formula 9.7.3 holds for all γ ∈Vτ and γ∗∈V ∗
τ . Intersection
number is a bilinear function on Vτ × V ∗
τ (in ML0).
□
This can be interpreted as a more intrinsic justiﬁcation for the linear structure
on the coordinate systems Vτ—the linear structure can be reconstructed from the
embedding of Vτ in the dual space of the vector space with basis γ∗∈V ∗
τ .
Corollary 9.7.5. If γ, γ′ ∈ML0 are not topologically conjugate and if at least
one of them is essentially complete, then there are neighborhoods U and U ′ of γ and
γ′ with linear structures in which intersection number is bilinear.
9.71
Proof. Apply 9.7.4 to one of the train tracks τi constructed in 9.7.2.
□
Remark. More generally, the only requirement for obtaining this local bilinearity
near γ and γ′ is that the complementary regions of γ ∪γ′ are “atomic” and that
S −γ have no closed non-peripheral curves. To ﬁnd an appropriate τ, simply burrow
out regions of ri, “transverse” to γ with points going between strands of γ′, so the
regions ri cut all leaves of γ into arcs. Then collapse to a train track carrying γ′ and
“transverse” to γ, as in 9.7.2.
What is the image of Rn of stereographic coordinates Sγ for ML0(S)? To under-
stand this, consider a system of train tracks
τ1 →τ2 →· · · →τk →· · ·
deﬁning Sγ. A “transverse” measure for τi pushes forward to a “transverse” measure
for τj, for j > i. If we drop the restriction that the measure on τi is non-negative,
9.72
still it often pushes forward to a positive measure on τj. The image of Sγ is the set of
270
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
such arbitrary “transverse” measures on τ1 which eventually become positive when
pushed far enough forward.
For γ′ ∈∆γ, let νγ′ be a “tangential” measure on τ1 deﬁning γ′.
Proposition 9.7.6. The image of Sγ is the set of all “transverse,” not necessarily
positive, measures µ on τ1 such that for all γ′ ∈∆γ, νγ′ · µ > 0.
(Note that the functions νγ′ · µ and νγ′′ · µ are distinct for γ′̸ = γ′′.)
In particular, note that if ∆γ = γ, the image of stereographic coordinates for ML0
is a half-space, or for PL0 the image is Rn. If ∆γ is a k-simplex, then the image of Sγ
for PL0 is of the form int (∆k) × Rn−k. (This image is deﬁned only up to projective
equivalence, until a normalization is made.)
Proof. The condition that νγ′ · µ > 0 is clearly necessary: intersection number
i(γ′, γ′′) for γ′ ∈∆γ, γ′′ ∈Sγ is bilinear and given by the formula
9.73
i(γ′, γ′′) = νγ′ · µγ′′.
Consider any transverse measure µ on τ1 such that µ is always non-positive when
pushed forward to τi. Let bi be a branch of τi such that the push-forward of µ is non-
positive on bi. This branch bi, for high i, comes from a very long and thin rectangle
ρi. There is a standard construction for a transverse measure coming from a limit
of the average transverse counting measures of one of the sides of ρi. To make this
more concrete, one can map ρi in a natural way to τ ∗
j for j ≤i.
(In general, whenever an essentially complete train track τ carries a train track
σ, then σ∗carries τ ∗
σ →τ
σ∗←τ ∗.
To see this, embed σ in a narrow corridor around τ, so that branches of τ ∗do not pass
through switches of σ. Now σ∗is obtained by squeezing all intersections of branches
of τ ∗with a single branch of σ to a single point, and then eliminating any bigons
contained in a single region of S −σ.)
Thurston — The Geometry and Topology of 3-Manifolds
271
9. ALGEBRAIC CONVERGENCE
9.74
On τ ∗
1 , ρi is a ﬁnite but very long path. The average number of times ρi tranverses
a branch of τ ∗
1 gives a function νi which almost satisﬁes the switch condition, but not
quite. Passing to a limit point of {νi} one obtains a “transverse” measure ν for τ ∗
1 ,
whose lamination topologically equals γ, since it comes from a transverse measure on
τ ∗
i , for all i. Clearly ν · µ ≤0, since νi comes frm a function supported on a single
branch b∗
i of τ ∗
i , and µ(bi) < 0.
□
For γ ∈ML0 let Zγ ⊂ML0 consist of γ′ such that i(γ, γ′) = 0. Let Cγ consist
of laminations γ′ not intersecting γ, i.e., such that support of γ′ is disjoint from the
support of γ. An arbitrary element of Zγ is an element of Cγ, together with some
measure on γ. The same symbols will be used to denote the images of these sets in
PL0(S).
Proposition 9.7.6. The intersection of Zγ with any of the canonical coordinate
systems X containing γ is convex. (In ML0 or PL0.)
Proof. It suﬃces to give the proof in ML0. First consider the case that γ is
a simple closed curve and X = Vτ, for some train track τ carrying γ. Pass to the
cylindrical covering space C of S with fundamental group generated by γ. The path
of γ on C is embedded in the train track ˜τ covering τ. From a “transverse” measure
m on ˜τ, construct corridors on C with a metric giving them the proper widths.
9.75
272
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
For any subinterval I of γ, let nxr(I) and nxl(I) be (respectively) the net right
hand exiting and the net left hand exiting in the corresponding to I; in computing
this, we weight entrances negatively. (We have chosen some orientation for γ). Let
i(I) be the initial width of I, and f(I) be the ﬁnal width.
If the measure m comes from an element γ′, then γ′ ∈Zγ if and only if there is no
“traﬃc” entering the corridor of γ on one side and exiting on the other. This implies
the inequalities
i(I) ≥nxl(I)
and
i(I) ≥nxr(I)
for all subintervals I.
9.76
It also implies the equation
nxl(γ) = 0,
Thurston — The Geometry and Topology of 3-Manifolds
273
9. ALGEBRAIC CONVERGENCE
so that any traﬃc travelling once around the corridor returns to its inital position.
(Otherwise, this traﬃc would spiral around to the left or right, and be inexorably
forced oﬀon the side opposite to its entrance.)
Conversely, if these inequalities hold, then there is some trajectory going clear
around the corridor and closing up.
To see this, begin with any cross-section of
the corridor. Let x be the supremum of points whose trajectories exit on the right.
Follow the trajectory of x as far as possible around the corridor, always staying in
the corridor whenever there is a choice.
The trajectory can never exit on the left—otherwise some trajectory slightly lower
would be forced to enter on the right and exit on the left, or vice versa. Similarly, it
can’t exit on the right. Therefore it continues around until it closes up.
9.77
Thus when γ is a simple closed curve, Zγ ∩Vτ is deﬁned by linear inequalities, so
it is convex.
Consider now the case X = Vτ and γ is connected but not a simple geodesic.
Then γ is associated with some subsurface Mγ ⊂S with geodesic boundary deﬁned
to be the minimal convex surface containing γ. The set Cγ is the set of laminations
not intersecting int (Mγ). It is convex in Vτ, since
Cγ =
\
{Zα|α is a simple closed curve ⊂int (Mγ)}.
274
Thurston — The Geometry and Topology of 3-Manifolds
9.7. REALIZATIONS OF GEODESIC LAMINATIONS FOR SURFACE GROUPS
A general element γ′ of Zγ is a measure on γ ∪γ′′, so Zγ consists of convex combina-
tions of ∆γ and Cγ: hence, it is convex.
If γ is not connected, then Zγ is convex since it is the intersection of {Zγi}, where
the γi are the components of γ.
The case X is a stereographic coordinate system follows immediately.
When
X = V ∗
τ , consider any essentially complete γ ∈Vτ. From 9.7.5 it follows that V ∗
τ is
linearly embedded in Sγ. (Or more directly, construct a train track (without bigons)
carrying τ ∗; or, apply the preceding proof to bigon track τ ∗.)
□
Remark. Note that when γ is a union of simple closed curves, Cγ in PL0(S) is
homeomorphic to PL0(S −γ), regarded as a complete surface with ﬁnite area—i.e.,
9.78
Cγ is a sphere. When γ has no component which is a simple closed curve, Cγ is
convex. Topologically, it is the join of PL0(S −S Sγ) with the simplex of measures
on the boundary components of the Sγi, where the Sγi are subsurfaces associated
with the components γi of γ.
Now we are in a position to form an image of the set of unrealizable laminations
for ρπ1S. Let U+ ⊂PL0 be the union of laminations containing a component of χ+
and deﬁne U−similarly, so that γ is unrealizable if and only if γ ∈U+ ∪U−. U+ is a
union of ﬁnitely many convex pieces, and it is contained in a subcomplex of PL0 of
codimension at least one. It may be disjoint from U−, or it may intersect U−in an
interesting way.
Example. Let S be the twice punctured torus. From a random essentially com-
plete train track,
we compute that ML0 has dimension 4, so PL0 is homeomorphic to S3. For any
simple closed curve α on S, Cα is PL0(S −α),
9.79
where S −α is either a punctured torus union a (trivial) thrice punctured sphere, or
a 4-times punctured sphere. In either case, Cα is a circle, so Zα is a disk.
Thurston — The Geometry and Topology of 3-Manifolds
275
9. ALGEBRAIC CONVERGENCE
Here are some sketches of what U+ and U−can look like.
Here is another example, where S is a surface of genus 2, and U+(S) ∪U−(S) has
the homotopy type of a circle (although its closure is contractible):
9.80
In fact, U+ ∪U−is made up of convex sets Zγ −Cγ, with relations of inclusion as
diagrammed:
276
Thurston — The Geometry and Topology of 3-Manifolds
