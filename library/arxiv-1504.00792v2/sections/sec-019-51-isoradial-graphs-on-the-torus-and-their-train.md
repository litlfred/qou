---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-019-51-isoradial-graphs-on-the-torus-and-their-train
section_title: "Isoradial graphs on the torus and their train-tracks"
section_number: 5.1
pages: 29-30
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
If G is a Z2-periodic isoradial graph, then the graph G1 = G/Z2 is an isoradial graph em-
bedded in the torus T. Let G⋄
1 be the diamond graph of G1. Properties of train-tracks of
planar isoradial graphs discussed in Section 2.1.1 have to be adapted to the toroidal case, see
also [KS05].
We need the notion of intersection form for closed paths on the torus T. Let A and B be
two oriented closed paths on the torus T having a ﬁnite number of intersections. Then A∧B
denotes the algebraic number of intersections between A and B, where an intersection is
counted positively (resp. negatively) if when following A, we see B crossing from right to left
(resp. from left to right). In particular,
|A∧B|⩽ #{intersection points of A and B}.
The quantity A∧B only depends on the homology classes [ A] and [ B] in H1(T, Z2). If
([U], [V ]) is a homology basis, and [ A] =hA[U] +vA[V ], [B] =hB[U] +vB[V ], then
A∧B =hAvB−hBvA. (31)
Recall from Section 2.1.1 that train-tracks can be seen as unoriented paths on the dual of the
diamond graph, and that they are assigned the common edge direction ±eiα of the rhombi.
A train-track T can also be seen as an oriented path. In this case we associate the angle α
of the unit vector eiα, with the convention that when walking along T , the unit vector eiα
crosses T from right to left. If T is oriented in the other direction, it is associated the angle
α + 2K (modulo 4K) of eiα+2K = ei(α+π) =−eiα. Seeing train-tracks as unoriented paths
amounts to considering angles modulo 2K.
29
Train-tracks on the torus. Train-tracks of G1 form non-trivial self-avoiding cycles on
G⋄
1
∗. Contrary to what happens in the planar (either ﬁnite or inﬁnite) case, two train-tracks
T and T′ can cross more than once, but the number of intersections is minimal, and thus
equal to|T∧T′|.
Any vertex of G⋄
1
∗ is at the intersection of two train-tracks, and edges of G⋄
1
∗ are in bijection
with pieces of train-tracks between two successive intersections. As in the planar case, G⋄
1 is
bipartite, the two classes of vertices corresponding to vertices of G1 and of G∗
1, respectively.
In particular, any closed path on G⋄
1 has even length. Conversely, any graph on the torus
constructed from a collection of self-avoiding cycles with the minimal number of intersections,
and whose dual is bipartite, is the dual of the diamond graph of an isoradial graph on the
torus, which can then be lifted to a Z2-periodic isoradial graph. An example is provided in
Figure 9 (left and middle).
Minimal closed paths. A closed path on G⋄
1 is said to be minimal if it does not cross a
train-track in two opposite directions. Paths in G⋄
1 obtained by following the boundary of a
train-track are examples of minimal closed paths.
Let 2p be the number of edges of G⋄
1 used by a minimal closed path γ. Then p is the number
of vertices of G1 (and also of G∗
1) visited byγ. The length 2p ofγ is a function of its homology
class and of those of the train-tracks. It is equal to:
2p =
∑
T∈T
|T∧γ|,
where T denotes the set of train-tracks of G1, picking for each of them a particular orientation.
Choice of basis, ordering of train-tracks. Fix a representative of a basis of the ﬁrst
homology group of the torus H1(T, Z2), by taking γx and γy to be two minimal oriented
closed paths on G⋄
1. Deﬁne 2 px (resp. 2py) to be the number of edges of G⋄
1 used by γx
(resp. γy). These numbers depend only on the homology classes of γx and γy.
An (oriented) train-trackT has primitive homology class [T ] =hT [γx]+vT [γy] inH1(T, Z)≃
Z2, i.e., the two integers hT and vT are coprime, since it is a non-trivial, self-avoiding cycle.
We can therefore cyclically order all train-tracks (oriented in the two possible directions),
following the cyclic order of coprime numbers in Z2 around the origin. Angles of the train-
tracks are also in the same order in R/4KZ, this being guaranteed by the fact that we can
place a rhombus at each intersection of two train-tracks, with the correct orientation, see
Figure 9 (right).
