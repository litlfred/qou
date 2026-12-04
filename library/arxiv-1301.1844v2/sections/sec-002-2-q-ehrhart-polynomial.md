---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-002-2-q-ehrhart-polynomial
section_title: "q-Ehrhart polynomial"
section_number: 2
pages: 5-6
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
In this section, one proves the existence of the q-Ehrhart polynomial, and ob-
tains a q-analog of Ehrhart reciprocity.
Let [n]q be the q-integer
[n]q = qn −1
q −1 .
LetQ be a lattice polytope and λ be a linear form that satisfy the Positivity
and Genericity conditions.
Let us write m for maxQ(λ).
Theorem 2.1 There exists a polynomial LQ,λ∈ Q(q)[x] such that
∀n∈ Z≥0 LQ,λ([n]q) =Wλ(nQ,q ). (8)
The degree of LQ,λ is m. The coeﬃcients of LQ,λ have poles only at roots of
unity of order less than m.
Proof. Consider the q-Ehrhart series EhrQ,λ. By Proposition 1.1, it can be
written as a sum m∑
j=0
cj
1
1 −qjt, (9)
for some coeﬃcientscj in Q(q). Expanding one of the simple fractions, one gets
1
1 −qjt =
∑
n≥0
qnjtn.
Because
(1 +qx −x) |x=[n]q =qn, (10)
5
the value of the polynomial (1 +qx −x)j at the q-integer [n]q is given by qnj.
Deﬁne the polynomial LQ,λ(x) by
m∑
j=0
cj(1 +qx −x)j.
It follows that the value LQ,λ([n]q) is exactly the coeﬃcient of tn in the q-
Ehrhart series EhrQ,λ. This is the expected property.
The statement about the degree ofLQ,λ(x) is clear from the previous formula
and proposition 1.4.
The polynomial LQ,λ(x) can therefore be recovered by interpolation at the
q-integers between [0]q and [m]q. The stated property of poles of its coeﬃcients
follows.
Remark 2.2 Contrary to the case of classical Ehrhart polynomials, whose de-
gree is bounded by the ambient dimension, the degree here is the maximal value
of the linear form on the polytope, and can be arbitrary large in any ﬁxed di-
mension.
Remark 2.3 Obviously, letting q =1 in the q-Ehrhart polynomial recovers the
classical Ehrhart polynomial.
Example 2.4 Consider the four polytopes of examples 1.7, 1.8,1.9 and 1.10.
Theirq-Ehrhart polynomials are
qx +1,
(qx +1)(q2x +q +1)
q +1 ,
(qx +1)2(q2x −qx +q +1)
q +1 ,
(qx +1)(q(q −1)x2 +2qx +1).
The reader can check the values at x = 0,1 and the reduction to the classical
Ehrhart polynomial at q =1. All four examples being empty lattice polytopes,
the values at [−1]q vanish.
