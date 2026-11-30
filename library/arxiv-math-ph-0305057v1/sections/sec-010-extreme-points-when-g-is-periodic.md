---
doc_id: arxiv-math-ph-0305057v1
doc_title: "Rhombic embeddings of planar graphs with faces of degree 4"
section_id: sec-010-extreme-points-when-g-is-periodic
section_title: "Extreme points when G is periodic"
section_number: null
pages: 8-9
source_pdf: arxiv-math-ph-0305057v1.pdf
source_sha256: 2370d107757627e4
toc_source: outline
---
In this subsection we consider a graph G embedded in the torus (with faces of degree 4) and its lift ˜G to a
periodic graph in R2. The extreme points of the space of rhombic embeddings of ˜G are described by Theorem
4.10 above. Associated to an extreme point θT, 0 is a map from the vertices of ˜G to Z with the property that
the diﬀerence between the values at the endpoints of each edge diﬀ er by either 1 or −1: the diﬀerence of the
map along an edge e which is the transversal of train track t ∈ T is 1 (and −1 if t ⁄∈T ).
Let ±t1, . . . ,±tk be the train tracks of G. Let D(G) be the ﬁnite directed graph of positive intersections.
Theorem 4.12. The extreme points T of Rh( ˜G) can be described as follows. Assign elements of {+, −, 0} to
vertices of D(G) so that the subgraph consisting of {0, +} has no directed cycle and the subgraph consisting of
{0, −} has no directed cycle. To each such assignment is associated a collection of extreme points of ˜G where T
is the union of the set of train tracks projecting to +-train tracks of D(G) and an arbitrary subset of the train
tracks projecting to 0-train tracks of D(G). Conversely any extreme point of Rh( ˜G) arises in this fashion.
Proof. The graph D( ˜G) is obtained by replacing each vertex of D(G) by a copy of Z and each edge from v to
v′ by the collection of all edges from the copy of Z at v to that at v′. To a subset T of vertices of D( ˜G), assign
elements of {0, +, −} to D(G) as follows: if every vertex of D( ˜G) over v ∈ D (G) is in T , assign + to v. If no
vertex is in T , assign −. In the remaining case assign 0. Then a “+” component of D( ˜G) contains a cycle if
and only if a {0, +}-component of D(G) contains a cycle, and similarly a “ −” component of D( ˜G) contains a
cycle if and only if a {0, −}-component of D(G) contains a cycle.
This result can be formulated diﬀerently in terms of the directions of the train tracks with image 1 or −1 in
an extreme point of Rh( ˜G).
Corollary 4.13. The extreme points of Rh( ˜G) are in one-to-one correspondence with the couples (T0, ˜T0),
where T0 is a maximal subset of Tr+(G) of non-intersecting train-tracks with the same orientatio n, and ˜T0 is
an arbitrary non-empty subset of Tr+( ˜G) of train-tracks projecting to the elements of T0. The correspondence
is achieved by sending (T0, ˜T0) to the map θ : Tr+( ˜G) → {−1, 1} such that θ(t) = 1 if and only if either t ∈ ˜T0,
or t has positive intersection with a train-track projecting to T0.
Example: Z2. The graph D(Z2) has 4 vertices, corresponding to ±th, the left- and right-oriented horizontal
train track and ±tv, the up- and down-oriented vertical train track; and four edges , th → tv → −th → −tv → th.
In an extreme point T , either th = ± and tv is arbitrary, or tv = ± and th is arbitrary.
