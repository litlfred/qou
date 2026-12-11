---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-107-85-the-geometry-of-the-boundary-of-the-convex-hu
section_title: "The geometry of the boundary of the convex hull"
section_number: 8.5
pages: 200-204
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
8.5. The geometry of the boundary of the convex hull
Consider a closed curve σ in Euclidean space, and its convex hull H(σ). The
boundary of a convex body always has non-negative Gaussian curvature. On the
other hand, each point p in ∂H(σ) −σ lies in the interior of some line segment or
triangle with vertices on σ. Thus, there is some line segment on ∂H(σ) through p,
so that ∂H(σ) has non-positive curvature at p. It follows that ∂H(σ) −σ has zero
curvature, i.e., it is “developable”. If you are not familiar with this idea, you can
see it by bending a curve out of a piece of stiﬀwire (like a coathanger). Now roll
the wire around on a big piece of paper, tracing out a curve where the wire touches.
Sometimes, the wire may touch at three or more points; this gives alternate ways
to roll, and you should carefully follow all of them. Cut out the region in the plane
bounded by this curve (piecing if necessary). By taping the paper together, you can
envelope the wire in a nice paper model of its convex hull. The physical process
of unrolling a developable surface onto the plane is the origin of the notion of the
developing map.
8.23
The same physical notion applies in hyperbolic three-space. If K is any closed
set on S∞, then H(K) is convex, yet each point on ∂H(K) lies on a line segment
in ∂H(K).
Thus, ∂H(K) can be developed to a hyperbolic plane.
(In terms of
Riemannian geometry, ∂H(K) has extrinsic curvature 0, so its intrinsic curvature
is the ambient sectional curvature, −1. Note however that ∂H(K) is not usually
diﬀerentiable).
Thus ∂H(K) has the natural structure of a complete hyperbolic
surface.
Proposition 8.5.1. If Γ is a torsion-free Kleinian group, the ∂MΓ is a hyperbolic
surface.
□
The boundary of MΓ is of course not generally ﬂat—it is bent in some pattern.
Let γ ⊂∂MΓ consist of those points which are not in the interior of a ﬂat region of
8.24
∂MΓ. Through each point x in γ, there is a unique geodesic gx on ∂MΓ. gx is also a
geodesic in the hyperbolic structure of ∂MΓ. γ is a closed set. If ∂MΓ has ﬁnite area,
then γ is compact, since a neighborhood of each cusp of ∂MΓ is ﬂat. (See §8.4.)
Definition 8.5.2. A lamination L on a manifold M n is a closed subset A ⊂M
(the support of L) with a local product structure for A. More precisely, there is a
covering of a neighborhood of A in M with coordinate neighborhoods Ui
φi
→Rn−k×Rk
so that φi(A ∩Ui) is of the form Rn−k × B, B ⊂Rk. The coordinate changes φij
must be of the form φij(x, y) = (fij(x, y), gij(y)) when y ∈B. A lamination is like a
foliation of a closed subset of M. Leaves of the lamination are deﬁned just as for a
foliation.
Thurston — The Geometry and Topology of 3-Manifolds
185
8. KLEINIAN GROUPS
Examples. If F is a foliation of M and S ⊂M is any set, the closure of the
union of leaves which meet S is a lamination.
Any submanifold of a manifold M is a lamination, with a single leaf. Clearly, the
bending locus γ for ∂MΓ has the structure of a lamination: whenever two points of γ
are nearby, the directions of bending must be nearly parallel in order that the lines
of bending do not intersect. A lamination whose leaves are geodesics we will call a
geodesic lamination.
8.25
By consideration of Euler characteristic, the lamination γ cannot have all of ∂M
as its support, or in other words it cannot be a foliation. The complement ∂M −γ
consists of regions bounded by closed geodesics and inﬁnite geodesics. Each of these
regions can be doubled along its boundary to give a complete hyperbolic surface,
which of course has ﬁnite area. There
8.26
is a lower bound for π for the area of such a region, hence an upper bound of
2|χ(∂M)| for the number of components of ∂M −γ. Every geodesic lamination γ on
a hyperbolic surface S can be extended to a foliation with isolated singularities on
the complement. There
186
Thurston — The Geometry and Topology of 3-Manifolds
8.5. THE GEOMETRY OF THE BOUNDARY OF THE CONVEX HULL
is an index formula for the Euler characteristic of S in terms of these singularities.
Here are some values for the index.
8.27
From the existence of an index formula, one concludes that the Euler characteristic
of S is half the Euler characteristic of the double of S −γ. By the Gauss-Bonnet
theorem,
Area(S −γ) = Area(S)
or in other words, γ has measure 0. To give an idea of the range of possibilities for
geodesic laminations, one can consider an arbitrary sequence {γi} of geodesic lamina-
tions: simple closed curves, for instance. Let us say that {γi} converges geometrically
to γ if for each x ∈support γ, and for each ǫ, for all great enough i the support of γi
intersects Nǫ(x) and the leaves of γi ∩Nǫ(x) are within ǫ of the direction of the leaf
of γ through x. Note that the support of γ may be smaller than the limiting support
of γi, so the limit of a sequence may not be unique. See §8.10. An easy diagonal
argument shows that every sequence {γi} has a subsequence which converges geo-
metrically. From limits of sequences of simple closed geodesics, uncountably many
geodesic laminations are obtained.
Geodesic laminations on two homeomorphic hyperbolic surfaces may be compared
by passing to the circle at ∞. A directed geodesic is determined by a pair of points
(x1, x2) ∈S1
∞× S1
∞−∆, where ∆is the diagonal {(x, x)}.
A geodesic without
direction is a point on J = (S1
∞× S1
∞−∆/Z2), where Z2 acts by interchanging
coordinates. Topologically, J is an open Moebius band. It is geometrically realized
in the Klein (projective) model for H2 as the region outside H2. A geodesic g projects
8.28
Thurston — The Geometry and Topology of 3-Manifolds
187
8. KLEINIAN GROUPS
to a simple geodesic on the surface S if and only if the covering translates of its pairs
of end points never strictly separate each other.
Geometrically, J has an indeﬁnite metric of type (1, 1), invariant by covering
translates. (See §2.6.) The light-like geodesics, of zero length, are lines tangent to
S1
∞; lines which meet H2 when extended have imaginary arc length. A point g ∈J
projects to a simple geodesic in S if and only if no covering translate Tα(g) has a
positive real distance from g.
188
Thurston — The Geometry and Topology of 3-Manifolds
