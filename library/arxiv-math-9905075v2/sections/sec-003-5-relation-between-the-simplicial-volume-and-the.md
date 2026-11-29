---
doc_id: arxiv-math-9905075v2
doc_title: "arXiv:math/9905075v2 [math.GT] 10 Jun 1999"
section_id: sec-003-5-relation-between-the-simplicial-volume-and-the
section_title: "Relation between the simplicial volume and the colored Jones polynomials."
section_number: 5
pages: 15-18
source_pdf: arxiv-math-9905075v2.pdf
source_sha256: cd14ae98bd4fc51a
toc_source: inferred
doc_brief: "arXiv:math/9905075v2 [math.GT] 10 Jun 1999 — We show that the set of colored Jones polynomials and the set of generalized Alexander polynomials deﬁned by Akutsu, Deguchi and Oh- tsuki intersect"
---
polynomials.
Let K be one of the three simplest hyperbolic knots 41, 52 and 61. Kashaev
found in [14] that the hyperbolic volume of S3 \ K, denoted by Vol(K), coincides
numerically with the growth rate of the absolute value of ⟨K⟩N with respect to N.
More precisely,
Vol(K) = 2π
lim
N→∞
log |⟨K⟩N|
N
.
We would like to modify his conjecture taking Gromov’s simplicial volume (or
Gromov norm) [10] into account. Let us consider the torus decomposition of the
complement of a knot K [11, 12]. Then the simplicial volume of K, denoted by
∥K∥is equal to the sum of the hyperbolic volumes of hyperbolic pieces of the
decomposition divided by v3, the volume of the ideal regular tetrahedron in H3,
the three-dimensional hyperbolic space. Recall that it is additive under the connect
sum [25]
∥K1♯K2∥= ∥K1∥+ ∥K2∥,
and that it does not alter by mutation [24, Theorem 1.5].
Noting that JN is multiplicative under the connect sum, that is,
JN(K1♯K2) = JN(K) JN(K2)
and that it does not alter by mutation [20, Corollary 6.2.5], we propose the following
conjecture.
Conjecture 5.1 (Volume conjecture). For any knot K,
∥K∥= 2π
v3
lim
N→∞
log |JN(K)|
N
.
(5.1)
Remark 5.2. First note that if Kashaev’s conjecture is true then our conjecture
holds for hyperbolic knots and their connect sums. It is also true for torus knots
since Kashaev and O. Tirkkonen [private communication] showed that the right
hand side of (5.1) vanishes in this case by using H. Morton’s formula [19] (see also
[22]).
Remark 5.3. Note however that the volume conjecture does not hold for links since
JN of the split union of two links vanishes.
As a consequence of the volume conjecture, we anticipate the following simplest
case of V. Vassiliev’s conjecture [27, 6.1 Stabilization conjecture] (see also [16,
Chapter 1, Part V (L), Conjecture]).
16
HITOSHI MURAKAMI AND JUN MURAKAMI
Conjecture 5.4 (V. Vassiliev). Assume that every Vassiliev (ﬁnite-type) invariant
of a knot is identical to that of the trivial knot. Then it is unknotted.
We show that the volume conjecture implies Conjecture 5.4 by using the following
two lemmas.
Lemma 5.5 ([8, Corollary 4.2]). If ∥K∥= 0 then K is obtained from the trivial
knot by applying a ﬁnite number (possibly zero) of the following two operations:
1) making a connect sum,
2) making a cable.
Lemma 5.6. If ∥K∥= 0, then the Alexander polynomial ∆(K) of K is trivial if
and only if K is the trivial knot.
Proof. This lemma comes from Lemma 5.5 and the following three facts [3, §2] (see
also [4, 8.23 Proposition]).
i) the Alexander polynomial of a non-trivial torus knot is not trivial.
ii) the Alexander polynomial is multiplicative under the connect sum. Therefore
if ∆(K1) and ∆(K2) are non-trivial, then ∆(K1♯K2) is also non-trivial.
iii) if K′ is a knot obtained from K by a cabling operation, then ∆(K′) is
∆(K)f(t) with some Laurent polynomial f(t). Hence if ∆(K) is non-trivial,
so is ∆(K′) .
Proof that the volume conjecture implies Conjecture 5.4. First note that every co-
eﬃcient of both colored Jones polynomial and Alexander polynomial as a power
series in h = log t is a Vassiliev invariant. So a knot K with every Vassiliev in-
variant trivial has the trivial colored Jones polynomial for any color and the trivial
Alexander polynomial.
In particular JN(K) = 1 for any N.
Therefore assum-
ing the volume conjecture, ∥K∥vanishes. From Lemma 5.6, K should be trivial,
completing the proof.
Remark 5.7. It was pointed out by Vaintrob and Bar-Natan that using the Melvin–
Morton–Rozansky conjecture [18, 23] proved by Bar-Natan and S. Garoufalidis
[2], we can also show that a knot is trivial if and only if all of its colored Jones
polynomials are trivial since the Melvin–Morton–Rozansky conjecture says that the
Alexander polynomial can be determined by the colored Jones polynomials.
A. appendix
In this appendix we prove some technical formulas used in the paper. Put
S(α, β) =
N−1
X
i=0
sβi
α + i
i

