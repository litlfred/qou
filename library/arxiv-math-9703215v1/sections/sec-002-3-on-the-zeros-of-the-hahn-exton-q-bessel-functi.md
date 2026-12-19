---
doc_id: arxiv-math-9703215v1
doc_title: "arXiv:math/9703215v1 [math.CA] 3 Mar 1997"
section_id: sec-002-3-on-the-zeros-of-the-hahn-exton-q-bessel-functi
section_title: "On the zeros of the Hahn-Exton q-Bessel function"
section_number: 3
pages: 4-8
source_pdf: math-9703215.pdf
source_sha256: 9bb4ca7a68f52ea4
toc_source: inferred
---
In this section we prove some results on the zeros of the Hahn- Exton q-Bessel function.
The proofs rest on an explicit evaluation of a q-integral related to the Fourier-Bessel
orthogonality relations for the Hahn-Exton q-Bessel function and on some formulas relating
Hahn-Exton q-Bessel functions of diﬀerent order. At the end of this sectio n we also present
a result on the zeros of the q-derivative of the Hahn-Exton q-Bessel function.
The starting point in the derivation of the results on the zer os of the Hahn-Exton
q-Bessel function is the following proposition. It is closel y related to the Fourier-Bessel
orthogonality relations for the Hahn-Exton q-Bessel functions, originally proved by H.
Exton (see [1] and [2]) using Sturmian methods.
Proposition 3.1. For ℜe(ν) > −1, z > 0 and a, b ∈ C\{0} we have
(
a2 − b2
) z∫
0
xJν (aqx; q2)Jν (bqx; q2) dqx
= (1 − q)qν−1z
(
aJν+1(aqz; q2)Jν (bz; q2) − bJν+1(bqz; q2)Jν (az; q2)
)
.
Proof: Use the q-partial integration rule (2.9) and the formulas (2.10) and (2.11) to
obtain
z∫
0
xJν (aqx; q2)Jν (bqx; q2) dqx (3.1)
= (1 − q)
b qν−1zJν (az; q2)Jν+1(bqz; q2) + a
b
z∫
0
xJν+1(aqx; q2)Jν+1(bqx; q2) dqx.
The restriction ℜe(ν) > −1 is necessary to ensure the absolute convergence of the seri es
deﬁning the q-integral, cf. (2.7), since the Hahn-Exton q-Bessel function Jν (x; q2) behaves
like xν times a constant for small x. Interchanging a and b in (3.1) yields a set of two
equations, which can be solved easily. ✷
The proof of Proposition 3.1 is also well known for the Bessel function, see e.g. I.N.
Sneddon [8, Chapter 2].
Corollary 3.2. The zeros of Jν (· ; q2), with ν > −1, are real.
Proof: Suppose a ⁄= 0 is a zero of Jν (· ; q2). Since ν is real we have
Jν
(
¯a; q2
)
= Jν (a; q2) = 0 .
Proposition 3.1 with z = 1 and b = ¯a yields
(
a2 − ¯a2
) 1∫
0
x
⏐⏐⏐Jν (aqx; q2)
⏐⏐⏐
2
dqx = 0. (3.2)
Preprint 5
Now a2 = ¯a2 if and only if a ∈ R or a ∈ iR, so that in all other cases the q-integral in
(3.2) is zero. Using the deﬁnition of the q-integral (2.7) we get
Jν
(
aqk+1; q2
)
= 0, k ∈ Z+,
and this implies that x−ν Jν (x; q2) is identically zero, since it deﬁnes an analytic function
on C. Hence, Jν (· ; q2) ≡ 0.
Finally, we have to show that ia, with a ∈ R, is not a zero of Jν (· ; q2). Now by (2.3)
and (2.4)
Jν (ia; q2) = ( ia)ν (q2ν+2; q2)∞
(q2; q2)∞
∞∑
k=0
qk(k+1)a2k
(q2; q2)k(q2ν+2; q2)k
and for ν > −1 this expression cannot be zero, since every term in the sum i s positive. ✷
From the series representation (2.4) for the Hahn-Exton q-Bessel function it follows
that if a is a zero of Jν (· ; q2), then −a is also a zero of Jν (· ; q2). Hence we will restrict
ourselves to the positive zeros of the Hahn-Exton q-Bessel function of order ν > −1.
To obtain an expression for the q-integral in Proposition 3.1 with a = b, we use
l’Hˆ opital’s rule. The result is
z∫
0
x
(
Jν (axq; q2)
)2
dqx = (1 − q)qν−1z
−2a
(
azJν+1(aqz; q2)J ′
ν (az; q2)
−Jν+1(aqz; q2)Jν (az; q2) − aqzJ ′
ν+1(aqz; q2)Jν (az; q2)
)
.
This formula simpliﬁes to
1∫
0
x
(
Jν (axq; q2)
)2
dqx = − 1
2 (1 − q)qν−1Jν+1(aq; q2)J ′
ν (a; q2) (3.3)
for z = 1 and a ⁄= 0 a (real) zero of Jν (· ; q2).
Lemma 3.3. The non-zero (real) zeros of Jν (· ; q2), with ν > −1, are simple zeros.
Proof: Let a be a non-zero (real) zero of Jν (· ; q2), with ν > −1. The integral
1∫
0
x
⏐⏐⏐Jν (axq; q2)
⏐⏐⏐
2
dqx =
1∫
0
x
(
Jν (axq; q2)
)2
dqx
is strictly positive. (If it were zero, this would imply that the Hahn-Exton q-Bessel function
is identically zero as in the proof of Corollary 3.2.) Hence, (3.3) implies that J ′
ν (a; q2) ⁄= 0,
which proves the lemma. ✷
In the proof of this lemma we explicitly use the (usual) deriv ative of the Hahn-Exton
q-Bessel function in (3.3). It shows that the intermingling o f (ordinary) analysis and
q-analysis may be fruitful and should not be opposed to as M. Ra hman [7] proposes.
6 Preprint
We now come to one of the main results of this section, which sh ows that the zeros of
the Hahn-Exton q-Bessel function behave like the zeros of the classical Bess el function, cf.
Watson [11, §15.3].
Theorem 3.4. The Hahn-Exton q-Bessel function of order ν > −1 has a countably
inﬁnite number of positive simple zeros.
Proof: In view of Corollary 3.2 and Lemma 3.3 it remains to show that Jν (· ; q2), with
ν > −1, has a countably inﬁnite number of zeros. We prove that the a ssumption Jν (· ; q2),
with ν > −1, has a ﬁnite number of real positive zeros, leads to a contra diction.
Assume that a > 0 is the largest positive zero of Jν (· ; q2) and choose x > 0 satisfying
x2q2 − 1 − q2ν > 0, and q2x > a.
Hence, Jν (xq2; q2), J ν (xq; q2) and Jν (x; q2) are non-zero real numbers of the same sign and
Jν (xq2; q2) + q−ν
(
q2x2 − 1 − q2ν
)
Jν (xq; q2) + Jν (x; q2)
is a non-zero real number. This is in contradiction with the s econd order q-diﬀerence
equation (2.12) for the Hahn-Exton q-Bessel function. ✷
Theorem 3.4 shows that we can order the positive zeros of Jν (· ; q2), with ν > −1, as
0 < j ν
1 (q2) < j ν
2 (q2) < j ν
3 (q2) < . . . . (3.4)
The positive zeros of Jν (· ; q2) will also be denoted by jn or jν
n. Proposition 3.1 and
relation (3.3) can be combined to state the Fourier-Bessel o rthogonality relations for the
Hahn-Exton q-Bessel function, cf. [1] and [2].
Proposition 3.5. Let ν > −1 and 0 < j 1 < j 2 < . . . be the positive zeros of the
Hahn-Exton q-Bessel function Jν (· ; q2), then
1∫
0
xJν (qjnx; q2)Jν (qjmx; q2) dqx
= − 1
2 (1 − q)qν−1Jν+1(qjn; q2)J ′
ν (jn; q2)δn,m
= 1
2 (1 − q)2qν−2
(
DqJν (· ; q2)
)
(jn) J ′
ν (jn; q2)δn,m
= − 1
2 (1 − q)qν−2j−1
n Jν (qjn; q2)J ′
ν (jn; q2)δn,m
= − 1
2 (1 − q)q−2Jν+1(jn; q2)J ′
ν (jn; q2)δn,m .
Proof: It remains to prove the last three equalities. The ﬁrst one is a consequence of
[
DqJν (· ; q2)
]
(x) = −q
1 − q Jν+1(xq; q2) + 1 − qν
x(1 − q) Jν (x; q2), (3.5)
Preprint 7
which follows from (2.6) and (2.11). The second equality fol lows from the deﬁnition of the
q-derivative Dq, cf. (2.5). The third equality follows from Jν+1(jn; q2) = qν+1Jν+1(qjn; q2),
which is a consequence of (2.13) and (2.14). ✷
Next we will derive that the zeros of the Hahn-Exton q-Bessel functions of order ν and
ν + 1 are interlaced similarly to the interlacing property of t he zeros of the Bessel functions
of order ν and ν + 1, cf. Watson [11, §15.22]. We start with the following lemma.
Lemma 3.6. Let ν > −1, then Jν−1(· ; q2) and Jν+1(· ; q2) each have at least one zero
between two consecutive positive zeros of Jν (· ; q2).
Proof: Consider the function
g(x) = xν
1 − q Jν−1(x; q2) = Dq
(
(·)ν Jν (· ; q2)
)
(x),
where we used (2.10) as well. If a is a positive zero of Jν (· ; q2), then
g(a) = − (aq)ν Jν (aq; q2)
(1 − q)a
by (2.5). It follows from Proposition 3.5 and Lemma 3.3 that g(a)g(b) < 0 for two
consecutive zeros 0 < a < b of Jν (· ; q2). This proves the lemma for Jν−1(· ; q2).
The other case is reduced to the result for Jν−1(· ; q2), since Jν−1(a; q2) = −Jν+1(a; q2)
for a non-zero zero of Jν (· ; q2) by (2.13). ✷
Theorem 3.7. The positive real zeros of Jν (· ; q2) and Jν+1(· ; q2), with ν > −1,
interlace. Explicitly,
0 < j ν
1 < j ν+1
1 < j ν
2 < j ν+1
2 < j ν
3 < j ν+1
3 < . . . .
Proof: The interlacing of the zeros of Jν (· ; q2) and Jν+1(· ; q2) is a straightforward
application of Lemma 3.6. It remains to prove that jν
1 < j ν+1
1 .
First note that the 1φ 1-series in (2.4) yields 1 for x = 0. Hence, by continuity,
Jν (x; q2) > 0, x ∈ (0, j ν
1 ) , ν > −1. (3.6)
Thus J ′
ν (jν
1 ; q2) < 0 and by Lemma 3.3 and Proposition 3.5 we get Jν+1(jν
1 ; q2) > 0. From
(3.6) it follows that there exists an even number of positive zeros of Jν+1(· ; q2) in the open
interval (0, j ν
1 ). Lemma 3.6 and jν
1 being the smallest positive zero of Jν (· ; q2) imply that
this number is zero. ✷
An upper bound for the ﬁrst zero jν
1 may be obtained as follows. Take x = jν
1 in (2.12)
to obtain
Jν (jν
1 q2; q2) + q−ν
(
(jν
1 )2 q2 − 1 − q2ν
)
Jν (jν
1 q; q2) = 0 .
8 Preprint
Inequality (3.6) implies that both q-Bessel functions are positive, so that
(jν
1 )2 q2 − 1 − q2ν < 0 ⇐ ⇒jν
1 < q −1
√
1 + q2ν .
Theorem 3.7 shows that for ν > −1 the Hahn-Exton q-Bessel functions of order ν and
ν + 1 do not have zeros in common except possibly 0. This also hol ds for general order.
Proposition 3.8. The Hahn-Exton q-Bessel functions Jν (· ; q2) and Jν+1(· ; q2) have
no common zeros except possibly 0.
Proof: We argue by contradiction, so let x ∈ C be a non-zero zero of both Jν (· ; q2)
and Jν−1(· ; q2). Eliminating Jν−1(x; q2) from (2.13) and (2.14) leads to
Jν+1(x; q2) − qν+1Jν+1(xq; q2) = xJν (x; q2).
Hence, Jν+1(xq; q2) = 0 as well. Next consider the q-diﬀerence equation (2.12) with ν
replaced by ν + 1. Since x and xq are zeros of Jν+1(· ; q2) we ﬁnd Jν+1(xq2; q2) = 0.
Repeated application of (2.12) leads to Jν+1(xqk; q2) = 0 for all k ∈ Z+. This implies
Jν+1(· ; q2) ≡ 0, which is the desired contradiction. ✷
Finally we state a result on the zeros of the q-derivative of the Hahn-Exton q-Bessel
function. Specialise z = 1 in Proposition 3.1 and use (3.5) to obtain
(a2 − b2)
1∫
0
xJν (aqx; q2)Jν (bqx; q2) dqx (3.7)
= (1 − q)2qν−2
(
b
(
DqJν (· ; q2)
)
(b)Jν (a; q2) − a
(
DqJν (· ; q2)
)
(a)Jν (b; q2)
)
for ℜe(ν) > −1 and a, b ∈ C\{0}.
Proposition 3.9. The non-zero zeros of DqJν (· ; q2) for ν > 0 are real and simple.
Proof: In order to prove that the zeros of DqJν (· ; q2) are real, we proceed as in the
proof of Corollary 3.2. In this case purely imaginary zeros c an be excluded for ν > 0.
To see that the zeros are simple, we apply l’Hˆ opital’s rule t o (3.7) and then take a a
non-zero real zero of DqJν (· ; q2). The result is
1∫
0
x
⏐⏐⏐Jν (aqx; q2)
⏐⏐⏐
2
dqx = − 1
2 (1 − q)2qν−2Jν (a; q2)
(
DqJν (· ; q2)
)′
(a).
Since the left hand side is non-zero, the result follows. ✷
