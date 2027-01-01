---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-040-boring-q-binomial-identities
section_title: "Boring q-binomial identities"
section_number: null
pages: 83-85
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
Boring q-binomial identities
In this section we’ll prove some q-binomial identities needed in various proofs in the body
of the thesis. The identities are sufﬁciently complicated that I’ve been unable to ﬁnd com-
binatorial arguments for them. Instead, we’ll make use of the Zeilberger algorithm, de-
scribed in [31]. In particular, we’ll use the Mathematica‘ implementation in [30, 33], and
the implementation of the q-analogue of the Zeilberger algorithm described in [29, 32].
If you’re unhappy with the prospect of these identities being proved with com-
puter help, you should read Donald Knuth’s foreword in [31]
Science is what we understand well enough to explain to a computer. Art is ev-
erything else we do. During the past several years an important part of math-
ematics has been transformed from an Art to a Science: No longer do we need
to get a brilliant insight in order to evaluate sums of binomial coefﬁcients, and
many similar formulas that arise frequently in practice; we can now follow a
mechanical procedure and discover the answers quite systematically.
For each use made of the the q-Zeilberger algorithm, I’ve included a Mathematica
notebook showing the calculation. These are available in the /code/ subdirectory, after
you’ve downloaded the source of this thesis from the arXiv.
Unfortunately, the conventions I’ve used for q-binomials don’t quite agree with
those used in the implementation of the q-Zeilberger algorithm. They are related via
n
k

q =
qk(k−n)n
k
qZeil
q2
, although in my uses of their algorithms, I’ve replaced q2 with q throughout;
this apparently produces cleaner looking results.
Lemma A.1.1. For Σb ≤j ≤Σa + n −1 and −Pb ≤j∗≤−Pa
min(−Pa+1,j∗−j+n+Σa)
X
k=max(−Pb,Σb+j∗−j)
(−1)j+k
j + k −max b
j −Σb

q
×
×
min a + n −j −k
Σa + n −1 −j

q
 n + Σa −Σb
j −j∗+ k −Σb

q
= 0.
(A.1.1)
78
Proof. Writing Σn for the sum above (suppressing the dependence on Σa, Σb, min a, max b, j
and j∗), the q-Zeilberger algorithm reports (see /code/triple-identity.nb/) that
Σn = q(Pa+Σb−j+j∗−1)(1 −q(2+2n+2 min a−2 max b))
1 −q(2Σa+2Pb−2j+2j∗+2n)
Σn−1
as long as
n + Σa −Σb̸ = 0
and
n + Σa +
X
b −j + j∗̸ = 0.
(A.1.2)
In the case that n + Σa −Σb = 0, the top of the third q-binomial in Equation (A.1.1) is zero,
so the sum is automatically zero unless k = Σb + j∗−j, in which case the sum collapses to
(−1)Σb+j∗
Σb + j∗
j −Σb

q
−Pa −j∗
Σb −1 −j

q
.
However, since j ≥Σb, the bottom of the second q-binomial here is less than zero, so the
whole expression vanishes.
In the case that n+Σa+Pb−j+j∗= 0, we can replace n everywhere in Equation
(A.1.1), obtaining
X
k
(−1)j+k
j + k −max b
j −Σb

q
−Pa −Pb −j∗−k
−Pb −j∗−1

q
−Σb −Pb + j −j∗
j −j∗−k −Σb

q
.
Again, the second q-binomial vanishes, since j∗≥−Pb.
Now that we’re sure the identity holds when either of the inequalities of Equation
(A.1.2) are broken, we can easily establish the identity when they’re not; if it holds for some
value of n, it must hold for n + 1 (notice that the restriction on j in the hypothesis of the
lemma doesn’t depend on n). Amusingly, the easiest starting case for the induction is not
n = 0, but n sufﬁciently large and negative, even though this makes no sense in the original
representation theoretic context! In particular, at n ≤−Σa + Σb −1, the third binomial in
Equation (A.1.1) is always zero, so the sum vanishes.
For the next lemma, we’ll need q-Pochhammer symbols,
(a; q)k =





Qk−1
j=0(1 −aqj)
if k > 0,
1
if k = 0,
Q|k|
j=1(1 −aq−j)−1
if k < 0.
In particular, note that (q; q)−1
k<0 = 0, and (q; q)k>0̸ = 0.
Lemma A.1.2. For any n, m, m′ ∈Z, and a = (a1, a2), b = (b1, b2) ∈Z2, with n + Σa −Σb > 0
δmm′ −(−1)m+n+Σa
n+min a
X
l=n+Σa−min b
(−1)l
m + l −1 −Σb
m + l −n −Σa

q
n + Σa −Σb
m′ + l −Σb

q
= 0.
79
Proof. First, notice that the expression is invariant under the transformation adding some
integer to each of m, m′, l, a1, a2, b1, b2. We’ll take advantage of this to assume Σb + 2m −
1, Σb+m+m′ −1, 2Σb+2m−1−n−Σa, min a+m+n, min a+m′ +n, and Σb−max a+m
are all positive, and −2Σb −m −m′ + n −Σa and max a −Σb −m′ −1 are both negative.
Again, writing Σn for the left hand side of the above expression, the q-Zeilberger
algorithm reports (see /code/SS-identity.nb/) that as long as m̸ = m′,
Σn = (−1)•q•
(q; q)Σb+2m−1
(qm −qm′
) (q; q)Σb+m+m′−1 (q; q)2Σb+2m−1−n−Σa (q; q)−2Σb−m−m′+n−Σa
+
+ (−1)•q•
(q; q)min a+m+n
(qm −qm′
) (q; q)min a+m′+n (q; q)Σb−max a+m (q; q)max a−Σb−m′−1
.
This is exactly zero, using the inequalities described in the previous paragraph, and the
deﬁnition of the q-Pochhammer symbol.
When m = m′, the q-Zeilberger algorithm reports that
Σn = (−1)•q•
(qn+Σa−Σb −1)
(qmin a+m+n −1) (q; q)Σb−max a+m (q; q)−Σb+max a−m
+ Σn−1.
(A.1.3)
The ﬁrst term is zero, since −Σb + max a −m < 0, so (q; q)−1
−Σb+max a−m = 0.
Thus we just need to ﬁnish off the case m = m′, n + Σa −Σb = 1, where the left
hand side of Equation (A.1.2) reduces to
δmm′ −(−1)m+Σb+1
Σb−Pa+1
X
l=Pb+1
(−1)l
m + l −1 −Σb
m + l −1 −Σb

q

1
m′ + l −Σb

q
.
There are then two terms in the summation, l = Σb −m′ and l = Σb −m′ + 1, so we obtain
δmm′ −(−1)m−m′+1
m −m′ −1
m −m′ −1

q
−(−1)m−m′
m −m′
m −m′

q
.
If m = m′, the ﬁrst q-binomial vanishes, but the second is 1, while if m > m′, both q-
binomials are equal to 1, and cancel, and if m < m′, both q-binomials vanish.