,
T (α, β) =
α
X
i=0
(−1)isβi
α
i

.
Note that the summation in S(α, β) is essentially from 0 to N −1 −α. Then we
have
THE COLORED JONES POLYNOMIALS AND THE SIMPLICIAL VOLUME OF A KNOT 17
Lemma A.1. The following formulas hold.
S(α, β) =
N−α−1
Y
j=1
(1 −sβ−α−2j) = (1 −sβ−α−2)(1 −sβ−α−4) · · · (1 −sβ+α−2N+2),
T (α, β) =
α
Y
j=1
(1 −sβ+α+1−2j) = (1 −sβ+α−1)(1 −sβ+α−3) · · · (1 −sβ−α+1).
Proof. We only prove the equality for S(α, β) since the other case is similar. We
use the following quantized Pascal relation.
α + i
i

= s−α
α + i −1
i −1

+ si
α + i −1
i

.
Then since
S(α, β) = s−α
N−1
X
i=0
sβi
α + i −1
i −1

+
N−1
X
i=0
s(β+1)i
α + i −1
i

(putting k = i −1 in the ﬁrst term)
= sβ−α
N−2
X
k=−1
sk
α + k
k

+ S(α −1, β + 1)
= sβ−αS(α, β) + S(α −1, β + 1),
we have the following recursive formula.
S(α −1, β + 1) = (1 −sβ−α)S(α, β).
Now the required formula follows since S(N −1, γ) = 1 for any integer γ.
References
[1] Y. Akutsu, T. Deguchi, and T. Ohtsuki, Invariants of colored links, J. Knot Theory Ramiﬁ-
cations 1 (1992), no. 2, 161–184.
[2] D. Bar-Natan and S. Garoufalidis, On the Melvin–Morton–Rozansky conjecture, Invent.
Math. 125 (1996), 103–133.
[3] W. Burau, Kennzeichnung der Schlauchknoten., Abh. Math. Sem. Univ. Hamburg 9 (1932),
125–133 (German).
[4] G. Burde and H. Zieschang, Knots, Walter de Gruyter & Co., Berlin, 1985.
[5] T. Deguchi, On the new hierarchy of the colored braid matrices, J. Phys. Soc. Japan 60
(1991), no. 11, 3978–3979.
[6]
, Multivariable invariants of colored links generalizing the Alexander polynomial, Pro-
ceedings of the Conference on Quantum Topology (Manhattan, KS, 1993) (River Edge, NJ),
World Sci. Publishing, 1994, pp. 67–85.
[7] V. G. Drinfel’d, Quantum groups, Proceedings of the International Congress of Mathemati-
cians, Vol. 1, 2 (Berkeley, Calif., 1986) (Providence, RI), Amer. Math. Soc., 1987, pp. 798–820.
[8] C. McA. Gordon, Dehn surgery and satellite knots, Trans. Amer. Math. Soc. 275 (1983),
no. 2, 687–708.
[9] I. S. Gradshteyn and I. M. Ryzhik, Table of integrals, series, and products, Academic Press
[Harcourt Brace Jovanovich Publishers], New York, 1980, Corrected and enlarged edition
edited by Alan Jeﬀrey, Incorporating the fourth edition edited by Yu. V. Geronimus [Yu. V.
Geronimus] and M. Yu. Tseytlin [M. Yu. Tse˘ıtlin], Translated from the Russian.
[10] M. Gromov, Volume and bounded cohomology, Inst. Hautes ´Etudes Sci. Publ. Math. (1982),
no. 56, 5–99 (1983).
[11] W. H. Jaco and P. B. Shalen, Seifert ﬁbered spaces in 3-manifolds, Mem. Amer. Math. Soc.
21 (1979), no. 220, viii+192.
18
HITOSHI MURAKAMI AND JUN MURAKAMI
[12] K. Johannson, Homotopy equivalences of 3-manifolds with boundaries, Springer, Berlin, 1979.
[13] R. M. Kashaev, A link invariant from quantum dilogarithm, Modern Phys. Lett. A 10 (1995),
no. 19, 1409–1418.
[14]
, The hyperbolic volume of knots from the quantum dilogarithm, Lett. Math. Phys.
39 (1997), no. 3, 269–275.
[15] C. Kassel, Quantum Groups, Graduate Texts in Mathematics, vol. 155, Springer-Verlag, 1995.
[16] R. Kirby, Problems in low-dimensional topology, Geometric topology (Athens, GA, 1993)
(Providence, RI) (R. Kirby, ed.), Amer. Math. Soc., 1997, pp. 35–473.
[17] R. Kirby and P. Melvin, The 3-manifold invariants of Witten and Reshetikhin–Turaev for
sl(2, C), Invent. Math. 105 (1991), 473–545.
[18] P. M. Melvin and H. R. Morton, The coloured Jones function, Comm. Math. Phys. 169
(1995), 501–520.
[19] H. R. Morton, The coloured Jones function and Alexander polynomial for torus knots, Math.
Proc. Cambridge Philos. Soc. 117 (1995), no. 1, 129–135.
[20] J. Murakami, The parallel version of polynomial invariants of links, Osaka J. Math. 26
(1989), no. 1, 1–55.
[21]
, A state model for the multi-variable Alexander polynomial, Paciﬁc J. Math. 157
(1993), 109–135.
[22] M. Rosso and V. Jones, On the invariants of torus knots derived from quantum groups, J.
Knot Theory Ramiﬁcations 2 (1993), no. 1, 97–112.
[23] L. Rozansky, A contribution of the trivial connection to the Jones polynomial and Witten’s
invariant of 3d manifolds. I, II, Comm. Math. Phys. 175 (1996), no. 2, 275–296, 297–318.
[24] D. Ruberman, Mutation and volumes of knots in S3, Invent. Math. 90 (1987), no. 1, 189–215.
[25] T. Soma, The Gromov invariant of links, Invent. Math. 64 (1981), no. 3, 445–454.
[26] V. G. Turaev, The Yang-Baxter equation and invariants of links, Invent. Math. 92 (1988),
527–553.
[27] V. A. Vassiliev, Cohomology of knot spaces, Theory of Singularities and Its Applications (V.I.
Arnold, ed.), Advances in Soviet Math., vol. 1, Amer. Math. Soc., Providence, 1990.
Department of Mathematics, School of Science and Engineering, Waseda University,
Ohkubo, Shinjuku, Tokyo 169-8555, Japan, and Mittag-Leffler Institute, Aurav¨agen 17,
S-182 62, Djursholm, Sweden
E-mail address: hitoshi@uguisu.co.jp
Department of Mathematics, Graduate School of Science, Osaka University, Machi-
kaneyama-cho 1-1, Toyonaka, Osaka 560-0043, Japan
E-mail address: jun@math.sci.osaka-u.ac.jp
