---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-011-42-volume
section_title: "Volume"
section_number: 4.2
pages: 12-13
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
Remark 4.6 Let us note that the order polytope QP for the opposite P of a
posetP is the reversal of the order polytope Qp, as deﬁned in section 3.2.
Therefore, by proposition (3.2), one has
EhrP = EhrP(tq#P,1/q ). (30)
Let [n
m
]
q
(31)
denote the q-binomial coeﬃcients.
Lemma 4.7 Letd be a nonnegative integer. Then
1
∏d
j=01 −qjt
=
∑
n≥0
[d +n
n
]
q
tn. (32)
The coeﬃcient of tn is the value of the polynomial
d∏
j=1
[j]q +qjx
[j]q
(33)
at the q-integer [n]q.
Proof. The ﬁrst equation is classical and can be proved by an easy induction
ond, using the deﬁnition of the q-binomial coeﬃcients. The second statement
is then clear.
Lemma 4.8 Letf be a polynomial in Q(q)[x] of degree d. Let g be the poly-
nomialf(1 +qx). Then g([n]q) = f([n +1]q) for every integer n. The leading
coeﬃcient ofg isqd times the leading coeﬃcient of f.
Proof. Obvious.
Let
[n]!q = [1]q[2]q··· [n]q
be the q-factorial of n.
Deﬁnition 1 The q-volume of a poset P is the leading coeﬃcient of the q-
Ehrhart polynomial LP times the q-factorial of #P.
For example, for the partial order on {a,b,c,d } with a≤ b,c,d , the q-
volume is
q5(q +1)(q4 −q3 +3q2 −q +1), (34)
and for opposite poset, it is given by
q7(q +1)(q2 +q +1). (35)
12
Proposition 4.9 The q-volume of P is equal to q(
#P+1
2 ) times the value at
t = 1 and q = 1/q of the numerator of the q-Ehrhart series of the opposite
posetP.
Proof. Let us write
EhrP =
∑#P
k=0hktk
∏#P
j=01 −qjt
, (36)
for some coeﬃcients hk in Q[q].
According to (30), the value at t =1 of the numerator of EhrP(q =1/q) is
also the value at t =1 of the numerator of EhrP(tq−#P). This is given by
#P∑
k=0
hkq−k#P.
By lemma 4.7 and lemma 4.8 applied to (36), the leading coeﬃcient of the
polynomialLP is given by
( #P∑
k=0
hkq−k#P
) #P∏
j=1
qj
[j]q
=
( #P∑
k=0
hkq−k#P
)
q(
#P+1
2 )
[#P]!q
. (37)
Comparing with the previous formula and using the deﬁnition of the q-volume
concludes the proof.
