---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-000-1-q-ehrhart-series
section_title: "q-Ehrhart series"
section_number: 1
pages: 2-4
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
proves the existence of the q-Ehrhart polynomial and obtains the reciprocity
theorem. In section 3, various general properties of q-Ehrhart series and poly-
nomials are described. In section 4, the special case of order polytopes and the
relationship with P-partitions are considered. Section 5 deals with the special
case of empty polytopes.
Thanks to Mich` ele Vergne for her very pertinent comments.
1 q-Ehrhart series
In this section, one introduces the q-Ehrhart series, which is a generating series
for some weighted sums over dilatations of a polytope, and describes this series
as a rational function.
This section should not be considered as completely original: similar series
have been considered in many places, including [2, 3]. It is therefore essentially
a brief account in our own notations of more or less classical material, adapted
to a speciﬁc context.
Let M be a lattice, let Q be a lattice polytope in M and let λ∈M∗ be a
linear form.
One will always assume that the pair(Q,λ ) satisﬁes the following conditions:
Positivity For every vertexx ofQ,λ(x)≥0.
Genericity For every edgex—y ofQ,λ(x)⁄=λ(y).
2
Letq be a variable. Let us deﬁne the weighted sum over lattice points
Wλ(Q,q ) =
∑
x∈Q
qλ(x), (2)
and the q-Ehrhart series
EhrQ,λ(t,q ) =
∑
n≥0
Wλ(nQ,q )tn, (3)
wherenQ is the dilatation of Q by a factor n.
When q = 1, the weighted sum becomes the number of lattice points and
theq-Ehrhart series becomes the classical Ehrhart series.
Proposition 1.1 Theq-Ehrhart series EhrQ,λ is a rational function in t and
q. Its denominator is a product without multiplicities of factors 1−tqj for some
integers j with 0≤ j≤ maxQ(λ). The factor with index j can appear only if
there is a vertex v ofq such that λ(v) =j.
The proof will be as follows. The ﬁrst step is to deﬁne a special triangulation
of Q, depending on λ. Then the q-Ehrhart series of Q is an alternating sum
of q-Ehrhart series of simplices of the special triangulation. The last step is
to prove that the q-Ehrhart series of every simplex of the chosen triangulation
has the expected properties of Ehr Q,λ. This implies the proposition, as these
properties are stable by linear combinations.
It is well-known, see for example [1, Theorem 3.1], that every polytope can be
triangulated using no new vertices. One will need here a special triangulation,
which depends on the linear form λ.
Remark that the Genericity condition implies that every faceF ofQ contains
a unique vertex where λ is minimal. Let us call it the minimal vertex of F.
Proposition 1.2 There exists a unique triangulation of Q with vertices the
vertices of Q, such that every simplex contained in a face F of Q contains the
minimal vertex of F.
In this triangulation, for every edge x—y of every simplex, λ(x)⁄=λ(y).
Proof. By induction on the dimension of Q.
The statement is clear if the dimension is 0.
Assume that the dimension is at least 1. Let x0 be the minimal vertex of Q.
By induction, there exists a triangulation of every facetF ofQ not containing
x0, with the stated properties.
If two facets F and F′ of Q share a face G, then the restrictions of their
triangulations give two triangulations ofG, both with the stated properties. By
uniqueness, they must be the same.
Hence there exists a triangulation of the union of all facets of Q not con-
tainingx0. One can deﬁne a triangulation of Q by addingx0 to every simplex.
Conversely, this is the unique triangulation with the stated properties. In-
deed, any maximal simplex of such a triangulation must contain the vertex x0,
hence the triangulation must be induced by triangulations of faces not contain-
ing x0. By restriction, these triangulations must have the stated properties.
Uniqueness follows.
3
The second property of this triangulation follows from its inductive construc-
tion. Indeed, the value of λ at x0 is strictly less than the value of λ at every
other vertex of Q.
By the principle of inclusion-exclusion, one can then write the q-Ehrhart
series of Q as an alternating sum of q-Ehrhart series of all simplices of the
special triangulation. Let us now describe these summands.
Proposition 1.3 LetS be a lattice simplex, such that for every pair of distinct
verticesx,y ofS, one has λ(x)⁄=λ(y). Then the q-Ehrhart series EhrQ,λ is a
rational function in t andq whose denominator is the product of 1 −tqj for all
integersj =λ(v) wherev is a vertex ofS. The integers j satisfy0≤j≤ maxS(λ).
Proof. This is a special case of a classical result, see for instance [1, Theorem
3.5].
Consider the coneC over the simplex {1}×S, in the product space Z×M. The
generating rays ofC are exactly the vectors (1,v ) for verticesv ofS. According
to the cited theorem, the poles of the generating series for C, which is also the
q-Ehrhart series for S, are given by a factor 1 −tqλ(v) for every vertex v ofS.
By the hypothesis, all these poles are distinct. By the Positivity condition, the
exponents of q are positive.
From all this, one immediately obtains the statement of proposition 1.1.
Proposition 1.4 The factor 1 −qminQ(λ)t and the factor 1 −qmaxQ(λ)t are
always present in the denominator of EhrQ,λ.
Proof. Let m be maxQ(λ). Then for every n≥0, there is exactly one term
qnm in the weighted sum Wλ(nQ,q ), corresponding to the unique maximal
vertex ofnQ.
On the other hand, let𝓁 be the maximalj such that1−qjt is a pole of EhrQ,λ.
In the Taylor expansion of this fraction, the coeﬃcient of tn is a polynomial in
q with degree at most n𝓁 +k, for some k≥0 which does not depend on n. It
follows that𝓁≥m.
By proposition 1.1, it is already known that 𝓁≤m. Therefore 𝓁 =m and
the result follows for the pole 1 −qmt.
The proof for the minimal case is similar.
Remark 1.5 The value of theq-Ehrhart series att =0 is1, because the unique
point in 0Q is {0}.
Remark 1.6 Contrary to classical Ehrhart series, the numerator does not al-
ways have only positive coeﬃcients, see example 1.9 below.
