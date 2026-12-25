---
doc_id: arxiv-math-9703215v1
doc_title: "arXiv:math/9703215v1 [math.CA] 3 Mar 1997"
section_id: sec-001-2-the-hahn-exton-q-bessel-function
section_title: "The Hahn-Exton q-Bessel function"
section_number: 2
pages: 2-4
source_pdf: math-9703215.pdf
source_sha256: 9bb4ca7a68f52ea4
toc_source: inferred
---
for the Jackson q-Bessel function.
In our opinion both q-analogues of the Bessel function are interesting function s and
possess nice properties. Moreover, from the harmonic analy sis on the quantum group of
plane motions, cf. H.T. Koelink [5, §6.7], it follows that there exists a common generali-
sation of the Jackson and Hahn-Exton q-Bessel function.
2 The Hahn-Exton q-Bessel function
In this section we present the Hahn-Exton q-Bessel function and some of its properties.
References for these results are T.H. Koornwinder and R.F. S warttouw [6] and R.F. Swart-
touw [9]. The q-Bessel functions are deﬁned in terms of basic hypergeometr ic series, which
we will brieﬂy recall. More information on basic hypergeome tric series can be found in
the book by G. Gasper and M. Rahman [3, Chapter 1].
We ﬁx 0 < q < 1 and we deﬁne the q-shifted factorials
(a; q)k =
{
1 if k = 0
(1 − a)(1 − aq) · · · (1 − aqk−1) if k ≥ 1
(2.1)
for arbitrary a ∈ C and k ∈ Z+. The limit k → ∞ is well deﬁned and yields
(a; q)∞ = lim
k→∞
(a; q)k. (2.2)
The q-hypergeometric series (or basic hypergeometric) series rφ s is deﬁned by
rφ s
(
a1, . . . , a r
b1, . . . , b s
⏐⏐⏐⏐⏐q; z
)
=
∞∑
k=0
(a1; q)k(a2; q)k · · ·(ar; q)k
(q; q)k(b1; q)k · · ·(bs; q)k
(
(−1)kq
1
2 k(k−1)
)1+s−r
zk (2.3)
whenever the series converges.
The Hahn-Exton q-Bessel function Jν (x; q) of order ν is deﬁned as
Jν (x; q) = xν (qν+1; q)∞
(q; q)∞
1φ 1
(
0
qν+1
⏐⏐⏐⏐⏐q; qx2
)
. (2.4)
From (2.3) we see that x−ν Jν (x; q2) deﬁnes a non-zero analytic function on C, so that
Jν (x; q) is analytic in C\{0}. The Hahn-Exton q-Bessel function is a q-analogue of the
Bessel function, since Jν ((1 − q)x; q) tends to the Bessel function Jν (2x) of order ν as
q ↑ 1, cf. [9, Appendix A]. The standard text on Bessel functions is the classic by G.N.
Watson [11].
Next we introduce two concepts of q-analysis: the q-derivative and the q-integral, cf.
[3, Chapter 1]. The q-derivative of a function f is deﬁned by
(Dqf ) (x) = f (x) − f (qx)
(1 − q)x , x ⁄= 0. (2.5)
Preprint 3
Note that the ( Dqf ) (x) tends to f ′(x) for q ↑ 1 whenever f is diﬀerentiable at x. The
product rule for the q-derivative is
(Dqf g) (x) = f (x) (Dqg) (x) + g(qx) (Dqf ) (x). (2.6)
The q-integral of a function f is deﬁned by
z∫
0
f (x)dqx = (1 − q)z
∞∑
k=0
f (zq k)qk, z > 0. (2.7)
For a Riemann-integrable function f this expression tends to
∫ z
0 f (x) dx as q ↑ 1. It is
easily checked that for continuous f
∫ z
0
(Dqf ) (x) dqx = f (z) − f (0). (2.8)
The q-product rule leads to the following q-partial integration rule
z∫
0
f (qx) (Dqg) (x) dqx = f (z)g(z) − f (0)g(0) −
z∫
0
(Dqf ) (x)g(x) dq x. (2.9)
We will use the following q-derivatives, cf. [9, (3.2.22), (3.2.19)]:
Dq
[
(·)ν Jν (· ; q2)
]
(x) = xν
1 − q Jν−1(x; q2), (2.10)
Dq
[
(·)−ν Jν (· ; q2)
]
(x) = − q1−ν x−ν
1 − q Jν+1(xq; q2). (2.11)
These formulas are q-analogues of the case m = 1 of [11, 3.2(5), 3.2(6)].
The second order diﬀerential equation for the Bessel functio n, cf. [11, 3.2(1)], has the
following second order q-diﬀerence equation as a q-analogue for the Hahn-Exton q-Bessel
function, cf. [9, (4.3.1)]:
Jν (xq2; q2) + q−ν
(
x2q2 − 1 − q2ν
)
Jν (xq; q2) + Jν (x; q2) = 0 . (2.12)
It will also be useful to have the following relations at hand . They involve Hahn-Exton
q-Bessel functions of several orders and can be found in [9, (3 .2.15), (3.2.18), (3.2.21)]:
Jν+1(x; q2) =
(
1 − q2ν
x + x
)
Jν (x; q2) − Jν−1(x; q2), (2.13)
Jν+1(xq; q2) = q−ν−1
(
1 − q2ν
x Jν (x; q2) − Jν−1(x; q2)
)
. (2.14)
4 Preprint
