---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-013-6-relating-the-laplacian-to
section_title: "Relating the Laplacian to ¯∂"
section_number: 6
pages: 15-17
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Let GT be a planar graph (not necessarily bipartite) with an isorad ial embedding in the
plane. To an edge e with rhombus angle 2 θ ∈ [0, π] we associate a weight c(e) = tan θ.
This weight c(e) is the conductance in the underlying electrical network. T his is the
situation considered in [10].
Given GT we deﬁne another graph GD to be the superposition of GT and its dual,
that is, GD has a vertex for each vertex, edge and face of GT , and an edge for each
half-edge of GT and each half dual-edge as well. See Figure 4. The graph GD is a
bipartite planar graph, with black vertices of two types: ve rtices of GT and vertices of
G∗
T , and white vertices of GD correspond to the edges of GT .
An isoradial embedding of GT gives rise to an isoradial embedding of GD: each
rhombus of GT with half-angle θ is divided into four congruent rhombi in GD, two of
half-angle θ and two of half-angle π
2 − θ: see Figure 4.
An edge of GT of rhombus half-angle θ has weight c(e) = tan θ. This deﬁnes weight
tan θ on the two “halves” of each edge in GT ∪ G ∗
T (which are edges of GD), and the
dual edges are naturally weighted 1 (as in [8]).
Figure 4: Isoradial embedding of GT (black vertices, thick lines) and its dual G∗
T (grey
vertices, thin lines), and associated rhombi of GD (dotted lines).
The ¯∂ operator on GD and the Laplacian on GT are related as follows. Let ¯D be
obtained from ¯∂ by multiplying edge weights of GD around each white vertex (coming
from an edge of GT of half-angle θ) by 1 /(2
√
sin θ cos θ), that is, ¯D(w, b) = S ¯∂(w, b)S∗
where S is the diagonal matrix deﬁned by S(w, w) = 1 /(2
√
sin θ(w) cos θ(w)) and
S(b, b) = 1.
Then an edge of GD coming from a “primal” edge of GT has weight
√
tan θ for ¯D,
and an edge coming from a dual edge has weight 1 /
√
tan θ for ¯D. (These edges have
weight 2 sin θ, 2 cos θ respectively for ¯∂.)
Lemma 6.1 Restricted to vertices of GT we have ¯D∗ ¯D = ∆ GT . Restricted to faces of
GT , we have ¯D∗ ¯D = ∆ G∗
T , the Laplacian on G∗
T .
Proof: Let b ∈ G T have neighbors b1, . . . , bk and let θi be the half-angle of edge bbi.
Then in GD, b has neighbors w1, . . . wk with these same half-angles, and ¯D(b, wj ) =
αj
√
tan θj where |αj| = 1.
We have
¯D∗ ¯D(b, b) =
k∑
j=1
|αj
√
tan θj|2 =
k∑
j=1
tan θj = ∆( b, b).
If b, b′ are adjacent in GT we have
¯D∗ ¯D(b, b′) = ( α
√
tan θ)(− ¯α
√
tan θ) = − tan θ = ∆( b, b′).
If b, b′ are at distance 2 in GD but correspond to a vertex and a face of GT , we have
two contributions to ¯D∗ ¯D(b, b′) which cancel: in GT let e1, e2 be the two edges from b
bounding the face b′, with e1 on the right. Then
¯D∗ ¯D(b, b′) = ¯D(b, w1) ¯D∗(w1, b′) + ¯D(b, w2) ¯D∗(w2, b′)
= ( α1
√
tan θ1)( −iα1√tan θ1
) + (α2
√
tan θ2)( iα2√tan θ2
)
= 0 .
Finally, if b′ is at distance at least 2 in GT , ¯D∗ ¯D(b, b′) = 0.
The proof for G∗
T is identical. □
