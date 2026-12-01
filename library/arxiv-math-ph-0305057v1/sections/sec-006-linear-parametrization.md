---
doc_id: arxiv-math-ph-0305057v1
doc_title: "Rhombic embeddings of planar graphs with faces of degree 4"
section_id: sec-006-linear-parametrization
section_title: "Linear parametrization"
section_number: null
pages: 4-6
source_pdf: arxiv-math-ph-0305057v1.pdf
source_sha256: 2370d107757627e4
toc_source: outline
---
A wedge in a planar graph is a pair consisting of a face and a vertex on that fac e. We let W denote the set of
wedges of a graph G.
A rhombic embedding determines an angle in (0 , π) for each wedge of G, satisfying some simple linear
conditions. The converse is also true.
Theorem 4.1. Let α : W → (0, π) be a map such that:
• adjacent wedges on the same face have angles summing to π.
• the sum of the angles around each vertex is 2π.
Then α is obtained on a unique rhombic embedding φ of G in R2, up to an isometry. The image of φ is either
the plane, a half-plane, or an inﬁnite strip.
Note that φ(G) can indeed be a half-plane or a strip: it is easy to ﬁnd examples of this when G = Z2 (see
Figure 3). The proof of this theorem will be given after the next lemm as.
Figure 3: An embedding of Z2 with image a strip.
Lemma 4.2. Let G0 be a ﬁnite graph with faces of degree 4. Let v0 be a vertex of G0 which is at (combinatorial)
distance k from the outer face. For each ǫ > 0, there exists α > 0 such that, if φ is a rhombic immersion of G
in R2 and each face has area at most α, then:
• φ(G0) is ǫ-close to a line L containing φ(v0).
• there exists a segment of L of length 2k, centered at φ(v0), which is ǫ-close to φ(G).
Proof. φ is uniquely determined (up to translation) by the transverse direct ions of the train-tracks in G0.
Moreover, if two intersecting train-tracks have transverse dire ctions which are neither close nor almost opposite,
the area of the faces can not all be small. Therefore, the transve rse directions of all train-tracks in G0 are close
to either u or to −u, for some u ∈ S1.
This already shows that φ(G0) remains close to the line containing φ(x0) and of direction u. In addition, if
v is a vertex of G0 which is not adjacent to the outer face, then the edges starting f rom v can not be all pointing
in directions close to u or all in the directions close to −u – there must be some pointing in both directions.
Since v0 is at distance at least k from the outer face, the segment of length 2 k centered at φ(v0) and directed
by u is close to φ(G0).
Lemma 4.3. Let (φt)t∈[0, 1] be a 1-parameter family of rhombic immersions of G (i.e. not necessarily globally
injective). Suppose that, for all t ∈ [0, 1), φt is an embedding. Then φ1 is an embedding, and φ1(G) is either a
plane, a half-plane or a strip.
Proof. Deﬁne a boundary point of φ1 as a point x ∈ R2 such that any neighborhood of x intersects an inﬁnite
set of rhombi of φ(G). If φ1 has no boundary point, then it is a local homeomorphism and it is prope r, so that
it is a global homeomorphism; thus it is an embedding, with image R2. So we suppose that φ1 has a boundary
point x0.
Since the φt are embeddings for t < 1, for any k ∈ N, the sum of the areas of the rhombi of φ1(G) which
are within distance at most k from x0 is ﬁnite (bounded by the area of the disk of radius k + 1). However, by
deﬁnition of a boundary point, there is a sequence of vertices vn of G, n ∈ N such that ( φ1(vn)) → x0 and that
the disks Dn of (combinatorial) radius k centered on the vn are disjoint in G. Then the area of the φ1(Dn) go
to 0 as n → ∞.
By the lemma above, for n large enough, the φ1(Dn) are each close to a line going through x0. By construction
of t0, they are disjoint, so they are all close to a ﬁxed line L ∋ x0. Moreover, still by the lemma, there is a
segment σ of L of length 2 k centered at x0 which is arbitrarily close to the φ1(Dn) for n large enough.
Therefore, all points of σ are boundary points of φ1. This is true for all k ∈ N, so the line L is made up
completely of boundary points of φ1. What is more, φ1(G) can not be on both sides of L, since otherwise G
could not be connected. Since the same can be said of all the bounda ry points of φ1, we have that φ1(G) is
bounded by disjoint lines. There can be either one or two of those line s; in the ﬁrst case φ1(G) is a half-plane,
in the second case it is a strip. This description shows that φ1 is globally injective, so it is an embedding.
It is now possible to prove Theorem 4.1.
Proof. Given a set of angles satisfying these two linear conditions, there co rresponds at most one rhombic
embedding up to global isometry. Conversely, it is clear that such a c hoice of angles determines a locally
injective map from G to R2, but it remains to show that it is globally injective.
The space of maps α : W → (0, π) satisfying the two linear conditions is convex. We know from Theore m 3.1
that there exists a choice of angles, say α0, giving an embedded graph. We call ( αt)t∈[0, 1] the aﬃne parametrized
segment of maps αt : W → (0, π) between α0 and α1 = α, and ( φt)t∈[0, 1] the associated 1-parameter family of
rhombic immersions of G.
We will show that φt is an embedding — i.e. is globally injective — for all t ∈ [0, 1). Lemma 4.3 then shows
that φ1 is an embedding, with image a plane, half-plane or strip. Suppose φt is not an embedding for all t; let
t0 be the inﬁmum of the t ∈ [0, 1] such that φt is not globally injective, and we suppose that t0 < 1.
Lemma 4.3, applied to the 1-parameter family ( φt)t∈[0,t 0], shows that φt0 is an embedding, and that its image
is either a plane, a half-plane or a strip. Moreover, the deﬁnition of ( φt) from the aﬃne segment ( αt)t∈[0, 1]
shows that no rhombus angle goes to 0 as t → t0. Therefore φt0 can not have boundary points, and its image
is a plane. For t ≥ t0 close enough to t0, each of the rhombus angles remains bounded from below, so φt is still
proper, and thus an embedding. This contradicts the deﬁnition of t0. So φt is an embedding for all t ∈ [0, 1].
