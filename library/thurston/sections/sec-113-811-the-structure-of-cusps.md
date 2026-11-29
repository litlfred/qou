---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-113-811-the-structure-of-cusps
section_title: "The structure of cusps"
section_number: 8.11
pages: 231-234
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
Consider a hyperbolic manifold N which admits a map f : S →N, taking cusps
to cusps such that π1(f) is an isomorphism, where S is a hyperbolic surface. Let
B ⊂N be the union of the components of N(0,ǫ] corresponding to cusps of S. f is
a relative homotopy equivalence from (S, S(0,ǫ)) to (N, B), so there is a homotopy
inverse g : (N, B) →(S, S(0,ǫ)). If X ∈S(ǫ,∞) is a regular value for g, then g−1(x)
is a one-manifold having intersection number one with f(S), so it has at least one
component homeomorphic to R, going out toward inﬁnity in N −B on opposite sides
of f(S). Therefore there is a proper function h : (N −B) →R with h restricted to
g−1(x) a surjective map. One can modify h so that h−1(0) is an incompressible surface.
Since g restricted to h−1(0) is a degree one map to S, it must map the fundamental
group surjectively as well as injectively, so h−1(0) is homeomorphic to S. h−1(0)
divides N −B into two components N+ and N−with π1N = π1N+ = π1N−= π1S.
We can assume that h−1(0) does not intersect N(0,ǫ] except in B (say, by shrinking
ǫ).
Suppose that N has parabolic elements that are not parabolic on S. The structure
8.71
of the extra cusps of N is described by the following:
Proposition 8.11.1. There are geodesic laminations γ+ and γ−on S with all
leaves compact (i.e., they are ﬁnite collections of disjoint simple closed curves) such
that the extra cusps in Ne correspond one-to-one with leaves of γe(e = +, −). In
particular, for any element α ∈π1(S), π1(f)(α) is parabolic if and only if α is freely
homotopic to a cusp of S or to a simple closed curve in γ+ or γ−.
Proof. We need consider only one half, say N+. For each extra cusp of N+,
there is a half-open cylinder mapped into N+, with one end on h−1(0) and the other
end tending toward the cusp. Furthermore, we can assume that the union of these
cylinders is embedded outside a compact set, since we understand the picture in a
neighborhood of the cusps. Homotope the ends of the cylinders which lie on h−1(0)
216
Thurston — The Geometry and Topology of 3-Manifolds
8.11. THE STRUCTURE OF CUSPS
so they are geodesics in some hyperbolic structure on h−1(0). One can assume the
cylinders are immersed (since maps of surfaces into three-manifolds are appoximable
by immersions) and that they are transverse to themselves and to one another. If
there are any self-intersections of the cylinders on h−1(0), there must be a double line
which begins and ends on h−1(0). Consider the picture in ˜N: there are two translates
of universal covers of cylinders which meet in a double line, so that in particular
their bounding lines meet twice on h−1(0). This contradicts the fact that they are
geodesics in some hyperbolic structure.
□
8.71
It actually follows that the collection of cylinders joining simple closed curves to
the cusps can be embedded: we can modify g so that it takes each of the extra cusps
to a neighborhood of the appropriate simple closed curve α ⊂γǫ, and then do surgery
to make g−1(α) incompressible.
Thurston — The Geometry and Topology of 3-Manifolds
217
8. KLEINIAN GROUPS
8.72
To study N, we can replace S by various surfaces obtained by cutting S along curves
in γ+ or γ−. Let P be the union of open horoball neighborhoods of all the cusps of
N. Let {Si} be the set of all components of S cut by γ+ together with those of S
cut by γ−. The union of the Si can be embedded in N −P, with boundary on ∂P,
within the convex hull M of N, so that they cut oﬀa compact piece N0 ⊂N −P
homotopy equivalent to N, and non-compact ends Ei of N −P, with ∂Ei ⊂P ∪Si.
Let N now be an arbitrary hyperbolic manifold, and let P be the union of open
horoball neighborhoods of its cusps. The picture of the structure of the cusps readily
generalizes provided N −P is homotopy equivalent to a compact submanifold NO,
obtained by cutting N −P along ﬁnitely many incompressible surfaces {Si} with
boundary ∂P.
Applying 8.11.1 to covering spaces of N corresponding to the Si (or applying its
proof directly), one can modify the Si until no non-peripheral element of one of the
Si is homotopic, outside NO, to a cusp. When this is done, the ends {Ei} of N −P
are in one-to-one correspondence with the Si.
According to a theorem of Peter Scott, every three-manifold with ﬁnitely gen-
erated fundamental group is homotopy equivalent to a compact submanifold.
In
general, such a submanifold will not have incompressible boundary, so it is not as
well behaved. We will leave this case for future consideration.
8.73
Definition 8.11.2. Let N be a complete hyperbolic manifold, P the union of
open horoball neighborhoods of its cusps, and M the convex hull of N. Suppose
218
Thurston — The Geometry and Topology of 3-Manifolds
