---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-034-641-definition
section_title: "Definition"
section_number: 6.4.1
pages: 54-55
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
spanning forests is indeed Z-invariant.
6.4.1 Deﬁnition
Let GY and G∆ be ﬁnite isoradial graphs diﬀering by a star-triangle transformation, as deﬁned
in Section 2.1.3. For convenience of the reader, we repeat Figure 6, ﬁxing notation for vertices
and weights around the star/triangle.
Z-invariance imposes strong relations on the partition functions ofGY and G∆. They are more
easily expressed using the bijection of Section 6.1: instead of considering the rooted spanning
forest partition functions of GY and G∆, we take the spanning tree partition functions of Gr
Y
and Gr
∆.
54
ρ(θ1)
ρ(θ2)
ρ(K−θ1)
ρ(K−θ3)
m2(x0)
ρ(K−θ2)¯θ3
¯θ1
¯θ2
ρ(θ3)
π
2− ¯θ2
π
2− ¯θ1
π
2− ¯θ3
x1
x3
x1
x0
x3
x2 x2
m′ 2(x1) m′ 2(x2)
m′ 2(x3)m2(x3)
m2(x1) m2(x2)
Figure 12: Star-triangle transformation and notation. If an isoradial graph GY (left) has a
star, i.e., a vertexx0 of degree 3, it can be transformed into a new isoradial graph G∆ (right)
having a triangle connecting the three neighbors x1,x 2,x 3 ofx0, by shifting around the three
rhombi of the underlying rhombus graph G⋄, and vice-versa.
Let G′ be the graph obtained from Gr
Y by removing the vertex x0, the edges xix0, xir,
i∈{ 1, 2, 3} and x0r. Note that G′ is also obtained from Gr
∆ by removing the edges xir and
xixi+1 (in cyclic notations), i∈{ 1, 2, 3}.
Denote by~T(G′) the set of edge-conﬁgurations of G′, which can be extended to spanning trees
on Gr
∆ and Gr
Y. For ~T∈~T(G′), let Z(GY|~T) (resp. Z(G∆|~T)) be the restricted spanning tree
partition function of Gr
Y (resp. Gr
∆) coinciding with~T outside the location of the star-triangle
transformation, i.e. the sum of the weights of the local conﬁgurations used to extend ~T to a
full spanning tree of the whole graph Gr
Y (resp. Gr
∆).
Deﬁnition 6.1. The rooted spanning forest model is Z-invariant, if the conductances as-
signed to edges and masses assigned to vertices are such that there exists a constant C, such
that for every ~T∈~T(G′), we have:
Z(GY|~T) = CZ(G∆|~T).
Remark 39. Since the probability of an event can be written as the ratio of the partition
function restricted to the event and the full partition function, the condition of Z-invariance
is equivalent to asking that this probability is not aﬀected by star-triangle transformations
performed away from the event. In particular, this suggests that formulas for probabilities
should have the locality property.
