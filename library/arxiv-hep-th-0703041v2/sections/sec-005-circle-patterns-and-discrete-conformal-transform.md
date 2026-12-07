---
doc_id: arxiv-hep-th-0703041v2
doc_title: "Faddeev-Volkov solution of the Yang-Baxter Equation and Discrete Conformal Symmetry"
section_id: sec-005-circle-patterns-and-discrete-conformal-transform
section_title: "Circle patterns and discrete conformal transformations"
section_number: null
pages: 14-19
source_pdf: arxiv-hep-th-0703041v2.pdf
source_sha256: 6afbc1890e524f7c
toc_source: outline
---
The Faddeev-Volkov model on a Z-invariant lattice has a rema rkable connection with the circle
patterns related to the discrete Riemann mapping theorem [1 2–15]. The classical Riemann
mapping theorem states that for any simply connected open do main in the complex plane
(which is not the whole plane) there exists a biholomorphic m apping from that domain to the
open unit disk. The fact that the mapping is biholomorphic im plies that it is a conformal
transformation. Likewise, the discrete Riemann mapping th eorem involves discrete analogs of
conformal transformations. Below we give a short introduct ion into this subject 3.
In the continuous case the conformal transformations posse ss two key properties: (i) they
preserve the angles and (ii) uniformly rescale all inﬁnites imal lengths in a vicinity of every
point, where the scale depends on the point. Now one needs to r eformulate these properties
for a discrete case, when the continuous plane is replaced, f or example, by a polygonal lattice.
For the ﬁrst property one could, naively, suggest that the an gles between the edges meeting at
the same site remain unchanged. We will call this the rule (i) . The second property is more
complicated, since there is no a lattice analog of the inﬁnit esimal length. Nevertheless, as a ﬁrst
attempt it is reasonable to try the simplest possibility and suggest that the lengths of the edges
attached to the same site are scaled equally (though the scal e can vary from site to site). We
will call this the rule (ii).
Now consider transformations of the ordinary square lattic e, implementing both rules at
every site. The rule (i) requires that the 90 ◦ angles between the four edges at any site remain
unchanged. The rule (ii) requires that these edges also rema in equal in length for every site
(though, in principle, the lengths could change from site to site). A very little inspection shows
these requirements only allow a uniform dilatation of the wh ole lattice (of course, the same
would be true for any polygonal lattice, not just the square o ne). Obviously, the rules are
too restrictive and do not allow any interesting transforma tions of the lattice; they need to be
relaxed.
A fruitful idea is to work with a bipartite lattice and apply o nly one rule on each sublat-
tice. Consider, for instance, the square lattice shown in Fi g. 12. Its sites are divided into two
sublattices shown with “white” and “black” dots. Denote the m as G and G∗ respectively (to
unload the picture the edges of G, connecting the white sites, are not shown). There are circl es
centered at every white site and passing through four neighb oring black sites. Thus every face
of black lattice, G∗, is inscribed in a circle. Two circles intersect at two disti nct points (not
just touching) only if the corresponding faces are adjacent . In the case of Fig. 12 they always
intersect at the right angle, which is the angle between the e dges normal to the circles.
Let us now distort our lattice implementing the rule (i) for a ll black and rule (ii) for all white
sites. A particular example of such transformation is shown in Fig. 13. As seen from the picture,
3We are indebted to A. Bobenko and B. Springborn for many illum inating explanations, some of which are
used below.
14
Figure 12: The regular square lattice and an associated circle pattern.
the circle centered at white sites still pass through all nei ghboring black sites (rule (ii)), they still
intersect at the 90 ◦ angles (rule (i)), but the radii of these circles have change d! It is important
to keep in mind that, by construction, this transformation p reserves the combinatorics of the
original lattice. In particular, there is a one-to-one corr espondence between the circles on the
two pictures, which preserves their adjacency and intersec tion angles.
Before formulating equations determining the radii of the c ircles let us make a few remarks.
Denote by z = {z1,z 2,...,z N } positions of the circle centers in the complex plane on the or iginal
square lattice, where N is the total number of circles. In the case of Fig. 12 this numb er is 49.
The circles there cover a square-like region, bounded by a da shed line. Let {z′
1,z ′
2,...,z ′
N } be
the centers of the corresponding circles in Fig. 13. The transformed circle pattern covers a d isk-
like region, bounded by a large circle, also shown by the dash ed line 4. Now deﬁne a function
f such that z′
k = f (zk), for all zk ∈ z. This is a discrete approximation to the continuous
Christophel-Schwartz map. When N tends to inﬁnity, f (z) uniformly converges to the latter
with an accuracy O(N −1) [14, 15, 44].
The patterns considered above enjoy the combinatorics the s quare lattice. All circles there
intersect at the 90 ◦ angles. In a general case, one can consider circle patterns w ith the combina-
torics of an arbitrary planar graph G, where the edges are assigned with arbitrary intersection
angles {θe}, e ∈E(G), 0 <θ e<π . The centers of the circles correspond to the sites of G (white
sites), such that every face of the dual graph G∗ is inscribed in a circle. Two circles connected
by an edge e ∈E(G) intersect at the angle θe assigned to this edge (Fig. 16). Their intersection
4The pattern of Fig. 13 is uniquely ﬁxed (up to a uniform rotati on) by the four-fold axial symmetry and a
requirement that all exterior circles there touch one addit ional circle.
15
Figure 13: A circle pattern with the combinatorics of the square lattice.
points are sites of G∗ (black sites). Examples of two diﬀerent circle patterns asso ciated with
same graph G as in Fig. 4 and having the same intersection angles are shown in Figs. 15 and 14.
Thus, to deﬁne the intersection properties of a circle patte rn (its combinatorics and intersection
angles) one needs to specify a set {G, {θe}}.
The intersection properties are called integrable [45] if and only if the corresponding cir-
cle pattern admits an isoradial realization (where all its c ircles are the same). Here we will
only consider this case. The integrable circle patterns wer e extensively studied in connection
with various approximation problems for the Riemann mappin gs which are typically based on
a regular lattice combinatorics [15]. They also connected w ith integrable discrete non-linear
equations [45].
The space of all “integrable sets” {G, {θe}} was completely described in [45]. Essentially the
same arguments were already presented in Section 3 througho ut the discussion of the Z-invariant
systems. Remind that our starting point there was a rapidity graph L (Fig. 3) with a set of
rapidity variables, one per each line of L. Using these data we constructed a rhombic “tiling”
of the dual graph L∗ (Fig. 8). From this tiling one can immediately construct an i soradial
circle pattern by drawing circles of the same radius centere d at the white and passing though
the neighboring black sites (Fig. 14). Conversely, any isor adial circle pattern deﬁnes a certain
rhombic tiling from which one can easily reconstruct [42] th e corresponding rapidity graph 5
5Note, that in general this graph can have a multiply connecte d boundary.
16
/CapPhi
Figure 14: An isoradial circle pattern obtained from the rhombic tiling of Fig. 8. T he symbol Φ
denotes the cone angle at an exterior site.
together with all rapidity values (up to an insigniﬁcant ove rall shift). Thus the intersection
properties of any integrable circle pattern can be complete ly described in terms of some rapidity
graph, arising in the Z-invariant models (and vice versa).
Let us now derive the equations determining the radii of the c ircles. We assume the same
notations as in Section 3. We consider the circle pattern wit h the combinatorics of G and identify
the rapidity diﬀerence variables θ(ij), (ij) ∈ E(G) with the circle intersection angles. Remind
that these variables obey the sum rules (25) and (26). Every p air of intersecting circles with the
centers i and j, i,j ∈ G, and the radii ri and rj is associated with a kite-shaped quadrilateral
shown in Fig. 16. The angles ϕjk andϕjk bisected by the edge (jk) are given by (in the notations
deﬁned on the ﬁgure)
ϕjk = 1
i log rj +rkeiθjk
rj +rke−iθjk
, (49)
and ϕkj is obtained by permuting rj and rk. Consider a circle ﬂower consisting of one central
circle and a number adjacent circles (petals), like the one s haded in Fig. 15. Obviously the kite
angles at the center of the ﬂower add up to 2 π
∑
(ij)∈star(i)
ϕ(ij) = 2π, i ∈Vint(G) . (50)
Similarly, a sum of the kite angles at any interior black site (these are θ∗ angles as in Fig .16)
should be equal to 2 π as well, but this condition is automatically satisﬁed in vir tue of (26).
17
Figure 15: An integrable circle pattern with combinatorics of the graph G from Fig. 4. The sum of
the kite angles at the center of the circle ﬂower is equal to 2 π.
Figure 16: Two intersecting circles with the centers at the sites j andk. The angle θjk is assigned
to the edge connecting these sites.
Introduce logarithmic radii ρi = log ri of the circles. Substituting (49) into (50) and taking
into account the sum rule (25) one precisely obtains the equa tion (36) which arose in the quasi-
classical limit to the Faddeev-Volkov model.
The quasi-classical action A[ρ] in (33) correspond to the ﬁxed boundary conditions, where the
radii of all boundary circles are ﬁxed. They can be chosen arb itrarily. Bobenko and Springborn
18
[27] considered free boundary conditions . Their action
ABS [ρ] = A[ρ] −
∑
i∈Vext(G)
ρiΦi +const, (51)
involve cone angles Φ i at the centers of exterior circles (see Fig. 14). Their value s are arbitrary
modulo a single constraints
∑
i∈Vext(G)
Φi = −2πNint + 2
∑
e∈E(G)
θe (52)
whereNint is the number of interior sites of G. In the variation principle for the action (51) one
considers the angles Φ i as ﬁxed and the external radii as independent variables.
