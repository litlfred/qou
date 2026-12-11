---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-028-thurston-the-geometry-and-topology-of-3-manifold
section_title: "Thurston — The Geometry and Topology of 3-Manifolds (page 37)"
section_number: null
pages: 37-37
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
CHAPTER 3
Geometric structures on manifolds
A manifold is a topological space which is locally modelled on Rn. The notion of
what it means to be locally modelled on Rn can be made deﬁnite in many diﬀerent
ways, yielding many diﬀerent sorts of manifolds.
In general, to deﬁne a kind of
manifold, we need to deﬁne a set G of gluing maps which are to be permitted for
piecing the manifold together out of chunks of Rn. Such a manifold is called a G-
manifold. G should satisfy some obvious properties which make it a pseudogroup of
local homeomorphisms between open sets of Rn:
(i) The restriction of an element g ∈G to any open set in its domain is also in
G.
(ii) The composition g1 ◦g2 of two elements of G, when deﬁned, is in G.
(iii) The inverse of an element of G is in G.
(iv) The property of being in G is local, so that if U = S
α Uα and if g is a local
homeomorphism g : U →V whose restriction to each Uα is in G, then g ∈G.
It is convenient also to permit G to be a pseudogroup acting on any manifold,
although, as long as G is transitive, this doesn’t give any new types of manifolds. See
Haeﬂiger, in Springer Lecture Notes #197, for a discussion.
A group G acting on a manifold X determines a pseudogroup which consists of
restrictions of elements of G to open sets in X. A (G, X)-manifold means a manifold
3.2
glued together using this pseudogroup of restrictions of elements of G.
Examples. If G is the pseudogroup of local Cr diﬀeomorphisms of Rn, then
a G-manifold is a Cr-manifold, or more loosely, a diﬀerentiable manifold (provided
r ≥1).
If G is the pseudogroup of local piecewise-linear homeomorphisms, then a G-
manifold is a PL-manifold. If G is the group of aﬃne transformations of Rn, then a
(G, Rn)-manifold is called an aﬃne manifold. For instance, given a constant λ > 1
consider an annulus of radii 1 and λ+ǫ. Identify neighborhoods of the two boundary
components by the map x →λx. The resulting manifold, topologically, is T 2.
Thurston — The Geometry and Topology of 3-Manifolds
27
