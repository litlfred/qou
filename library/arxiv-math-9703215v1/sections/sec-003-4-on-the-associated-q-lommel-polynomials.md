---
doc_id: arxiv-math-9703215v1
doc_title: "arXiv:math/9703215v1 [math.CA] 3 Mar 1997"
section_id: sec-003-4-on-the-associated-q-lommel-polynomials
section_title: "On the associated q-Lommel polynomials."
section_number: 4
pages: 8-17
source_pdf: math-9703215.pdf
source_sha256: 9bb4ca7a68f52ea4
toc_source: inferred
---
The Bessel function Jν (z) satisﬁes the three term recurrence relation
Jν+1(z) = 2ν
z Jν (z) − Jν−1(z). (4.1)
Preprint 9
If we iterate relation (4.1), we can express Jν+m(z), with m ∈ Z+, in terms of Jν (z) and
Jν−1(z), with coeﬃcients that are polynomials in 1
z . Indeed we have
Jν+m(z) = Rm,ν (z)Jν (z) − Rm−1,ν +1(z)Jν−1(z), (4.2)
where Rm,ν (z) are the Lommel polynomials, see Watson [11, §9.6]. These polynomials
satisfy the three term recurrence relation, cf. [11, 9.63(2 )]
Rm+1,ν (z) = 2(ν + m)
z Rm,ν (z) − Rm−1,ν (z), (4.3)
with R0,ν (z) = 1 and R1,ν (z) = 2ν
z . Usually a related set of polynomials, the so-called
modiﬁed Lommel polynomials, is deﬁned by
hm,ν (z) = Rm,ν
(1
z
)
.
It is clear that hm,ν (z) is a polynomial in z of degree m, which satisﬁes the three term
recurrence relation
hm+1,ν (z) = 2 z(ν + m)hm,ν (z) − hm−1,ν (z).
By Favard’s theorem, the modiﬁed Lommel polynomials are ort hogonal with respect to
a positive measure. The orthogonality measure is a discrete measure with weights at 1
jνn
,
where jν
n are the zeros of the Bessel function Jν (z).
The asymptotic behaviour of the Lommel polynomials Rm,ν is related to the Bessel
function by Hurwitz’s formula, cf. [11, 9.65(1)]
(
1
2 z
)ν+m
Rm,ν +1(z)
Γ( ν + m + 1)
m→∞− → Jν (z). (4.4)
In the next subsections we will derive and investigate two di ﬀerent q-analogues of the
Lommel polynomials. The ﬁrst type follows from the recurren ce relation (2.13). The
second type is a result of the diﬀerence-recurrence relation (2.14).
4.1 q-Lommel polynomials associated with (2.13)
In this subsection we determine q-analogues of the Lommel polynomials arising from the
recurrence relation (2.13). We will present an explicit for mula, a generating function
and an analogue of Hurwitz’s formula (4.4). In order to deriv e q-analogues of the results
mentioned in the previous section, we introduce a second Hah n-Exton q-Bessel function.
Deﬁne
Jν(x; q) = eiνπ q− 1
2 ν J−ν (xq− 1
2 ν ; q), (4.5)
= eiνπ (q−ν+1; q)∞
(q; q)∞
x−ν q
1
2 ν(ν−1)
∞∑
k=0
(−1)kq
1
2 k(k+1)x2kq−νk
(q−ν+1; q)k(q; q)k
10 Preprint
Relations (2.10) and (2.11) give us, also in combination wit h the deﬁnition (4.5) above,
the next formulas:
Jν (xq
1
2 ; q) = q
1
2 ν Jν (x; q) + xq
1
2 Jν+1(xq
1
2 ; q), (4.6)
Jν (xq
1
2 ; q) = q
1
2 ν Jν (x; q) + xq
1
2 Jν+1(xq
1
2 ; q), (4.7)
Jν (xq
1
2 ; q) = q− 1
2 ν Jν (x; q) − xq− 1
2 ν Jν−1(x; q), (4.8)
Jν (xq
1
2 ; q) = q− 1
2 ν Jν (x; q) − xq− 1
2 ν Jν−1(x; q). (4.9)
Furthermore, Jν (x; q2) also satisﬁes the relations (2.12) and (2.13), i.e.
{
x + 1 − qν
x
}
Jν (x; q) = Jν−1(x; q) + Jν+1(x; q), (4.10)
Jν (xq; q) + q− 1
2 ν
(
x2q − 1 − qν
)
Jν (xq
1
2 ; q) + Jν (x; q) = 0 . (4.11)
This follows by combining relations (4.7) and (4.9).
Next, we will give two q-analogues of (4.2):
Proposition 4.1. The functions Jν (x; q) and Jν(x; q) satisfy the (same) recurrence
relations
Jν+m(x; q) = Rm,ν (x; q)Jν (x; q) − Rm−1,ν +1(x; q)Jν−1(x; q), (4.12)
Jν+m(x; q) = Rm,ν (x; q)Jν (x; q) − Rm−1,ν +1(x; q)Jν−1(x; q). (4.13)
Proof: We will give the proof for Jν (x; q). We can iterate the recurrence relation
(2.13) to get an expression of the form
Jν+m(x; q) = Rm,ν (x; q)Jν (x; q) − Sm,ν (x; q)Jν−1(x; q).
Next consider Jν+m+1(x; q). It satisﬁes the relations
Jν+m+1(x; q) = Rm+1,ν (x; q)Jν (x; q) − Sm+1,ν (x; q)Jν−1(x; q)
= Rm,ν +1(x; q)Jν+1(x; q) − Sm,ν +1(x; q)Jν (x; q)
=
[
Rm,ν +1(x; q)
{
x + 1 − qν
x
}
− Sm,ν +1(x; q)
]
Jν (x; q) − Rm,ν +1(x; q)Jν−1(x; q).
Hence Sm,ν (x; q) = Rm−1,ν +1(x; q) and the proof is completed. Since Jν (x; q) and Jν (x; q)
satisfy the same recurrence relation (compare (2.13) and (4 .10)), it is obvious that (4.13)
will also hold. ✷
Another consequence of the proof is the recurrence relation
Rm+1,ν (x; q) =
{
x + 1 − qν
x
}
Rm,ν +1(x; q) − Rm−1,ν +2(x; q). (4.14)
Preprint 11
Since (4.12) and (4.13) are q-analogues of (4.2), the functions Rm,ν are q-analogues
of the Lommel polynomials. Later, when an explicit formula i s derived, this will become
clearer.
Lemma 4.2. For non-integral ν the function Rm,ν can be expressed as
Rm,ν (x; q) = xe−iπν q− 1
2 ν(ν−1)(q; q)∞(q; q)∞
(qν ; q)∞(q−ν+1; q)∞
× (4.15)
× {Jν−1(x; q)Jν+m(x; q) − Jν+m(x; q)Jν−1(x; q)} .
Proof. Multiply the recurrence relations (4.12) and (4.13) with re spectively Jν−1(x; q)
and Jν−1(x; q) and subtract the resulting formulas to obtain
Rm,ν (x; q) =
{ Jν+m(x; q)Jν−1(x; q) − Jν+m(x; q)Jν−1(x; q)
Jν−1(x; q)Jν (x; q) − Jν (x; q)Jν−1(x; q)
}
.
Using (4.8) and (4.9) we rewrite the denominator of this expr ession as
Jν−1(x; q)Jν (x; q) − Jν (x; q)Jν−1(x; q)
= Jν (x; q)
[ 1
x Jν (x; q) − 1
x q
1
2 ν Jν (xq
1
2 ; q)
]
− Jν (x; q)
[ 1
xJν (x; q) − 1
x q
1
2 ν Jν(xq
1
2 ; q)
]
= q
1
2 ν
x
{
Jν (x; q)Jν (xq
1
2 ; q) − Jν (x; q)Jν (xq
1
2 ; q)
}
.
The term in braces is a Wronskian type formula, which has been evaluated by
R.F. Swarttouw [9, (4.3.8)]. Explicitly,
Jν (x; q)Jν (xq
1
2 ; q) − Jν (x; q)Jν (xq
1
2 ; q) = q
1
2 ν(ν−2)eiνπ (qν ; q)∞(q−ν+1; q)∞
(q; q)∞(q; q)∞
, (4.16)
which is non-zero for non-integral values of ν. Now the lemma follows easily. ✷
Remark: The case ν = n ∈ Z requires a closer investigation, since (4.16) equals zero
if ν ∈ Z. However, for n ∈ Z we have the relation, cf. [9, (3.2.12)]
Jn(x; q) = ( −1)nq− 1
2 nJ−n(xq− 1
2 n; q) = Jn(x; q), (4.17)
so that the numerator in (4.15) will also become zero for n ∈ Z. Now we can apply
l’Hˆ opital’s rule to (4.15) to show that the formula still ma kes sense for ν ∈ Z. However,
it will be easier to show that Rm,n (x; q) is the analytic continuation of Rm,ν (x; q), when
we have the explicit representation for the Rm,ν (x; q). Until (4.23) we assume that ν is
non-integral, but it is easily veriﬁed by analytic continua tion that the results obtained in
between are valid for integer ν as well.
Relation (4.15) gives rise to a three term recurrence relati on for the q-Lommel poly-
nomials:
12 Preprint
Proposition 4.3. The function Rm,ν (x; q) satisﬁes the recurrence relation
{
x2 + 1 − qν+m
}
Rm,ν (x; q) = x {Rm−1,ν (x; q) + Rm+1,ν (x; q)} . (4.18)
with R0,ν (x; q) = 1 and R1,ν (x; q) = x + 1−qν
x .
Proof: R0,ν (x; q) and R1,ν (x; q) follow immediately from (4.13) and (4.10). In order
to shorten the notation we introduce
Cν (x; q) = xe−iνπ q− 1
2 ν(ν−1)(q; q)∞(q; q)∞
(qν ; q)∞(q−ν+1; q)∞
. (4.19)
Now, starting with the lefthand side of (4.15), with m replaced by m + 1, we ﬁnd with the
recurrence relations (2.13) and (4.10), with ν replaced by ν + m
Rm+1,ν (x; q) = Cν (x; q) {Jν−1(x; q)Jν+m+1(x; q) − Jν+m+1(x; q)Jν−1(x; q)}
= Cν (x; q)
{
Jν−1(x; q)
[{
x + 1 − qν+m
x
}
Jν+m(x; q) − Jν+m−1(x; q)
]
+
− J ν−1(x; q)
[{
x + 1 − qν+m
x
}
Jν+m(x; q) − Jν+m−1(x; q)
]}
=
{
x + 1 − qν+m
x
}
Rm,ν (x; q) − Rm−1,ν (x; q)
which proves the proposition. ✷
From Proposition 4.3 it is easy to see that the function Rm,ν is not a polynomial, but
a function of the form
Rm,ν (x; q) =
m∑
n=−m
cnxn.
So Rm,ν is in fact a Laurent polynomial. This suggests the introduct ion of the function
pm(x; q) = xmRm,ν (x; q). From (4.18) it follows that pm(x; q) satisﬁes the three term
recurrence relation
(
x2 + 1 − qν+m
)
pm(x; q) = pm+1(x; q) + x2pm−1(x; q), (4.20)
p0(x; q) = 1 and p1(x; q) = x2 + (1 − qν ) .
It follows from (4.20) that pm is actually a polynomial of degree m in x2. The polynomial
pm does not satisfy the conditions of Favard’s theorem, cf. [10 , II.3.2], so that it is not
orthogonal with respect to a positive measure. However, pm(x; q) possesses nice properties,
which are q-analogues of the well-known properties of the Lommel polyn omials.
First we will derive a generating function for the q-Lommel polynomials. Multiply
(4.20) with tm+1 and sum from m = 1 to ∞. When we introduce the generating function
G(x, t ) =
∞∑
m=0
tmpm(x; q),
Preprint 13
we ﬁnd
x2t (G(x, t ) − 1) + t (G(x, t ) − 1) − qν t (G(x, qt ) − 1)
= G(x, t ) − 1 − t
(
x2 + 1 − qν
)
+ x2t2G(x, t ),
which simpliﬁes to
G(x, t ) = 1 − qν tG(x, qt )
(1 − t)(1 − x2t) . (4.21)
When we iterate relation (4.21) and make use of the fact that G(x, 0) = 1, we have
G(x, t ) =
∞∑
j=0
qjν q
1
2 j(j−1)(−t)j
(t; q)j+1(x2t; q)j+1
.
This expression is valid for t ⁄= q−p, x 2t ⁄= q−p, p ∈ Z+. So we have the following generat-
ing function for the function Rm,ν (x; q):
∞∑
m=0
(xt)mRm,ν (x; q) =
∞∑
j=0
qjν q
1
2 j(j−1)(−t)j
(t; q)j+1(tx2; q)j+1
(4.22)
= 1
(1 − t)(1 − x2t) 2φ 2
(
q, 0
qt, qtx 2
⏐⏐⏐⏐⏐q; tqν
)
.
The generating function (4.22) gives rise to an explicit exp ression of Rm,ν (x; q). Use
the q-binomial theorem [3, (1.3.2)] twice to obtain
1
(t; q)j+1
= (tqj+1; q)∞
(t; q)∞
= 1φ 0
(
qj+1
−
⏐⏐⏐⏐⏐q; t
)
, |t| < 1,
1
(tx2; q)j+1
= 1φ 0
(
qj+1
−
⏐⏐⏐⏐⏐q; tx2
)
,
⏐⏐⏐tx2
⏐⏐⏐ < 1.
This yields
∞∑
m=0
(xt)mRm,ν (x; q) =
∞∑
j,k,n =0
qjν q
1
2 j(j−1)(−1)j(qj+1; q)k(qj+1; q)n
(q; q)k(q; q)n
x2ntj+k+n.
Equating powers of t yields
xmRm,ν (x; q) =
m∑
n=0
x2n
(q; q)n
m−n∑
j=0
qjν q
1
2 j(j−1)(−1)j(qj+1; q)m−n−j(qj+1; q)n
(q; q)m−n−j
=
m∑
n=0
x2n
m−n∑
j=0
(qn−m; q)j (qn+1; q)j
(q; q)j(q; q)j
qjν qj(m−n)
=
m∑
n=0
x2n2φ 1
(
qn−m, q n+1
q
⏐⏐⏐⏐⏐q; qν+m−n
)
.
14 Preprint
This expression for Rm,ν (x; q) shows the analytic dependence on qν , cf. the remark follow-
ing Lemma 4.2. Finally, using Heine’s transformation formu la, cf. [3, (1.4.1)], we obtain
the explicit representation
Rm,ν (x; q) =
m∑
n=0
x2n−m (qn+1; q)∞(qν ; q)∞
(q; q)∞(qν+m−n; q)∞
2φ 1
(
q−n, q ν+m−n
qν
⏐⏐⏐⏐⏐q; qn+1
)
. (4.23)
The explicit expression (4.23) can also be obtained from (4. 15) in combination with the
explicit series representations (4.5) and (2.4). In this ca se a formula [9, (6.4.4)] for the
product of two Hahn-Exton q-Bessel functions has to be used.
Formally we can obtain a q-analogue of Hurwitz’s formula (4.4) by taking termwise
limits in the explicit representation (4.23). This gives
xmRm,ν (x; q) m→∞− → (qν ; q)∞
(q; q)∞
∞∑
n=0
x2n(qn+1; q)∞2φ 1
(
q−n, 0
qν
⏐⏐⏐⏐⏐q; qn+1
)
= (qν+1; q)∞
∞∑
k=0
qk
(qν ; q)k(q; q)k
∞∑
n=k
(q−n; q)k
(q; q)n
qnkx2n.
The inner sum equals
(−1)kq
1
2 k(k−1)x2k 1
(x2; q)∞
,
so that we formally obtain
xmRm,ν (x; q) m→∞− → (qν ; q)∞
(x2; q)∞
1φ 1
(
0
qν
⏐⏐⏐⏐⏐q; qx2
)
= (q; q)∞
(x2; q)∞
x1−ν Jν−1(x; q). (4.24)
4.2 q-Lommel polynomials associated with (2.14)
In this subsection we consider the q-analogues of the Lommel polynomials that arise from
the iteration of (2.14). Note that the shift in the argument i n (2.14) will present some
diﬃculty. As a consequence, there is no unique deﬁnition of t hese q-Lommel polynomials.
For a certain choice we show that the (modiﬁed) q-Lommel polynomials associated with
the Jackson q-Bessel function, see M.E.H. Ismail [4], are obtained in thi s context. These
polynomials are orthogonal as shown by M.E.H. Ismail [4, (4. 16)]. For a slightly diﬀerent
deﬁnition of the q-Lommel polynomials we present a Hurwitz-type formula, cf. (4.4).
We start with iterating (2.14).
Lemma 4.4. There exist unique constants ai(ν, m ) and bj(ν, m ) so that
Jν+m(xqm; q2) =
[m/ 2]∑
i=0
ai(ν, m )
xm−2i Jν (xqi; q2) +
[(m−1)/ 2]∑
j=0
bj(ν, m )
xm−1−2j Jν−1(xqj; q2),
Preprint 15
where [a] denotes the largest integer smaller than or equal to a.
Proof: The proof uses induction with respect to m. The case m = 0 is trivial and the
case m = 1 is just (2.14). For the induction step we use, cf. (2.14),
Jν+m+1(xqm+1; q2) = J(ν+m)+1(xqm · q; q2) (4.25)
= q−(ν+m+1) 1 − q2(ν+m)
xqm Jν+m(xqm; q2) − q−(ν+m+1)Jν+(m−1)(xq · qm−1; q2).
Use the induction hypothesis in the last two terms of (4.25) a nd shift summation param-
eters to prove the lemma. ✷
Actually this proof yields a recurrence relation for the con stants ai(ν, m +1). Explicitly,
ai(ν, m + 1) = q−(ν+1)q−2m(1 − q2(ν+m))ai(ν, m ) − q−ν+2(i−1−m)ai−1(ν, m − 1), (4.26)
with ai(ν, m ) = 0 for i < 0 or i > [m/ 2]. A similar result holds for the constants bj(ν, m ),
but these constants will be related to the ai(ν, m ) in due course, cf. Lemma 4.5. So we
do not present the recurrence relation for the bj(ν, m )’s.
Although Lemma 4.4 also holds with Jν replaced by Jν , cf. (4.5), this does not lead to
nice expressions as in the previous subsection due to the shi ft in the argument in Lemma
4.4.
Motivated by Lemma 4.4 and the recurrence relation (4.26) we deﬁne
rm,ν (x; q2) =
[m/ 2]∑
i=0
ai(ν, m )
xm−2i q−i(i+1), (4.27)
which is a polynomial of degree m in 1
x . The factor q−i(i+1) in (4.27) is chosen in such a
way that (4.26) yields a three term recurrence relation for t he rm,ν (x; q2). Explicitly
q2mrm+1,ν (x; q2) = q−(ν+1) 1 − q2(ν+m)
x rm,ν (x; q2) − q−(ν+2)rm−1,ν (x; q2), (4.28)
which follows from multiplying (4.26) by x−m−1+2iq−i(i+1) and summing from i = 0 to
[(m + 1)/ 2]. The begin values of the recurrence relation (4.28) are
r0,ν (x; q2) = 1 , r 1,ν (x; q2) = q−(ν+1)
(
1 − q2ν
)
x−1. (4.29)
In order to determine the constants ai(ν, m ) in (4.27) we introduce the polynomial
hm,ν (x; q2) = rm,ν
(
1
x ; q2
)
. The three term recurrence relation (4.26) with its begin va lues
(4.29) is rewritten as
q2mhm+1,ν (x; q2) = q−ν−1
(
1 − q2(ν+m)
)
xhm,ν (x; q2) − q−ν−2hm−1,ν (x; q2),
h0,ν (x; q2) = 1 and h1,ν (x; q2) = q−ν−1
(
1 − q2ν
)
x. (4.30)
16 Preprint
Let us recall the (modiﬁed) q-Lommel polynomials associated with the Jackson q-Bessel
function as presented by M.E.H. Ismail [4]. Deﬁne, cf. [4, (3 .6)],
˜hm,ν (x; q2) =
[m/ 2]∑
j=0
(2x)m−2j (−1)j(q2ν ; q2)m−j (q2; q2)m−j
(q2; q2)j(q2ν ; q2)j(q2; q2)m−2j
q2j(j+ν−1), (4.31)
then the set of polynomials ˜hm,ν (x; q2) satisﬁes the three term recurrence relation, cf. [4,
(1.22)],
˜hm+1,ν (x; q2) = 2 x
(
1 − q2(ν+m)
)
˜hm,ν (x; q2) − q2(m+ν−1)˜hm−1,ν (x; q2),
˜h0,ν (x; q2) = 1 and ˜h1,ν (x; q2) = 2 x
(
1 − q2ν
)
. (4.32)
A straightforward calculation shows that (4.30) and (4.32) are equivalent. It suﬃces to
take
hm,ν (x; q2) = q− 3
2 mν−m2 ˜hm,ν (q
ν
2 x/ 2; q2). (4.33)
From (4.33), (4.31) and (4.27) we obtain the explicit expres sion
ai(m, ν ) = q−m(m+ν)qi(3i+ν−1) (−1)i(q2ν ; q2)m−i(q2; q2)m−i
(q2; q2)i(q2ν ; q2)i(q2; q2)m−2i
. (4.34)
Now that we have determined the value of ai(ν, m ) we present its link to the constants
bj(ν, m ).
Lemma 4.5.
bj(ν, m + 1) = −q2j−m−ν−1aj(ν + 1, m ). (4.35)
Proof: Consider
Jν+m+1(xqm+1; q2) = J(ν+1)+m(xq · qm; q2) (4.36)
and apply Lemma 4.4 with ν replaced by ν + 1 to the right hand side of (4.36). In the
resulting sum involving the Hahn-Exton q-Bessel function of order ν + 1 we use (2.14).
Comparison of the coeﬃcients of x2i−mJν−1(xqi; q2) with the ones obtained by applying
Lemma 4.4 with m replaced by m + 1 to the left hand side of (4.36) proves the lemma. ✷
In the proof of Lemma 4.5 we can also compare the coeﬃcients of x2i−m−1Jν (xqi; q2)
and this results in
ai(ν, m + 1) = qi−m−ν−1
(
1 − q2ν
)
ai(ν + 1, m ) + q2i−m−1bi−1(ν + 1, m ). (4.37)
Using Lemma 4.5 and (4.27) we can rewrite (4.37) as
rm+1,ν (x; q2) = 1
x
(
1 − q2ν
)
q−( 1
2 m+ν+1)rm,ν +1(xq
1
2 ; q2) (4.38)
−q−(m+ν+3)rm−1,ν +2(xq; q2).
Preprint 17
Since we have identiﬁed rm,ν (x; q2) with q-analogues of Lommel polynomials associated
with Jackson’s q-Bessel functions, Hurwitz’s formula, cf. M.E.H. Ismail [4 , (3.10)], holds
for rm,ν (x; q2). We want to have a q-analogue of Hurwitz’s formula involving the Hahn-
Exton q-Bessel function and in order to do so we make use of the follow ing q-analogue of
the Lommel polynomial:
˜rm,ν (x; q) =
[m/ 2]∑
i=0
ai(m, ν )
xm−2i q−2i(i−1). (4.39)
From (4.26) we see that it satisﬁes the recurrence relation
˜rm+1,ν (x; q2) = x−1q−ν−1−2m
(
1 − q2(ν+m)
)
˜rm,ν (x; q2) − q1−ν−3m˜rm−1,ν (q−1x; q2). (4.40)
It follows from Favard’s theorem, cf. [10, II.3.2], that ˜ rm,ν
(
1
x ; q2
)
does not yield a set of
orthogonal polynomials. However, from (4.34) and (4.39) we get
˜rm,ν (x; q2) = x−mq−m(m+ν)(q2ν ; q2)m (4.41)
× 5φ 3
(
q1−m, −q1−m, q −m, −q−m, 0
q2ν , q 2(1−m−ν), q −2m
⏐⏐⏐⏐⏐q2; x2q2−ν
)
and from (4.41) we obtain the following q-analogue of Hurwitz’s formula
xmqm(m+ν) ˜rm,ν (x; q2) m→∞− → (q2; q2)∞x1−ν q
1
2 ν(1−ν)Jν−1(xq
ν
2 ; q2),
by taking formal termwise limits in (4.41).
