---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-005-15-an-example
section_title: "An example"
section_number: 1.5
pages: 5-8
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
the content of Theorems 1.1, 1.2 and 1.4. The example shows that the proof of Theorem 1.1 and the
WKB expansion of Theorem 1.4 is algorithmic, despite the use of diﬀerential Galois theory. Consider the
q-holonomic sequence fn(q) ∈ Z[q] whose ﬁrst few terms are given by:
f0 = 1
f1 = 2 −q2
f2 = 3 + q − 2q3 − 2q4 +q7
f3 = 4 + 2 q + 2q2 − 3q4 − 4q5 − 4q6 −q7 + 2q9 + 2q10 + 2q11 −q15
f4 = 5 + 3 q + 4q2 + 3q3 +q4 − 4q5 − 6q6 − 8q7 − 8q8 − 4q9 − 2q10 + 3q11 + 4q12 + 7q13 + 5q14
+4q15 +q16 − 2q18 − 2q19 − 2q20 − 2q21 +q26
f5 = 6 + 4 q + 6q2 + 6q3 + 6q4 + 2q5 − 3q6 − 8q7 − 12q8 − 15q9 − 16q10 − 11q11 − 8q12 + 5q14
+12q15 + 14q16 + 16q17 + 12q18 + 10q19 + 4q20 −q21 − 4q22 − 7q23 − 8q24 − 8q25 − 5q26 − 4q27
−q28 + 2q30 + 2q31 + 2q32 + 2q33 + 2q34 −q40
f6 = 7 + 5 q + 8q2 + 9q3 + 11q4 + 9q5 + 7q6 − 2q7 − 7q8 − 15q9 − 22q10 − 28q11 − 30q12 − 26q13
−22q14 − 11q15 − 2q16 + 13q17 + 21q18 + 33q19 + 34q20 + 36q21 + 30q22 + 25q23 + 11q24 + 3q25
−8q26 − 17q27 − 22q28 − 24q29 − 24q30 − 20q31 − 14q32 − 10q33 −q34 + 2q35 + 7q36 + 8q37
+11q38 + 9q39 + 8q40 + 5q41 + 4q42 +q43 − 2q45 − 2q46 − 2q47 − 2q48 − 2q49 − 2q50 +q57
The general term of the sequence f is given by:
(11) fn(q) =
n∑
k=0
(q)n+k
(q)n−k(q)k
where the q-factorial is deﬁned by
(q)n =
n∏
k=1
(1 −qk), (q)0 = 1.
The above expression implies via the Wilf-Zeilberger theor em that f is q-holonomic; see [ WZ92]. The qzeil.m
implementation of the Wilf-Zeilberger proof developed by [ PR97, PR] gives that f is annihilated by the following
operator:
Pf = ( −1 +Mq 2)(−1 +Mq +M 2q2)L2 + (−2 +Mq +Mq 2 + 2M 2q2 +M 2q3 + 2M 2q4 − 2M 3q4 −
2M 3q5 −M 4q5 −M 4q6 −M 4q7 +M 5q7 +M 5q8 +M 6q9)L + 1 −Mq 2 −M 2q4.
6 STA VROS GAROUF ALIDIS
The 2-dimensional Newton polytope N2(Pf ) and the Newton polygon N (Pf ) are given by:
Pf is a second order regular-singular q-diﬀerence operator. Its Newton polygon N (Pf ) has only one slope 0 with
multiplicity 2. The edge polynomial of the 0-slope is cyclot omic (L − 1)2 with two equal roots (i.e., eigenvalues) 1
and 1. The degree δn and the leading term lt n of fn(q) are given by δn = 0 and lt n =n + 1 for all n.
The characteristic curve ch f (discussed in Section 4) is reducible given by the zeros ( L,M ) ∈ (C∗)2 of the
polynomial
(−1 +M +M 2)(−1 + 2L −L2 +L2M − 3LM 2 +LM 3 +LM 4) = 0
The tropical.lib program of [ Mar] computes the vertices of the tropical curve Tf are:
(−1, −2), (3, −2), (0, −3/2), (1, −3/2), (0, −1)
The next ﬁgure is a drawing of the tropical curve Tf and its multiplicities, where edges not labeled have multip licity
1.
2
22
2
2
The Newton subdivision of the Newton polytope N2(Pf ) is:
To illustrate Theorem 1.1, observe that fn(q) is a sequence of Laurent polynomials. The minimum (resp., m axi-
mum) degree δn (resp., ˆδn) of fn(q) with respect to q is given by:
δn = 0, ˆδn = n(3n + 1)
2
The coeﬃcient lt n (resp.,ˆltn) of qδn (resp., q
ˆδn ) in fn(q) is given by:
ltn =n + 1, ˆltn = (−1)n
ltn and ˆltn are holonomic sequences that satisfy linear recursion rela tions with constant coeﬃcients.
THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL 7
To illustrate Theorem 1.4, observe that there is a single 0 slope of length 2 with edge po lynomial (L − 1)2 and
eigenvalue 1 with multiplicity 2. This is a resonant case. Th eorem 1.4 dictates that we we substitute the WKB ansatz
ˆfn+j (q) =
∞∑
k=0
(φk(q) + (n +j)ψk(q))q(n+j)k
in the recursion Pf ˆf = 0, collect terms with respect to M =qk and with respect to n and set them all equal to zero.
It follows that the vector ( ψk(q),φ k(q)) satisﬁes a sixth order linear recursion relation:
ψk = 1
(1 −qk)2
{
q3+kψ−6+kq2+k(1 +q)ψ−5+k +q1+k(
1 +q +q2)
ψ−4+k +q−2+k
(
2q3 + 2q4 −qk
)
ψ−3+k
−
(
−q4 −q2k−2 + 2qk +q1+k + 2q2+k +q−1+2k
)
ψ−2+k +
(
q2 +q2k−1 −qk −q1+k +q2k
)
ψ−1+k
}
φk = 1
(1 −qk)2
{
−q3+kφ−6+k −q2+k(1 +q)φ−5+k +q1+k(
1 +q +q2)
φ−4+k +q−2+k
(
2q3 + 2q4 −qk
)
φ−3+k
−
(
−q6 −q2k + 2q2+k +q3+k + 2q4+k +q1+2k)
φ−2+k
q2 +
(
q3 +q2k −q1+k −q2+k +q1+2k)
φ−1+k
q
+q3+k(
1 +qk)
ψ−6+k
(−1 +qk) + q2+k(1 +q)
(
1 +qk)
ψ−5+k
(−1 +qk) − q1+k(
1 +q +q2)(
1 +qk)
ψ−4+k
(−1 +qk)
− 2q−2+k(
q3 +q4 −qk +q3+k +q4+k)
ψ−3+k
(−1 +qk)
+q−2+k(
2q2 +q3 + 2q4 − 2q6 − 2qk + 2q1+k + 2q2+k +q3+k + 2q4+k)
ψ−2+k
(−1 +qk)
+q−1+k(
q +q2 − 2q3 − 2qk −q1+k +q2+k)
ψ−1+k
(−1 +qk)
}
with an arbitrary initial condition ( ψ0,φ 0) ∈ Q[[q]]2. Note that ψk the ﬁrst equation above is a recursion relation for
ψk and the second equation is a recursion for φk that also involves ψk′ for k′ < k. This is a general feature of the
WKB in the case of resonanse. It follows that our particular s olution ( 11) of the q-diﬀerence equation Pff = 0 has
the form:
(12) fn(q) =
∞∑
k=0
(φk(q) +nψk(q))qnk ∈ Q[[q]]
where (ψk,φ k) are deﬁned the above recursion with suitable initial condi tions. Note that Equation ( 12) implies that
the coeﬃcient cm,n =am +nbm ofqm infn(q) is a linear function of n forn ≥m. These values determine our initial
conditions by:
φ0(q) =
∞∑
m=0
amqm
and
ψ0(q) =
∞∑
m=0
bmqm
In fact, a direct computation shows that the ﬁrst 31 values of am for m = 0,..., 30 are given by:
1, −1, −4, −9, −19, −33, −59, −93, −150, −226, −342, −494, −721, −1011, −1425, −1960, −2695, −3633, −4903,
−6506, −8633, −11312, −14796, −19157, −24773, −31744, −40608, −51578, −65372, −82341, −103522
and the ﬁrst 31 values of bm for m = 0,..., 30 are given by:
1, 1, 2, 3, 5, 7, 11, 15, 22, 30, 42, 56, 77, 101, 135, 176, 231, 297, 385, 490, 627, 792, 1002, 1255, 1575,
1958, 2436, 3010, 3718, 4565, 5604
The reader may recognize (and also conﬁrm by an explicit comp utation) that
ψ0(q) = 1
(q;q)∞
=
∞∏
m=0
1
1 −qm
8 STA VROS GAROUF ALIDIS
An extra-credit problem is to give an explicit formula for th e power series φ0(q). Note ﬁnally that Equation ( 11)
implies that the specialization of fn(q) at q = 1 is given by:
fn(1) = 1
for all n, much like the case of the colored Jones polynomial of a knot, [GL05].
