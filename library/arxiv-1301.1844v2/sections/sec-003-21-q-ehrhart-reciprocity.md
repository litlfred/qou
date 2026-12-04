---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-003-21-q-ehrhart-reciprocity
section_title: "q-Ehrhart reciprocity"
section_number: 2.1
pages: 6-7
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
IfQ is a polytope, let us denote by Int (Q) the interior of Q.
Let
Wλ(Int(nQ),q ) =
∑
x∈Int(nQ)
qλ(x) (11)
be the weighted sum over interior lattice points in nQ.
LetLQ,λ be the q-Ehrhart polynomial of (Q,λ ).
The following theorem is a q-analogue of Ehrhart reciprocity.
Theorem 2.5 For every integer n∈ Z>0, one has
LQ,λ([−n]q) = (−1)dWλ(Int(nQ),1/q ), (12)
whered is the dimension of Q.
6
Proof. By Stanley’s reciprocity theorem for rational cones [1, Theorem 4.3],
applied to the cone over the polytope Q and with variables specialised to t and
appropriate powers of q, one obtains
EhrQ,λ(1/t,1/q ) = (−1)d+1 EhrInt(Q),λ(t,q ), (13)
where
EhrInt(Q),λ(t,q ) =
∑
n≥1
Wλ(Int(nQ),q )tn. (14)
By deﬁnition of the q-Ehrhart series, one has
EhrQ,λ(1/t,1/q ) =
∑
n≤0
LQ,λ([−n]1/q)tn.
By lemma 2.6 below, this is the same as
−
∑
n≥1
LQ,λ([−n]1/q)tn. (15)
From this, one deduces that
∑
n≥1
Wλ(Int(nQ),q )tn = (−1)d∑
n≥1
LQ,λ([−n]1/q)tn, (16)
which is equivalent to the statement of the proposition.
Lemma 2.6 LetP be a polynomial in x with coeﬃcients in Q(q). Then
F+ =
∑
n≥0
P([n]q)tn and F− =
∑
n<0
P([n]q)tn
are rational functions in t,q andF+ +F− =0.
Proof. Every such polynomial can be written as a ﬁnite sum
∑
j
cj(1 +qx −x)j,
for some coeﬃcients cj in Q(x).
By linearity, it in enough to prove the lemma for the polynomial(1+qx−x)j.
In this case, using (10), one ﬁnds that F+ =1/(1 −qjt) andF− =q−jt−1/(1 −
q−jt−1). The statement is readily checked.
