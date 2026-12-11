---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-003-211-diamond-graph-angles-and-train-tracks
section_title: "Diamond graph, angles and train-tracks"
section_number: 2.1.1
pages: 6-8
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
The diamond graph, denoted G⋄, is constructed from an isoradial graph G and its dual G∗.
Vertices of G⋄ are those of G and those of G∗. A dual vertex of G∗ is joined to all primal
6
Figure 1: Top left: piece of an inﬁnite isoradial graph G (in black) with the circumcircles of
the faces. Top right: the same piece of inﬁnite graph G with its diamond graph G⋄. Bottom
left: the isoradial graph superimposed with its dual graph, whose vertices are the centers
of the circumcircles. Bottom right: the diamond graph with a few train-tracks pictured as
paths of the dual graph of G⋄.
vertices on the boundary of the corresponding face, see Figure 1 (top right). Since edges
of the diamond graph G⋄ are radii of circles, they all have length 1, and can be assigned a
direction±eiα. Note that faces of G⋄ are side-length 1 rhombi.
Using the diamond graph, angles can naturally be assigned to edges of the graph G as follows.
Every edgee of G is the diagonal of exactly one rhombus of G⋄, and we letθe be the half-angle
at the vertex it has in common with e, see Figure 2. Note that we have θe∈ (0, π
2 ), because
circumcircles are assumed to be in the interior of the faces. From now on, we actually ask
more and suppose that there exists ε > 0, such that θe∈ (ε, π
2−ε). We also assign two
rhombus vectors to the edgee, denotedeiαe andeiβe, see Figure 2, and we assume thatαe,βe
7
satisfy βe−αe
2 =θe.
e
eiαe
eiβe
θe
Figure 2: An edge e of G is the diagonal of a rhombus of G⋄, deﬁning the angle θe and the
rhombus vectors eiαe and eiβe.
A train-track of an inﬁnite isoradial graph G is a bi-inﬁnite chain of adjacent rhombi of
G⋄ which does not turn: on entering a face, it exits along the opposite edge [KS05]. As a
consequence, each rhombus in a train-track has an edge parallel to a ﬁxed direction ±eiα,
known as the direction of the train-track. Train-tracks are also known as de Bruijn lines in the
ﬁeld of non-periodic tilings [dB81a, dB81b], or rapidity lines in integrable systems [Bax86];
the terminology line refers to the representation of train-tracks as paths of the dual graph of
G⋄, see Figure 1 (bottom right). In [KS05], they are used to give a necessary and suﬃcient
condition for a planar graph to have an isoradial embedding.
A train-track is said to separate two vertices x and y of G⋄ if every path connecting x and
y crosses this train-track. A path from x to y in G⋄ is said to be minimal if all its edges
cross train-tracks separating x fromy, and each such train-track is crossed exactly once. An
example of minimal path and non-minimal one is given in Figure 7.
