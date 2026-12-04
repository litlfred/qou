---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-009-4-posets-and-p-partitions
section_title: "Posets and P-partitions"
section_number: 4
pages: 9-11
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
There exists a well-known theory of P-partitions, due to R. Stanley [10], which
describes decreasing colourings of partially ordered sets (see also [7]). Part of
this theory, namely its restriction to natural labellings, coincides exactly with
a special case of the theory developed here, namely its application to the order
polytope of the opposite of a poset. The theory of P-partitions does not include
any analog of Ehrhart polynomials.
This section describes this common special case, and some speciﬁc properties
ofq-Ehrhart series and q-Ehrhart polynomials for posets.
Let P be a ﬁnite poset. The order polytope QP of the poset P is a lattice
polytope in ZP (with coordinates zx forx∈P), deﬁned by the inequalities
0≤zx≤1 ∀x∈P,
zx≤zy if x≤y∈P.
9
The polytope QP has vertices in Z{0,1} and no interior lattice point [11].
Points in the dilated polytope nQP correspond to increasing colourings of
the elements of P by the integers in {0,...,n }.
In this section, the linear form λ will always be given by the sum of coordi-
nates. The Positivity condition is clearly satisﬁed by QP and this linear form.
One can also check that the Genericity condition holds, by using the known
description of the vertices and edges of the order polytopes [11]. The minimal
and maximal values of λ onQP are0 and the cardinality of P.
For short, one will denote EhrP andLP for theq-Ehrhart series and polyno-
mial of QP.
According to [10, §8], the q-Ehrhart series EhrP can be written
EhrP = WP
(1 −t)(1 −qt)... (1 −q#Pt), (25)
whereWP is a polynomial inq andt with nonnegative integer coeﬃcients. This
polynomial has a known combinatorial interpretation, using descents and major
indices, as a sum over all linear extensions of the poset P.
From the general existence of the q-Ehrhart polynomial for polytopes (the-
orem 2.1), one deduces
Proposition 4.1 There exists a polynomialLP, of degree#P, such thatLP([n]q)
is the weighted sum over increasing colourings of P by {0,...,n }, where the
weight is q to the power the sum of colours.
From theq-Ehrhart reciprocity (theorem 2.5), one obtains
Proposition 4.2 For every integer n≥, the polynomial (−1)#PLP([−n]q) is
the weighted sum over strictly increasing colourings of P by {1,...,n −1}, where
the weight is q to the power the sum of colours.
One can ﬁnd in [10, Prop. 10.4] a reciprocity formula for the q-Ehrhart
series, closely related to the previous proposition.
Figure 1: A poset P on6 vertices, minima at the bottom
Figure 2: Newton polytope of the numerator of LP
Based on experimental observations, one proposes the following conjecture,
illustrated in ﬁgure 2.
10
Conjecture 4.3 The Newton polytope of the numerator of the q-Ehrhart poly-
nomialLP has the following shape. It has an horizontal top edge, an horizontal
bottom edge and a diagonal right edge. Every element x of the poset P gives
rise to a segment on the left border with inverse slope given by the length of the
maximal chain of elements larger than x.
For the trivial poset with just one element, the Ehrhart polynomial is1+qx.
Example 4.4 LetP be the partial order on the set {a,b,c,d }, wherea is smaller
thanb,c,d . Then the Ehrhart polynomial LP isqx +1 times
(q2x +q +1)(Φ3Φ4 +q(2q4 +4q2 +q +2)x +q2(q4 −q3 +3q2 −q +1)x2)
Φ2Φ3Φ4
,
(26)
whereΦi is the cyclotomic polynomial of order i in the variable q.
For the opposite poset, one ﬁnds instead
(qx +1)(q2x +q +1)(Φ3q4x2 + (2q4 +2q3 +3q +2)q2x +Φ4Φ3)
Φ2Φ3Φ4
. (27)
