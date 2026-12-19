---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-003-22-harmonic-series-and-eulers-constant
section_title: "Harmonic series and Euler's constant"
section_number: 2.2
pages: 5-11
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
volved ﬁnding continuous interpolations of various discre te sequences. For the sequence
of factorials this led to the gamma function, discussed belo w. In the 1729 paper [90,
E20] he notes that the harmonic numbers Hn =∑ n
k=1
1
k are given by the integrals
Hn :=
∫ 1
0
1 −xn
1 −x dx.
He proposes a function interpolating Hn by treating n as a continuous variable in this
integral. The resulting interpolating function, valid for real z ≥ 0, is
Hz :=
∫ 1
0
1 −xz
1 −x dx. (2.2.1)
Using this deﬁnition, he derives the formula
H 1
2
= 2 − 2 log 2.
The function Hz is related to the digamma function ψ(z) = d
dz log Γ(z) by
Hz =ψ(z + 1) +γ, (2.2.2)
see Section 2.3 and also Theorem 3.1.1.
In a paper written in 1731 (” On harmonic progresssions ”) Euler [93, E43] summed
the harmonic series in terms of zeta values, as follows, and c omputed Euler’s constant
to 5 decimal places.
Theorem 2.2.1. (Euler 1731) The limit
γ = lim
n→∞
(Hn − logn)
exists. It is given by the (conditionally) convergent series
γ =
∞∑
n=2
(−1)nζ(n)
n . (2.2.3)
6 JEFFREY C. LAGARIAS
Euler explicitly observes that this series (2.2.3) converg es (conditionally) since it is an
alternating series with decreasing terms. He reports that t he constant γ ≈ 0.577218.
Euler obtains the formula (2.2.3) using the expansion log(1 +x) = ∑ ∞
k=1(−1)k+1xk
k ,
which was found by Nicholas Mercator (c.1620–1687) [218] in 1668. Evaluating this
formula at x = 1, 1
2,..., 1
n Euler observes the following in tabular form:
log 2 = 1 − 1
2 ·
(1
1
) 2
+ 1
3 ·
(1
1
) 3
−...
log 3
2 = 1
2 − 1
2 ·
(1
2
) 2
+ 1
3 ·
(1
2
) 3
+...
log 4
3 = 1
3 − 1
2 ·
(1
3
) 2
+ 1
3 ·
(1
3
) 3
+..
log 5
4 = 1
4 − 1
2 ·
(1
4
) 2
+ 1
4 ·
(1
4
) 3
+..
Summing by columns the ﬁrst n terms, he obtains
log(n + 1) = Hn − 1
2Hn,2 + 1
3Hn,3 − · · · (2.2.4)
One may rewrite this as
Hn − log(n + 1) = 1
2Hn,2 − 1
3Hn,3 + · · ·
Now one observes that for j ≥ 2,
lim
n→∞
Hn,j =H∞,j =ζ(j)
Taking this limit as n → ∞ term by term in (2.2.4) formally gives the result (2.2.3).
We note that such representations of inﬁnite sums in a square array, to be summed in
two directions, were already used repeatedly by Johann Bern oulli’s older brother Jacob
Bernoulli (1654–1705) in his 1689 book on summing inﬁnite se ries ([29]). Another nice
example of an identity found by array summation is
(ζ(2) − 1) + (ζ(3) − 1) + (ζ(4) − 1) + · · · = 1, (2.2.5)
using
ζ(2) − 1 = 1
22 + 1
32 + 1
42 + 1
52 + · · ·
ζ(3) − 1 = 1
23 + 1
33 + 1
43 + 1
53 + · · ·
ζ(4) − 1 = 1
24 + 1
34 + 1
44 + 1
54 + · · ·
since the column sums yield the telescoping series
1
22 × 2 + 1
32 × 3
2 + 1
42 × 4
3 + · · · = 1
1 · 2 + 1
2 · 3 + 1
3 · 4 + · · · = 1.
Compare (2.2.5) to Euler’s expression (2.2.11) below for Eu ler’s constant.
In 1732 Euler [91, E25] stated his ﬁrst form of his summation f ormula, without a
proof. He then gives it in detail in his 1735 paper [94, E47], p ublished 1741. Letting s
denote the sum of the function t(n) over some set of integer values (say n = 1 to N ), he
writes
s =
∫
tdn +αt +βdt
dn +γd2t
dn2 +δd3t
dn3 + etc..
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 7
whereα = 1
2 ,β = α
2 − 1
6 ,γ = β
2 −α
6 + 1
24 ,δ = γ
2 −β
6 + α
24 − 1
120. etc. These linear equations
for the coeﬃcients are solvable to give α = 1
2,β = 1
12,γ = 0,δ = − 1
720 etc. Thus
s =
∫
tdn + t
2 + 1
12
dt
dn − 1
720
d3t
dn3 + etc.
The terms on the right must be evaluated at both endpoints of t his interval being
summed. In modern terms,
N∑
n=1
t(n) =
∫ N
0
t(n)dn+ 1
2
(
t(N )−t(0)
)
+B2
2!
(dt (N )
dn −dt (0)
dn
)
−B4
4!
(d3t(N )
dn3 −d3t(0)
dn3
)
+· · ·
where the B2k are Bernoulli numbers, deﬁned in (2.2.6) below, and the sum m ust be cut
oﬀ at a ﬁnite point with a remainder term (cf. [293, Sec. 1.0]) . Euler’s formulas omit any
remainder term, and he applies them by cutting oﬀ the right si de sum at a ﬁnite place,
and then using the computed value of the truncated right side sum as an approximation
to the sum on the left, in eﬀect making the assumption that the a ssociated remainder
term is small.
A similar summation formula was obtained independently by C olin Maclaurin (1698–
1746), who presented it in his 1742 two-volume work on Fluxio ns [208]. A comparison
of their formulas is made by Mills [220], who observes they ar e substantially identical,
and that neither author keeps track of the remainder term. It is appropriate that this
formula, now with the remainder term included, is called the Euler-Maclaurin summation
formula.
Jacob Bernoulli introduced the numbers now bearing his name (with no subscripts),
in Ars Conjectandi [30], published posthumously in 1713. They arose in evaluat ing (in
modern notation) the sums of n-th powers
m−1∑
k=1
kn = 1
n + 1
( n∑
k=0
(n + 1
k
)
Bkmn+1−k.
)
We follow the convention that the Bernoulli numbers Bn are those given by the expansion
t
et − 1 =
∞∑
n=0
Bn
n!tn, (2.2.6)
so that
B1 = − 1
2, B2 = 1
6, B3 = 0, B4 = − 1
30, B5 = 0, B6 = 1
42,...
Euler later named the Bernoulli numbers in his 1768 paper (in [107, E393]) (“ On
the sum of series involving the Bernoulli numbers ”), and there listed the ﬁrst few as
1
6, 1
30, 1
42, 1
30, 5
66. His deﬁnition led to the convention 1 that the notation Bn corresponds
to |B2n| in (2.2.6). This convention is followed in the classic text o f Whittaker and
Watson [317, p. 125].
In his 1755 book on diﬀerential calculus [103, E212, Part II, C hap. 5 and 6] Euler
presented his summation formula in detail, with many worked examples. (See Pengelley
[244], [245] for a translation and for a detailed discussion of this work.) In Sect. 122
Euler computes the Bernoulli numbers |B2n| through n = 15. In Sect. 129 he remarks
that:
1However in [107] and elsewhere Euler does not use subscripts , writing A, B, C etc.
8 JEFFREY C. LAGARIAS
The [Bernoulli numbers] form a highly divergent sequence, w hich grows
more strongly than any geometric series of growing terms. 2
In Sect. 142 he considers the series for the harmonic numbers s =Hx =∑ x
n=1
1
n , where
his summation formula reads (in modern notation)
s = logx +
( 1
2x − |B2|
2x2 + |B4|
4x4 − |B6|
6x6 + · · ·
)
+C, (2.2.7)
where the constant C to be determined is Euler’s constant. He remarks that this se ries
is divergent. He substitutes x = 1, stating that s = 1 in (2.2.7), obtaining formally
C = 1
2 + |B2|
2 − |B4|
4 + |B6|
6 − |B8|
8 + · · ·
although the right side diverges. Substituting this expres sion in (2.2.7) yields
s = log x +
( 1
2x − |B2|
2x2 + |B4|
4x4 − |B6|
6x6 + |B8|
8x8 − · · ·
)
+
(1
2 + |B2|
2 − |B4|
4 + |B6|
6 − |B8|
8 + · · ·
)
.
In Sect. 143 he sets x = 10 in (2.2.7) so that s =H10, and gives the numerical value s =
2.92896 82539 68253 968. The right side contains C as an unknown, and by evaluating
the other terms (truncating at a suitable term) he ﬁnds
C ≈ 0.57721 56649 01532 5
a result accurate to 15 places. We note that the divergent ser ies on the right side of (2.2.7)
is the asymptotic expansion of the digamma function ψ(x + 1) +γ, where ψ(x) = Γ ′(x)
Γ(x) ,
see Theorem 3.1.3, and in eﬀect Euler truncates the asymptoti c expansion at a suitable
term to obtain a good numerical approximation.
Over his lifetime Euler obtained many diﬀerent numerical app roximations to Euler’s
constant. He calculated approximations using truncated di vergent series, and his papers
report the value obtained, sometimes with a comment on accur acy, sometimes not. In
contrast, some of the convergent series he obtained for Eule r’s constant converge slowly
and proved of little value for numerics. He also explored var ious series acceleration
methods, which he applied to both convergent and divergent s eries. He compared and
cross-checked his work with various diﬀerent numerical meth ods. In this way he obtained
conﬁdence as to how many digits of accuracy he had obtained us ing the various methods,
and also obtained information on the reliability of his calc ulations using divergent series.
In 1765 in a paper studying the gamma function [106, E368] (wh ich will be discussed
in more detail in Section 2.3) he derives the formula Γ ′(1) = −γ. It is given in Section 14
of his paper as equation (2.3.6) in Section 2.3, which is equi valent to the integral formula
−γ =
∫ ∞
0
e−x logxdx. (2.2.8)
This result follows from diﬀerentiation under the integral s ign of Euler’s integral (2.3.4)
in Section 2.4.
In a 1768 paper mainly devoted to relating Bernoulli numbers to values of ζ(n), Euler
[107, E393] obtains more formulas for γ (denoting it O). In Section 24 he reports the
evaluation of γ found earlier and remarks:
2“pariter ac Bernoulliani A, B, C, D &c. serium maxime divergentem, quae etiam magis increscat,
quam ulla series geometrica terminis crescentibus procede ns.” [Translation: David Pengelley [244],
[245].]
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 9
O = 0, 57721 56649 01532 5. This number seems also the more notewor-
thy because even though I have spent much eﬀort in investigati ng it, I
have not been able to reduce it to a known kind of quantity. 3
He derives in Section 25 the integral formula
γ =
∫ ∞
0
( e−y
1 −e−y − e−y
y
)
dy. (2.2.9)
Here we may note that the integrand
e−y
1 −e−y − e−y
y = 1
y
( y
ey − 1 −e−y
)
=
∞∑
n=1
(
Bn − (−1)n
) yn−1
n! .
In Section 26 by change of variables he obtains
γ =
∫ 1
0
( 1
1 −z + 1
logz
)
dz (2.2.10)
In Section 27 he gives the following new formula for Euler’s c onstant
γ = 1
2 (ζ(2) − 1) + 2
3 (ζ(3) − 1) + 3
4 (ζ(4) − 1) + · · · (2.2.11)
and in Section 28 he obtains a formula in terms of log 2 and the o dd zeta values:
γ = 3
4 − 1
2 log 2 +
∞∑
k=1
(
1 − 1
2k + 1
)(
ζ(2k + 1) − 1
)
He concludes in Section 29:
Therefore the question remains of great moment, of what char acter the
numberO is and among what species of quantities it can be classiﬁed. 4
In a 1776 paper [110, E583] ( On a memorable number naturally occurring in the
summation of the harmonic series ), 5 Euler studied the constant γ in its own right. This
paper was not published until 1785, after his death. In Secti on 2 he speculates that the
numberN =eγ should be a notable number:
And therefore, if x is taken to be an inﬁnitely large number it will then
be
1 + 1
2 + 1
3 + · · · + 1
x =C + logx.
One may suspect from this that the number C is the hyperbolic [= nat-
ural] logarithm of some notable number, which we put = N , so that
C = logN and the sum of the inﬁnite series is equal to the logarithm of
the number N ·x. Thus it will be worthwhile to inquire into the value
of this number N , which indeed it suﬃces to have deﬁned to ﬁve or six
decimal ﬁgures, since then one will be able to judge without d iﬃculty
whether this agrees with any known number or not. 6
3“O = 0.5772156649015325 qui numerus eo maiori attentione dignus v idetur, quod eum, cum olim in
hac investigatione multum studii consumsissem, nullo modo ad cognitum quantitatum genus reducere
valui.” [Translation: Jordan Bell]
4“Manet ergo quaestio magni momenti, cujusdam indolis sit nu merus iste O[:= γ] et ad quodnam
genus quantitatum sit referendus.”[Translation: Jordan B ell]
5De numero memorabili in summatione progressionis harmonic ae naturalis occurrente
6“Quod si ergo numerus x accipiatur magnus, tum erit
1 + 1
2 + 1
3 + · · ·+ 1
z = C + lx
10 JEFFREY C. LAGARIAS
Euler evaluates N = 1.78106 and says he cannot connect it to any number he knows.
He then gives several new formulae for γ, and tests their usefulness for calculating its
value, comparing the values obtained numerically with the v alue 0.57721 56649 01532 5
that he previously obtained. His ﬁrst new formula in Sect. 6 i s
1 −γ = 1
2 (ζ(2) − 1) + 1
3 (ζ(3) − 1) + 1
4 (ζ(4) − 1) + · · ·
Using the ﬁrst 16 terms of this expansion, he ﬁnds γ ≈ 0, 57721 6 9. He ﬁnds several
other formulas, including, in Sect. 15, the formula
1 − log 3
2 −γ = 1
3 · 22 (ζ(3) − 1) + 1
5 · 24 (ζ(5) − 1) + 1
7 · 26 (ζ(7) − 1) + · · ·,
from which he ﬁnds γ ≈ 0.57721 56649 017 91 3, a result accurate to 12 places. He
concludes the paper with a list of eight formulas relating Eu ler’s constant, log 2, and
even and odd zeta-values. One striking formula (number VII) , involving the odd zeta
values is
γ = log 2 −
∞∑
k=1
ζ(2k + 1)
(2k + 1)22k.
In another 1776 paper [112, E629] ( The expansion of the integral formula
∫
∂x( 1
1−x +
1
ℓx ) with the term extended from x = 0 to x = 1), which was not published until 1789,
Euler further investigated the integral formula (2.2.10) f or his constant. He denotes its
value by n, and says:
the numbern, [...] which is found to be approximately 0 , 57721 56649 01532 5,
whose value I have been able in no way to reduce to already know n tran-
scendental measures; therefore, it will hardly be useless t o try to resolve
the formula in many diﬀerent ways. 7
He then ﬁnds several expansions for related integrals. One o f these starts from the
identity, valid for m,n ≥ 0,
∫ 1
0
xm −xn
logx dx = log
(m + 1
n + 1
)
,
and from this he deduces, for n ≥ 1, that
∫ 1
0
(1 −x)n
logx dx = log


n∏
j=0
(j + 1)(−1)j
(
n
j
)

.
This formula gives the moments of the measure x
log(1−x)dx on [0, 1].
istum numerum C[:= γ] esse logarithmum hyperbolicum cuiuspiam numeri notabili s, quem statuamus
= N , ita ut sit C = log N , et summa illius seriei inﬁnitae aequeture logarithmo nume ri N x, under operae
pretium erit in valorem huius numeri N inquirerre, quem quidem suﬃciet ad quinque vel fex ﬁguras
decimales deﬁniuisse, quoniam hinc non diﬃculter iduicari poterit, num cum quopiam numero cogito
conueniat nec ne.” [Translation: Jordan Bell]
7“numerus n [...], et quem per approximationem olim inveni esse = 0 , 5772156649015325, cuius val-
orem nullo adhuc modo ad mensuras transcendentes iam cogita s redigere potui; unde haud inutile erit
resolutionem huius formulae propositae pluribus modis ten tare.”[Translation: Jordan Bell]
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 11
