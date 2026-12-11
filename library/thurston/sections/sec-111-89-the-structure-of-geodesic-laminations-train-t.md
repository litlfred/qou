---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-111-89-the-structure-of-geodesic-laminations-train-t
section_title: "The structure of geodesic laminations: train tracks"
section_number: 8.9
pages: 219-223
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
8.9. The structure of geodesic laminations: train tracks
Since a geodesic lamination γ on a hyperbolic surface S has measure zero, one
can picture γ as consisting of many parallel strands in thin, branching corridors of S
which have small total area.
Imagine squeezing the nearly parallel strands of γ in each corridor to a single
strand. One obtains a train track τ (with switches) which approximates γ. Each leaf
of γ may be imagined as the path of a train running around along τ.
8.52
Here is a construction which gives a precise and nice sequence of train track
approximations of γ. Consider a complementary region R in S −γ. The double dR is
a hyperbolic surface of ﬁnite area, so (dR)(0,2ǫ] has a simple structure: it consists of
neighborhoods of geodesics shorter than 2ǫ and of cusps. In each such neighborhood
there is a canonical foliation by curves of constant curvature: horocycles about a cusp
or equidistant curves about a short geodesic. Transfer this foliation to R, and then
204
Thurston — The Geometry and Topology of 3-Manifolds
8.9. THE STRUCTURE OF GEODESIC LAMINATIONS: TRAIN TRACKS
to S. This yields a foliation F in the subset of S where leaves of γ are not farther
than 2ǫ apart. (A local vector ﬁeld tangent to F is Lipschitz, so it is integrable; this
is why F exists. If γ has no leaves tending toward a cusp, then we can make all the
leaves of F be arbitrarily short arcs by making ǫ suﬃciently small. If γ has leaves
tending toward a cusp, then there can be only ﬁnitely many such leaves, since there
is an upper bound to the total number of cusps of the complementary regions. Erase
all parts of F in a cusp of a region tending toward a cusp of S; again, when ǫ is
suﬃciently small all leaves of F will be short arcs. The space obtained by collapsing
all arcs of F to a point is a surface S′ homeomorphic to S, and the image of γ is a train
track τǫ on S′. Observe that each switch of τǫ comes from a boundary component
of some dR(0,2ǫ]. In particular, there is a uniform bound to the number of switches.
From this it is easy to see that there are only ﬁnitely many possible types of τǫ, up
to homeomorphisms of S′ (not necessarily homotopic to the identity).
8.53
In working with actual geodesic laminations, it is better to use more arbitrary
train track approximations, and simply sketch pictures; the train tracks are analogous
to decimal approximations of real numbers.
Here is a deﬁnition of a useful class of train tracks.
Definitions 8.9.1. A train track on a diﬀerentiable surface S is an embedded
graph τ on S. The edges (branch lines) of τ must be C1, and all edges at a given
vertex (switch) must be tangent. If S has “cusps”, τ may have open edges tending
toward the cusps. Dead ends are not permitted. (Each vertex v must be in the
interior of a C1 interval on τ through v.) Furthermore, for each component R of
S −τ, the double dR of R along the interiors of edges of ∂R must have negative
Euler characteristic. A lamination γ on S is carried by τ if there is a diﬀerentiable
map f : S →S homotopic to the identity taking γ to τ and non-singular on the
Thurston — The Geometry and Topology of 3-Manifolds
205
8. KLEINIAN GROUPS
tangent spaces of the leaves of γ. (In other words, the leaves of γ are trains running
8.54
around on τ.) The lamination γ is compatible with τ if τ can be enlarged to a train
track τ ′ which carries γ.
Proposition 8.9.2. Let S be a hyperbolic surface, and let δ > 0 be arbitrary.
There is some ǫ > 0 such that for all geodesic laminations γ of S, the train track
approximation τǫ can be realized on S in such a way that all branch lines τǫ are C2
curves with curvature < δ.
Proof. Note ﬁrst that by making ǫ suﬃciently small, one can make the leaves of
the foliation F very short, uniformly for all γ: otherwise there would be a sequence of
γ’s converging to a geodesic lamination containing an open set. [One can also see this
directly from area considerations.] When all branches of τǫ are reasonably long, one
can simply choose the tangent vectors to the switches to be tangent to any geodesic
of γ where it crosses the corresponding leaf of F; the branches can be ﬁlled in by
curves of small curvature. When some of the branch lines are short, group each set
of switches connected by very short branch lines together. First map each of these
sets into S, then extend over the reasonably long branches.
□
Corollary 8.9.3. Every geodesic lamination which is carried by a close train
track approximation τǫ to a geodesic lamination γ has all leaves close to leaves of γ.
Proof. This follows from the elementary geometrical fact that a curve in hyper-
bolic space with uniformly small curvature is uniformly close to a unique geodesic.
(One way to see this is by considering the planes perpendicular to the curve—they
always advance at a uniform rate, so in particular the curve crosses each one only
once.)
8.55
□
Proposition 8.9.4. A lamination λ of a surface S is isotopic to a geodesic lam-
ination if and only if
(a) λ is carried by some train track τ, and
(b) no two leaves of λ take the same (bi-inﬁnite) path on τ.
206
Thurston — The Geometry and Topology of 3-Manifolds
8.9. THE STRUCTURE OF GEODESIC LAMINATIONS: TRAIN TRACKS
Proof. Given an arbitrary train track τ, it is easy to construct some hyperbolic
structure for S on which τ is realized by lines with small curvature. The leaves of
λ then correspond to a set of geodesics on S, near τ. These geodesics do not cross,
since the leaves of λ do not. Condition (b) means that distinct leaves of λ determine
distinct geodesics. When leaves of λ are close, they must follow the same path for
a long ﬁnite interval, which implies the corresponding geodesics are close. Thus, we
obtain a geodesic lamination γ which is isotopic to λ. (To have an isotopy, it suﬃces
to construct a homeomorphism homotopic to the identity. This homeomorphism is
constructed ﬁrst in a neighborhood of τ, then on the rest of S.)
□
Remark. From this, one sees that as the hyperbolic structure on S varies, the
corresponding geodesic laminations are all isotopic. This issue was quietly skirted in
§8.5.
When a lamination λ has an invariant measure µ, this gives a way to associate a
number µ(b) to each branch line b of any train track which dominates γ: µ(b) is just
8.56
the transverse measure of the leaves of λ collapsed to a point on b. At a switch, the
sum of the “entering” numbers equals the sum of the “exiting” numbers.
Conversely, any assignment of numbers satisfying the switch condition determines a
unique geodesic lamination with transverse measure: ﬁrst widen each branch line b
of τ to a corridor of constant width µ(b), and give it a foliation G by equally spaced
lines.
Thurston — The Geometry and Topology of 3-Manifolds
207
8. KLEINIAN GROUPS
8.57
As in 8.9.4, this determines a lamination γ; possibly there are many leaves of G
collapsed to a single leaf of γ, if these leaves of G all have the same inﬁnite path. G
has a transverse measure, deﬁned by the distance between leaves; this goes over to a
transverse measure for γ.
