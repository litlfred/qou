---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-006-25-summing-divergent-series-the-euler-gompertz-c
section_title: "Summing divergent series: the Euler-Gompertz constant"
section_number: 2.5
pages: 22-27
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
of his investigations Euler encountered many divergent ser ies. His work on divergent
series was a by-product of his aim to obtain accurate numeric al estimates for the sum
of various convergent series, and he learned and developed s ummability methods which
could be applied to both convergent and divergent series. By cross-checking predictions
of various summability methods he developed useful methods to sum divergent series.
Of particular interest here, Euler’s summation of a particu lar divergent series, the Wal-
lis hypergeometric series, produced an interesting new con stant, the Euler-Gompertz
constant.
Euler’s near contemporary James Stirling (1692–1770) deve loped methods of accelera-
tion of convergence of series by diﬀerencing, starting in 171 9, inﬂuenced by Newton’s work
([234, pp. 92-101]) on interpolation, see Tweddle [307]. Eu ler obtained Stirling’s 1730
book ( “ Diﬀerential methods and summation of series ”) ([291], translated in [308]) which
discussed inﬁnite series, summation, interpolation and qu adrature, in which Proposition
14 gives three examples of a method of accelerating converge nce of series of hyperge-
ometric type. On 8 June 1736 Euler wrote to Stirling, saying ( [308, p. 229], [306, p.
141]):
I searched all over for your excellent book on the method of di ﬀerences, a
review of which I had seen in the Acta Lipenses, until I have achieved my
desire. Now that I have read through it diligently, I am truly astonished
at the great abundance of excellent methods in such a small vo lume, by
which you show to sum slowly convergent series with ease and h ow to in-
terpolate progressions which are very diﬃcult to deal with. But especially
pleasing to me was Prop. 14 of Part I, in which you present a met hod
for summing so easily series whose law of progression is not e ven estab-
lished, using only the relation of the last terms; certainly this method
applies very widely and has the greatest use. But the demonst ration of
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 23
this proposition, which you seemed to have concealed from st udy, caused
me immense diﬃculty, until at last with the greatest pleasur e I obtained
it from the things which had gone before...
A key point is that Proposition 14 applies when the members an of the series satisfy linear
recurrence relations whose coeﬃcients are rational functi ons of the parameter n. This
point was not made explicit by Stirling. It is known that ther e exist counterexamples to
Proposition 14 otherwise (cf. Tweddle [308, pp. 229–233]). The convergence acceleration
method of Stirling is really a suite of methods of great ﬂexib ility, as is explained by Gosper
[136].20 Euler incorporated these ideas in his subsequent work. 21.
In a 1760 paper [104, E247] ( “On divergent series” ) Euler formulated his views on
the use and philosophy of assigning a ﬁnite value to some dive rgent series. This paper
includes work Euler had done as early as 1746. In it Euler pres ents four diﬀerent methods
for summing the particular divergent series
1 − 1 + 2 − 6 + 24 − 120 + · · ·[= 0! − 1! + 2! − 3! + 4! − 5! + · · ·], (2.5.1)
which he calls “Wallis’ hypergeometric series,” and shows t hey each give (approximately)
the same answer, which he denotes A. Barbeau and Leah [26] give a translation of the
initial, philosophical part of this paper, followed by a sum mary of the rest of its contents,
and Barbeau [27] gives a detailed exposition of Euler’s trea tment of this example.
The series (2.5.1) is termed “hypergeometric” because each term in the series is mul-
tiplied by a ratio which varies from term to term, rather than by a constant ratio as in
a geometric series. Series of this type appeared in the Schol ium to Proposition 190 in
Wallis’s 1656 book Arithmetica Inﬁnitorum [314]22.
Euler’s four methods were:
(1) [104, Sect. 13–16] The iteration of a series acceleratio n method involving a
diﬀerencing operation applied to this series. Euler iterate s four times, truncates
the resulting divergent series and obtains an approximatio n to its “sum” A of
A ≈ 38015/65536 = 0.58006...;
(2) [104, Sect. 17-18] The interpolation of solutions to the diﬀerence equation Pn+1 =
nPn + 1, with P1 = 1. Euler obtains the closed formula
Pn = 1 + (n − 1) + (n − 1)(n − 2) + (n − 1)(n − 2)(n − 3) + · · ·,
which is a ﬁnite sum for each n ≥ 1, and observes that substituting n = 0
formally gives the Wallis series. He considers interpolati on methods that rescale
Pn by an invertible function f (x) to obtain values f (Pn), and then attempts to
interpolate the value f (P0). For the choice f (x) = 1
x he obtains A ≈ 0.6 and for
f (x) = log x he obtains A ≈ 0.59966;
20Gosper [136, p.122] says: “We will be taking up almost exactl y where James Stirling left oﬀ, and
had he been granted use of a symbolic mathematics system such as MIT MACSYMA, Stirling would
probably have done most of this work before 1750.”
21We do not attempt to untangle the exact inﬂuence of Stirling’ s work on Euler. In the rest of his
1736 letter Euler explains his own Euler summation method fo r summing series. In a reply made 16 April
1738 Stirling tells Euler that Colin Maclaurin will be publi shing a book on Fluxions that has a similar
summation formula that he found some time ago. Euler replied on 27 July 1738 that “ Mr. Maclaurin
probably came upon his summation formula before me, and cons equently deserves to be named as its
ﬁrst discoverer. For I found that theorem about four years ag o, at which time I also described its proof
and application in greater detail to our Academy.” Euler als o states that he independently found some
summability methods in Stirling’s book, before he knew of it s existence ([306, Chap. 6]).
22This reference was noted by Carl Boehm, an editor of Euler’s C ollected Works, cf. [26, p. 157].
24 JEFFREY C. LAGARIAS
(3) [104, Sect. 19–20] The construction and solution of an as sociated diﬀerential
equation. Euler views the Wallis series as the special case x = 1 of the power
series
s(x) = 1 − 1!x + 2!x2 − 3!x3 + 4!x4 − 5!x5 + · · ·.
Although this series diverges for all nonzero x ∈ C, he observes that s(x) formally
satisﬁes a linear diﬀerential equation. This diﬀerential equ ation has a convergent
solution given by an integral with variable endpoint x, and by specializing it to
x = 1 he obtains an exact answer A. We discuss this method in detail below.
(4) [104, Sec. 21–25] The determination of a continued fract ion expansion for the
series s(x) given by the integral in (3). This is
s(x) = 1
1 + x
1 + x
1 + 2x
1 + 2x
1 + 3x
1 + 3x
1 + · · ·
(2.5.2)
This continued fraction is convergent at x = 1. Using it, he computes a good
numerical approximation, given in (2.5.8) below, to the ans werA.
.
In the third of four summation methods, Euler considers the s eries to be the “value”
at x = 1 of the asymptotic series
s(x) ∼
∞∑
n=0
(−1)nn!xn+1. (2.5.3)
He notes this series satisﬁes the inhomogeneous linear diﬀer ential equation
s′(x) + 1
x2s(x) = 1
x. (2.5.4)
He writes down an explicit solution to the diﬀerential equati on (2.5.4), namely
s(x) := e
1
x
∫ x
0
1
te− 1
tdt. (2.5.5)
The expansion of this integral near x = 0 has the asymptotic expansion (2.5.3). Euler
transforms the integral (2.5.5) into other forms. Using the change of variable v =e1− 1
t
he obtains
s(x) = e( 1
x −1)
∫ e1− 1
x
0
dv
1 − logv. (2.5.6)
He then obtains as his proposed summation for the divergent s eries the value
δ :=s(1) = e
∫ 1
0
1
te− 1
tdt =
∫ 1
0
dv
1 − logv. (2.5.7)
He numerically estimates this integral using the trapezoid al rule and obtainsδ ≈ 0.59637255.
Using his fourth method, in Sec. 25 Euler obtained a more prec ise numerical value for
this constant, ﬁnding
δ ≈ 0.59634 73621 237. (2.5.8)
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 25
The constant δ deﬁned by (2.5.7) is of some interest and we call it the Euler-Gompertz
constant, following Finch [116, Sect. 6.2]. This constant was earlier named the Gompertz
constant by Le Lionnais [203]. 23 Benjamin Gompertz (1779–1865) was a mathematician
and actuary who in 1825 proposed a functional model for appro ximating mortality tables,
cf. Gompertz [132],[133]. The Gompertz function and Gompertz distribution are named
in his honor. I have not located the Euler-Gompertz constant in his writings. However
Finch [116, Sect. 6.2.4] points out a connection of the Euler -Gompertz constant with a
Gompertz-like functional model.
The Euler-Gompertz constant has some properties analogous to Euler’s constant. The
integral representations for the Euler-Gompertz constant given by (2.5.5) and (2.5.6)
evaluated at x = 1 resemble the integral representations (2.2.9) and (2.2. 10) for Euler’s
constant. An elegant parallel was noted by Aptekarev [13],
γ = −
∫ ∞
0
logxe −xdx, δ =
∫ ∞
0
log(x + 1)e−xdx. (2.5.9)
There are also integral formulae in which both constants app ear, see (3.5.11) and (3.6.8).
In 1949 G. H. Hardy [156, p. 26] gave a third integral represen tation for the function
s(x), obtained by using the change of variable t = x
1+xw , namely
s(x) = x
∫ ∞
0
e−w
1 +xwdw.
Evaluation at x = 1 yields the integral representation
δ =
∫ ∞
0
e−w
1 +wdw. (2.5.10)
From this representation Hardy obtained a relation of δ to Euler’s constant given by
δ = −e
(
γ − 1 + 1
2 · 2! − 1
3 · 3! + 1
4 · 4! + · · ·
)
. (2.5.11)
One can also deduce from (2.5.10) that
δ = −eEi (−1) (2.5.12)
where Ei(x) is the exponential integral
Ei(x) :=
∫ x
−∞
et
tdt, (2.5.13)
which is deﬁned as a function of a complex variable x on the complex plane cut along
the nonnegative real axis. 24
Here we note that Euler’s integral (2.5.5) is transformed by the change of variable
t = 1
u to another simple form, which on replacing x by 1/x becomes
s( 1
x ) = ex
∫ ∞
x
e−u
u du =exE1(x). (2.5.14)
23Le Lionnais [203] gives no explanation or reference for his c hoice of name “Gompertz”.
24This is suﬃcient to deﬁne Ei(− 1). For applications the function Ei(x) is usually extended to positive
real values by using the Cauchy principal value at the point x = 0 where the integrand has a singularity.
The real-valued deﬁnition using the Cauchy principal value is related to the complex-analytic extension
by
Ei(x) := lim
ǫ→0+
1
2
(
Ei(x + ǫi) + Ei(x − ǫi)
)
.
.
26 JEFFREY C. LAGARIAS
Here E1(z) is the principal exponential integral , deﬁned for | argz| < π by a contour
integral
E1(z) :=
∫ ∞
z
e−u
u du, (2.5.15)
that eventually goes to + ∞ along the positive real axis, see [1, Chap. 5]. Choosing x = 1
yields the identity
E1(1) =
∫ ∞
1
e−t
t dt = δ
e. (2.5.16)
Further formulas involving the Euler-Gompertz constant ar e given in Sections 3.5, 3.6,
3.15 and 3.16.
Regarding method (4) above, Euler had previously done much w ork on continued
fractions in the late 1730’s in [97, E71] and in particular in his sequel paper [100, E123],
in which he expands some analytic functions and integrals in continued fractions. This
work of Euler is discussed in the book of Khrushchev [175], wh ich includes an English
translation of [100]. In 1879 E. Laguerre [193] found an anal ytic continued fraction ex-
pansion for the principal exponential integral, which coin cides withe−xs(1/x)by (2.5.14),
obtaining ∫ ∞
x
e−t
t dt = e−x
x + 1 − 1
x + 3 − 1
x+5
4 −
1
4
x+7
9 −
1
9
x+9
16 − · · ·
. (2.5.17)
Laguerre noted that this expansion converges for positive r ealx. His expansion simpliﬁes
to25
∫ ∞
x
e−t
t dt = e−x
x + 1 − 12
x + 3 − 22
x + 5 − 32
x + 7 − 42
x + 9 − · · ·
, (2.5.18)
which is the form in which it appears in Wall [313, (92.7)]. On taking x = 1 it yields
another continued fraction for the Euler-Gompertz constan t,
δ =e
∫ ∞
1
e−t
t dt = 1
2 − 12
4 − 22
6 − 32
8 − 42
10 − · · ·
. (2.5.19)
In his great 1894 work T. J. Stieltjes ([289], [290]) develop ed a general theory for
analytic continued fractions representing functions F (x) given by
∫ ∞
0
dΦ(u)
x+u , which takes
25This form of fraction with minus signs between convergents i s often called a J-continued fraction,
see Wall [313, p. 103].
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 27
the form ∫ ∞
0
dΦ(u)
x +u = 1
a1x + 1
a2 + 1
a3x + 1
a4 + 1
a5x + 1
a6 + · · ·
. (2.5.20)
for positive real an. He formulated the (Stieltjes) moment problem for measures on the
nonnegative real axis, and related his continued fractions to the moment problem. In
the introduction of his paper he speciﬁcally gives Laguerre ’s continued fraction (2.5.18)
as an example, and observes that it may be converted to a conti nued fraction in his form
(2.5.20) with a2n−1 = 1 and a2n = 1
n. On taking x = 1 his converted fraction is closely
related to Euler’s continued fraction (2.5.2). Stieltjes n otes that his theory extends the
provable convergence region for Laguerre’s continued frac tion (2.5.18) to all complex x,
excluding the negative real axis. In [289, Sect. 57] he remar ks that associated measure
in the moment problem for this continued fraction must be unb ounded, and in [289,
Sect. 62] he obtains a generalization of (his form of) Laguer re’s continued fraction to
add extra parameters; cf. Wall [313, eqn. (92.17)].
It is not known whether the Euler-Gompertz constant is ratio nal or irrational. How-
ever it has recently been established that at least one of γ and δ is transcendental, as
presented in Section 3.16.
