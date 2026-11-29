---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-011-conventions-on-tangles-and-diagrams
section_title: "Conventions on tangles and diagrams"
section_number: null
pages: 11-12
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
A tangle is a (PL) embedding of arcs and circles into [0, 1] × R2 so that the endpoints of the arcs
lie on {0} × R2 and {1} × R2, up to boundary-ﬁxing isotopy. Our convention is that tangles
and their diagrams read left-to-right and that disjoint union of tangles is top-to-bottom. Unless
otherwise stated all tangles are oriented and framed and tangle diagrams are given the blackboard
2. Tangles, octahedral decompositions, and coordinates for representations
11
2
4
1
3
1
3
2
4
Figure 3: Positive (left) and negative (right) crossings with our standard segment labeling.
5 Usually these are called the “edges” of the
diagram, but we do not want to confuse them
with edges of ideal polyhedra in the octahedral
decomposition so we follow the terminology
of Kim, Kim, and Yoon [KKY18].
framing. We write π(T) for the fundamental group of the complement of T as a submanifold of
[0, 1] × R2. Sometimes we refer to a tangle or link exterior MT which is the complement of a
regular neighborhood of T; in particular a link exterior ML has one torus boundary component
for each component of L.
Deﬁnition 2.1. Suppose T has n incoming and m outgoing boundary points and let D be a diagram
of T. We can think of D as a decorated 4-valent graph G embedded in [0, 1] × R with n edges
intersecting {0} × R and m edges intersecting {1} × R. We assign names to various parts of D:
• The segments of D are the edges5 of G.
• An arc of D is a set of adjacent over-segments.
• A component of D is a set of adjacent segments; these are in bijection with connected compo-
nents of T.
• A region of D is a connected component of the complement of G, equivalently a vertex of
the dual graph of G. When regions are adjacent across a segment as in Figure 2 we say that
region j′ is below segment i across region j. For example in Figure 1 region W is below
region N across segment 1.
Let D be a diagram of a tangle T. The choice of D gives a presentation for π(T) with one
generator xi for each arc and one relation
x2′ = x−1
1 x2x1 (positive)
(2.1)
x1′ = x2x1x−1
2
(negative)
(2.2)
at each crossing, where the indices are as in Figure 3. (At a positive crossing 1 and 1′ are the same
arc.) We call this the Wirtinger presentation π(D) of π(T). If i is a segment of D we write xi for
the associated Wirtinger generator.
