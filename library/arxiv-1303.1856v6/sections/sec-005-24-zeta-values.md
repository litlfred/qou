---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-005-24-zeta-values
section_title: "Zeta values"
section_number: 2.4
pages: 13-22
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
1720’s Euler was shown problems on the summation of inﬁnite s eries of arithmetical func-
tions, including in particular the sums of inverse k-th powers of integers. The problem of
ﬁnding a closed form expression for this value, ζ(2), became a celebrated problem, called
“The Basel Problem.” The Basel problem had been raised by Pie tro Mengoli (1628-1686)
in his 1650 book on the arithmetical series arising in geomet rical quadratures (see [215],
[126]). In that book Mengoli [217, Prop. 17] summed in closed form the series of (twice
the) inverse triangular numbers
∞∑
n=1
1
n(n + 1) = 1
2 + 1
6 + 1
12 + · · · = 1,
which is a telescoping sum. The problem became well known bec ause it was also raised by
Johann Bernoulli’s older brother Jacob (also called James o r Jacques) Bernoulli (1654–
1705), earlier holder of the professorship of mathematics a t the University of Basel. He
wrote a book on inﬁnite series ([29]) in 1689; and several add itional works on them. A
collection of this work appeared posthumously in 1713 [30]. He could tell that the sum
of inverse squares converged to a value between 1 and 2, using the triangular numbers,
via
1<
∞∑
n=1
1
n2 < 2
( ∞∑
n=1
1
n(n + 1)
)
= 2
∞∑
n=1
(1
n − 1
n + 1
)
= 2.
He was unable to relate this value to known constants, and wro te ([30, art. XVII, p.
254]):
And thus by this Proposition, the sums of series can be found w hen the
denominators are either triangular numbers less a particul ar triangular
number or square numbers less a particular square number; by [the results
of art.] XV, this happens for pure triangular numbers, as in t he series
1
1 + 1
3 + 1
6 + 1
10 + 1
15 &c., while on the other hand, when the numbers are
pure squares, as in the series 1
1 + 1
4 + 1
9 + 1
16 + 1
25 &c., it is more diﬃcult
than one would have expected, which is noteworthy. If someon e should
succeed in ﬁnding what till now withstood our eﬀorts and commu nicate
it to us, we would be much obliged to them. 10
Here he says that if a ≥ 1 is an integer and the denominators range over n(n + 1) −
a(a + 1) or alternatively n2 −a2, with n ≥ a + 1, then he can sum the series, but he
cannot sum the second series when a = 0.
10“Atque ita per hanc Propositionem, inveniri possunt summae serierum, cum denominatores sunt vel
numeri Trigonales minuti alio Trigonali, vel Quadrati minu ti alio Quadrato; ut & per XV. quando sunt
puri Trigonales, ut in serie 1
1 + 1
3 + 1
6 + 1
10 + 1
15 &c. at, quod notatu dignum, quando sunt puri Quadrati,
ut in serie 1
1 + 1
4 + 1
9 + 1
16 + 1
25 &c diﬃcilior est, quam quis expectaverit, summae pervestig atio, quam
tamen ﬁnitam esse, ex altera, qua manifesto minor est, colli gimus: Si quis inveniat nobisque communicet,
quod industriam nostram elusit hactenus, magnas de nobis gr atias feret.”[Translation: Jordan Bell]
14 JEFFREY C. LAGARIAS
Euler solved the Basel problem by 1735 with his famous result that
ζ(2) = π2
6 .
Euler’s ﬁrst contributions on the Basel problem involved ge tting numerical approxima-
tions ofζ(2). In [90, E20], written in 1731, integrating his represen tation for the harmonic
numbers led to a representation (in modern terms)
∫ 1
0
dx
x
∫ x
0
1 −tn
1 −t dt =
n∑
j=1
1
j2.
By a series acceleration method he obtained the formula
ζ(2) = (log 2) 2 +
∞∑
n=1
1
2n−1n2,
in which the ﬁnal sum on the right is recognizable as the dilog arithm value 2 Li2( 1
2 ). Euler
used this formula to calculate ζ(2) ≈ 1.64492 4, cf. Sandifer [267]. He next obtained
a much better approximation using Euler summation (the Eule r-Maclaurin expansion).
He announced his summation method in [91, E25] in 1732, and ga ve details in [94, E47],
a paper probably written in 1734. In this paper he computed Be rnoulli numbers and
polynomials, and also applied his summation formula to obta in ζ(2) and ζ(3) to 20
decimal places.
In December 1735, in [92, E41], published in 1740, Euler gave three proofs that ζ(2) =
π2
6 . The most well known of these treated sin x as though it were a polynomial with
inﬁnitely many roots at ±π, ±2π, ±3π, · · · . He combines these roots in pairs, and asserts
the inﬁnite product formula
sinx
x =
(
1 − x2
π2
)(
1 − x2
4π2
)(
1 − x2
9π2
)
· · ·, (2.4.1)
He then equates certain algebraic combinations of coeﬃcien ts of the Taylor series expan-
sion at x = 0 on both sides of the equation. The right side coeﬃcients gi ve the power
sums of the roots of the polynomials. Writing these Taylor co eﬃcients as 1 −αx2 +βx4 −
γx6 +... , he creates algebraic combinations giving the power sums of the roots, in eﬀect
obtaining11
1
π2ζ(2) = α
1
π4ζ(4) = α2 − 2β
1
π6ζ(6) = α3 − 3αβ + 3γ,
and so on. Now the coeﬃcients α,β,γ may be evaluated as rational numbers from the
power series terms of the expansion of sinx
x which Euler computes directly. In this way
he determined formulas for ζ(2n) for 1 ≤n ≤ 6. He also evaluated by a similar approach
alternating sums of odd powers, obtaining in Sect. 10 the res ult of Leibniz (1646–1716)
that
∞∑
k=0
(−1)k 1
2k + 1 = π
4.
He views this as conﬁrming his method, saying:
11Euler only writes down the right sides of these equations.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 15
And indeed this is the same series discovered some time ago by Leibniz,
by which he deﬁned the quadrature of the circle. From this, if our method
should appear to some as not reliable enough, a great conﬁrma tion comes
to light here; thus there should not be any doubt about the res t that will
be derived from this method. 12
In Sect. 12 he obtained a parallel result for cubes,
∞∑
k=0
(−1)k 1
(2k + 1)3 = π3
32.
These proofs are not strictly rigorous, because the inﬁnite product expansion is not
completely justiﬁed, but Euler makes some numerical cross- checks, and his formulas
work. Euler was sure his answer was right from his previous nu merical computations. In
this same paper he gives two more derivations of the result, s till susceptible to criticism,
based on the use of inﬁnite products.
We note that directly equating power series coeﬃcients on bo th sides of (2.4.1), for
the the 2n-th coeﬃcient would give the identity
(−1)n
(2n + 1)! = (−1)n
π2n
∑
1≤m1<m2<···<mn
1
m2
1m2
2 · · ·m2n
.
The sum on the right hand side is the multiple zeta value ζ(2, 2,..., 2) (using n copies of
2, see (2.4.5) below), and the case n = 1 gives ζ(2). Relations like this may have inspired
Euler’s later study of multiple zeta values.
Euler communicated his original proof to his correspondent s Johann Bernoulli, Daniel
Bernoulli (1700–1782), Nicolaus Bernoulli (1687–1759) an d others. Daniel Bernoulli
criticized it on the grounds that sin πx may have other complex roots, cf. [21, Sec. 4],
[315, p. 264]. In response to this criticism Euler eventuall y justiﬁed his inﬁnite product
expansion for sin πx, obtaining a version that can be made rigorous in modern term s, cf.
Sandifer [267].
In a paper [95, E61] published in 1743, Euler obtained more re sults using inﬁnite
products, indicating how to derive formulas for ζ(2n), for all n ≥ 1, as well as for the
sums
[L(2n + 1,χ −4) :=]
∞∑
k=0
(−1)k 1
(2k + 1)2n+1,
for n ≥ 0. In this paper he studied the function ex =∑ ∞
n=0
xn
n! . He recalls his formula
for sins, as
s − s3
1 · 2 · 3 + s5
1 · 2 · 3 · 4 · 5 − · · · =s(1 − s2
π2 )(1 − s2
4π2 )(1 − s2
9π2 )(1 − s2
16π2 ) · · ·
Then he obtains the formula sin z = eiz−e−iz
2i , introducing the modern notation for e,
saying:
For, this expression is equal to es√−1−e−s√−1
2√−1 , wheree denotes that number
whose logarithm = 1, and
ez =
(
1 + z
n
) n
,
12“Atque haec est ipsa series a Leibnitio iam pridem prolata, qua circuli quadraturam deﬁniuit. Ex
quo magnum huius methodi, si cui forte ea non satis certa vide atur, ﬁrmamentum elucet; ita ut de
reliquis, quae ex hac methodo deriuabantur, omnino non lice at dubitari” [Trans: Jordan Bell]
16 JEFFREY C. LAGARIAS
with n being an inﬁnitely large number 13.
Now he introduces a new principle. He evaluates the followin g integrals, where p and q
are integers with 0 <p<q :
∫ 1
0
xp−1 +xq−p−1
1 +xq dx = π
q sin pπ
q
and ∫ 1
0
xp−1 −xq−p−1
1 −xq dx =
π cos pπ
q
q sin pπ
q
Expanding the ﬁrst integral as an indeﬁnite integral in powe r series in x, evaluating term
by term, and setting x = 1 he obtains the formula
π
q sin pπ
q
= 1
p + 1
q −p − 1
q +p − 1
2q −p + 1
2q +p + 1
3q −p − 1
3q +p + · · ·
and similarly for the second integral. Setting p
q =s, and rescaling, he obtains
π
sinπs = 1
s + 1
1 −s − 1
1 +s − 1
2 −s + 1
2 +s + 1
3 −s − · · ·
and π cosπs
sinπs = 1
s − 1
1 −s + 1
1 +s − 1
2 −s + 1
2 +s − 1
3 −s + · · ·
By diﬀerentiating with respect to s, he obtains
π2 cosπs
(sinπs)2 = 1
s2 − 1
(1 −s)2 − 1
(1 +s)2 + 1
(2 −s)2 + 1
(2 +s)2 − 1
(3 −s)2 + · · ·
and
π2
(sinπs)2 = 1
s2 + 1
(1 −s)2 + 1
(1 +s)2 + 1
(2 −s)2 + 1
(2 +s)2 + · · ·
Now he substitutes s = p
q with 0 <p<q integers and obtains many identities. Thus
π2
q2(sin pπ
q )2 = 1
p2 + 1
(q −p)2 + 1
(q +p)2 + 1
(2q −p)2 + 1
(2q +p)2 + · · ·
Forq = 4 and p = 1 he obtains in this way
π2
8
√
2
= 1 − 1
32 − 1
52 + 1
72 + 1
92 − 1
112 − 1
132 + · · ·
and
π2
8 = 1 + 1
32 + 1
52 + 1
72 + 1
92 + 1
112 + · · ·
He observes that it is not diﬃcult to derive on like principle s the value ζ(2) = π2
6 . (This
identity follows for example from the observation that the s eries above is (1 − 1
22 )ζ(2).)
He concludes that one may continue diﬀerentiating in s to obtain formulas for various
series in n-th powers, and gives several formulas for the derivatives. In this way one
can obtain a formula for ζ(2n) that expresses it as a rational multiple of π2n. However
this approach does not make evident the closed formula for ζ(2n) expressed in terms of
Bernoulli numbers (given below as (2.4.2)).
In a paper [96, E63], published in 1743, Euler gave a new deriv ation of ζ(2) = π2
6 ,
using standard methods in calculus involving trigonometri c integrals, which is easily
13“Haec enim expressio aequivalet isti es√ − 1−e− s√ − 1
2√−1 denotante e numerorum, cujus logarithmus est
= 1, & cum sit ez =
(
1 + z
n
) n
existente n numero inﬁnito, ” [Translation: Jordan Bell]
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 17
made rigorous by today’s standards. He takes s to be arclength on a circle of radius 1
and sets x = sins so that s = arcsinx. He observes x = 1 corresponds to s = π
2 and here
he uses the symbol π with its contemporary meaning :
It is clear that I employ here the letter π to denote the number of Ludolf
van Ceulen 3.14159265...14
Here Euler refers to Ludolf van Ceulen (1540-1610), who was a professor at Leiden
University and who computed π to 35 decimal places. In his calculations Euler works
with diﬀerentials and writes ds = dx√1−xx , so that s =
∫ dx√1−xx . Multiplying these
expressions gives
sds = dx√1 −xx
∫ dx√1 −xx.
He integrates both sides from x = 0 to x = 1. The left side is
∫ π
2
0 sds = ππ
8 . For the right
side, he uses the binomial theorem
1√1 −xx [= (1 −xx)− 1
2 ] = 1 + 1
2x2 + 1 · 3
2 · 4x4 + 1 · 3 · 5
2 · 4 · 6x6 + etc.
In fact this expansion converges for |x|< 1. Euler integrates it term by term to get
∫ dx√1 −xx =x + 1
2 · 3x3 + 1 · 3
2 · 4 · 5x5 + 1 · 3 · 5
2 · 4 · 6 · 7x7 + etc.
He then obtains
sds = xdx√1 −xx + 1
2 · 3
x3dx√1 −xx + 1 · 3
2 · 4 · 5
x5dx√1 −xx + 1 · 3 · 5
2 · 4 · 6 · 7
x7dx√1 −xx + etc.
Integrating from x = 0 to x = 1 would give
ππ
8 =
∫ 1
0
xdx√1 −xx + 1
2 · 3
∫ 1
0
x3dx√1 −xx + 1 · 3
2 · 4 · 5
∫ 1
0
x5dx√1 −xx + etc.
The individual terms on the right can be integrated by parts
∫ xn+2dx√1 −xx = n + 1
n + 2
∫ xndx√1 −xx − xn+1
n + 2
√
1 −xx.
When integrating from x = 0 to x = 1, the second term on the right vanishes and Euler
gives a table
∫ 1
0
xdx√1 −xx = 1 −
√
1 −xx = 1
∫ 1
0
x3dx√1 −xx = 2
3
∫ 1
0
xdx√1 −xx = 2
3
∫ 1
0
x5dx√1 −xx = 4
5
∫ 1
0
x3dx√1 −xx = 2 · 4
3 · 5
∫ 1
0
x7dx√1 −xx = 6
7
∫ 1
0
x5dx√1 −xx = 2 · 4 · 6
3 · 5 · 7
∫ 1
0
x9dx√1 −xx = 8
9
∫ 1
0
x7dx√1 −xx = 2 · 4 · 6 · 8
3 · 5 · 7 · 9
14“Il est clair que j’emplois la lettre π pour marquer le nombre de LUDOLF ` a KEULEN 3,14159265
etc.”
18 JEFFREY C. LAGARIAS
Substituting these values in the integration above yields
ππ
8 = 1 + 1
3 · 3 + 1
5 · 5 + 1
7 · 7 + 1
9 · 9 + etc.
This gives the sum of reciprocals of odd squares, and Euler ob serves that multiplying by
1
4 gives
1
4 + 1
16 + 1
36 + 1
64 + etc.
from which follows
ππ
6 = 1 + 1
4 + 1
9 + 1
16 + · · ·
This proof is rigorous and unarguable.
He goes on to evaluate sums of larger even powers by the same me thods, and gives a
table of explicit evaluations for ζ(2n) for 1 ≤n ≤ 13, in the form
[ζ(2n) =] 22n−1
(2n + 1)!C2nπ2n.
In this expression, he says part of the formula is known and ex plainable, and that the
remaining diﬃculty is to explain the nature of the fractions [ C2n] which take values of
a diﬀerent character:
1
2
1
6
1
6
3
10
5
6
691
210
35
2 etc.
He says that he has two other methods for ﬁnding these numbers , whose nature he does
not specify. As we know, these involve Bernoulli numbers.
In this same period, around 1737, not published until 1744, E uler [99, E72] obtained
the “Euler product” expansion of the zeta function. In [99, T heorem 8] he proved:
The expression formed from the sequence of prime numbers
2n · 3n · 5n · 7n · 11n · etc.
(2n − 1)(3n − 1)(5n − 1)(7n − 1)(11n − 1) etc.
has the same value as the sum of the series
1 + 1
2n + 1
3n + 1
4n + 1
5n + 1
6n + 1
7n + etc.15
This inﬁnite product formula for ζ(n) supplies in principle another way to approximate
the values ζ(n) for n ≥ 2, using ﬁnite products.
Euler made repeated attempts throughout his life to ﬁnd clos ed forms for the odd
zeta values, especially ζ(3). In a 1739 paper [101, E130], not published until 1750, he
developed partial fraction decompositions and a method equ ivalent to Abel summation.
In particular, letting θ(s) = ∑ ∞
n=0
1
(2n+1)s and φ(s) = ∑ ∞
n=1
(−1)n−1
ns , he obtained the
formula
φ(1 − 2m) = (−1)m−12 · (2m − 1)!
π2m θ(2m)
for m = 1, 2, 3, 4, in which the left side is determined as the Abel sum
φ(m) := lim
x→1−
∞∑
n=1
(−1)n−1xn
nm ;
in fact the function φ(s) is Abel summable for all s ∈ C.
15“Si ex serie numerorum primorum sequens formetur espressio 2n·3n ·5n·7n·11n·etc.
(2n−1)(3n −1)(5n−1)(7n −1)(11n −1) etc.
erit eius aequalis summae huius seriei 1 + 1
2n + 1
3n + 1
4n + 1
5n + 1
6n + 1
7n + etc. ′′ [Translation: David
Pengelley [244], [245].] Here n is an integer.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 19
In a paper written in 1749 [105, E352], not presented until 17 61, and published in
1768, Euler derived the functional equation for the zeta fun ction at integer points, and
he conjectured
φ(1 −s)
φ(s) = −Γ(s)(2s − 1) cosπs
2
(2s−1 − 1)πs .
He apparently hoped to use this functional relation to deduc e a closed form for the odd
zeta values, including ζ(3), and says:
As far as the [alternating] sum of reciprocals of powers is co ncerned,
1 − 1
2n + 1
3n − 1
4n + 1
5n − 1
6n + &c
I have already observed the sum [ φ(n)] can be assigned a value only when
n is even and that when n is odd, all my eﬀorts have been useless up to
now.16
In his 1755 book on diﬀerential calculus Euler [103, E212, Par t II, Chap. 6, Arts. 141-
153] gave closed forms for ζ(2n) explicitly expressed in terms of the Bernoulli numbers.
These are equivalent to the modern form
ζ(2n) = ( −1)n+1B2n(2π)2n
2(2n!) . (2.4.2)
He also used his summation formula to numerically evaluate t he sums using divergent
series, as follows. To estimate ζ(2) he considers the ﬁnite sums
s = 1 + 1
4 + 1
9 + · · · + 1
x2,
where x is ﬁxed, and obtains the summation
s =C − 1
x + 1
2x2 − |B2|
x3 + |B4|
x5 − |B6|
x7 + · · ·, (2.4.3)
where the constant C is to be determined by ﬁnding all the other terms at one value
of x. Choosing x = ∞ we have s = ζ(2) and the summation formula formally gives
s =C =ζ(2). On setting x = 1, the ﬁnite sum gives s = 1, therefore one has, formally,
C = 1 + 1 − 1
2 + |B2| − |B4| + |B6| − · · ·
The right side of this expression is a divergent series and Eu ler remarks:
But this series alone does not give the value of C, since it diverges
strongly. Above [Section 125] we demonstrated that the sum o f the se-
ries to inﬁnity is ππ
6 ; and therefore setting x = ∞ and s = ππ
6 , we have
C = ππ
6 , because then all other terms vanish. Thus it follows that
1 + 1 − 1
2 + |B2| − |B4| + |B6| − · · · = ππ
6 .17
16“A l’´ egard des s´ eries r´ eciproques des puissances
1 − 1
2n + 1
3n − 1
4n + 1
5n − 1
6n + &c
j’ai d´ ej` a observ´ e, que leurs sommes ne sauroient ˆ etre assign´ ees que lorsque l’exposantn est un nombre
entier par, & que pour les cas ou n est un nombre entier impair, tous mes soins ont ´ et´ e jusqu’ici inutiles.”
17“quae series autem cum sit maxime divergens, valorem consta ntis C[:= ζ(2)] non ostendit. Quia
autem supra demonstavimus summam huius seriei in inﬁnitum c ontinuatae esse = ππ
6 ; facto x = ∞ , si
ponatur s = ππ
6 , ﬁet C = ππ
6 , ob reliquos terminos omnes evanescentes. Erit ergo 1 + 1 − 1
2 + U − B +
C − D + E − &c = ππ
6 . ” [Translation: David Pengelley [244, Sec. 148], [245]]
20 JEFFREY C. LAGARIAS
Euler’s idea is to use these divergent series to obtain good n umerical approximations to
C by substituting a ﬁnite value of x and to add up the terms of the series “until it begins
to diverge”, i.e. to truncate it according to some recipe. We do not address the question
of what rule Euler used to determine where to truncate. This p rocedure has received
modern justiﬁcation in the theory of asymptotic series, cf. Hardy [156], Hildebrand [166,
Sec. 5.8], [81, Sec 6.4]. By taking large x one can get arbitrarily accurate estimates
(for some functions). If the series is alternating, one may s ometimes estimate the error
as being no larger than the smallest term. Euler demonstrate s in this particular case
how to ﬁnd the value C = π2
6 numerically using the value x = 10, with s =∑ 10
i=1
1
n2 , by
truncating the expansion (2.4.3) after power 1
x17 , obtainingC ≈ 1, 64493 40668 48226 430.
He writes:
And this number is at once the value of the expression π2
6 , as will be
apparent by doing the calculation with the known value of π. Whence
it is at once understood that even though the series [ |B2|, |B4|, |B6| · · ·]
diverges, still the true sum is produced. 18.
Euler also applies this method to the odd zeta values, obtain ing numerical approxima-
tions for all zeta values up to ζ(15), in particular ζ(3) ≈ π3
25.79436 . He also (implicitly)
introduces in Sec. 153 a “Bernoulli function” b(z) which interpolates at integer values
the variable z his version of the even Bernoulli numbers, i.e.
b(n) = |B2n| = (−1)n+1B2n, n ∈ Z≥1.
Euler remarks:
The series of Bernoulli numbers [ |B2|, |B4|, |B6|, · · · ] however irregular,
seem to be interpolated from this source; that is, terms cons tituted in
the middle of two of them can be deﬁned: for if the middle term l ying
between the ﬁrst A and the second B, corresponding to the index 1 1
2 were
=p, then it would certainly be
1 + 1
23 + 1
33 + &tc = 22p
1 · 2 · 3π3
and hence
p = 3
2π3 (1 + 1
23 + 1
33 + &c) = 0, 05815 227.19
That is, Euler shows the interpolating value p :=b( 3
2 ) is related to ζ(3), by the relation
p = 3
2
ζ(3)
π3 ,
and he ﬁnds the numerical value p ≈ 0.05815227. He similarly obtains a value for b( 5
2 )
in terms of ζ(5).
In a 1771 paper, published in 1776, Euler [109, E477] ( “Meditations about a singular
type of series” ) introduced multiple zeta values and with them obtained ano ther formula
forζ(3). He had considered this topic much earlier. In Dec. 1742 G oldbach wrote Euler
18“Hicque numerus simul est valor expressionis ππ
6 , quemadmodem ex valore ipsius π cogito calculum
institutenti patebit. Unde simul intelligitur, etiamsi se ries A, B, C & c. divergat, tamen hoc modo veram
prodire summan.” [Translation: Jordan Bell]
19“Ex hoc fonte series numerorum Bernoulliarum 1
U
2
B
3
C [· · ·] quantumvis irregularis videatur inter-
polari, seu termini in medio binorum quorumcunque constitu ti assignari poterunt; se enim terminus
medium interiacens inter primum A and secundum B, sue indici 1 1
2 , respondens fuerit = p; erit utique
1 + 1
23 + 1
33 + &tc. = 22p
1·2·3 π3 ideoque p = 3
2π3 (1 + 1
23 + 1
33 + &c) = 0 , 05815227.” [Translation: Jordan
Bell]
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 21
a letter about multiple zeta values, and they exchanged seve ral further letters on their
properties. The 1771 paper recalls this correspondence wit h Goldbach, and considers
the sums, for m,n ≥ 1 involving the n-harmonic numbers
Sm,n :=
∞∑
k=1
Hk,n
km =
∑
k≥1

 ∑
1≤l≤k
1
kmln

 =
∑
l≥1
∑
k≥l
( 1
kmln
)
. (2.4.4)
Euler lets
∫ 1
zm denote ζ(m) and lets
∫ 1
zm ( 1
z )n denote the sum Sm,n. He considers all
values 1 ≤ m,n ≤ 8. This includes divergent series, since all sums S1,n are divergent.
The modern deﬁnition of multiple zeta values, valid for posi tive integers (a1,...,a k) with
a1 ≥ 2, is
ζ(a1,a 2,...,a k) =
∑
n1>n2>···>nk>0
1
na1
1 na2
2 · · ·nak
k
. (2.4.5)
In this notation (2.4.4) expresses the identities (valid fo r m ≥ 2,n ≥ 1)
Sm,n =ζ(n +m) +ζ(m,n ).
Euler presents three methods for obtaining identities, and establishes a number of addi-
tional identities for each range m +n =j for 2 ≤j ≤ 11. For j = 3 he obtains
S2,1 = 2ζ(3).
This is equivalent to
ζ(3) = ζ(2, 1) = 1
2
( ∞∑
k=1
Hk
k2
)
.
Being thorough, Euler also treats cases m = 1 where the series diverge, and observes
that for j = 2 he cannot derive useful identities.
In a 1772 paper [108, E432] (“ Analytical Exercises”), published in 1773, Euler obtained
new formulas for values ζ(2n + 1) via divergent series related to the functional equation
for the zeta function. As an example, in Sect. 6 he writes, tre atingn as a positive integer
and ω as an inﬁnitely small quantity, the formula
1 + 1
3n+ω + 1
5n+ω + · · · = −1
2 cos(n+ω
2 π)
πn+ω
1 · 2 · · ·(n − 1 +ω)
(
1 − 2n−1+ω + 3n−1+ω − etc
)
.
Here the right side contains a divergent series. In Sect. 7, h e in eﬀect takes a derivative
in ω and obtains, for example in the case n = 3, the formula
1 + 1
33 + 1
53 + 1
73 + etc. = −π2
2 (22 log 2 − 32 log 3 + 42 log 4 − 52 log 5 + etc.
)
The right side is another divergent series, which he names
Z := 22 log 2 − 32 log 3 + 42 log 4 − 52 log 5 + 62 log 6 − 72 log 7 + etc.
He applies various series acceleration techniques on this d ivergent series, compare the
discussion of divergent series in Section 2.5 below. In Sect . 20 he transforms Z into a
rapidly convergent series,
Z = 1
4 − απ2
3 · 4 · 22 − βπ 4
5 · 6 · 24 − γπ 6
7 · 8 · 26 − δπ8
9 · 10 · 28 − ǫπ10
11 · 12 · 210 − etc.
In his notation ζ(2) = απ2,ζ(4) = βπ 4 etc, so he thus obtains the valid, rapidly conver-
gent formula
7
8ζ(3) = π2
2
(1
4 −
∞∑
n=1
ζ(2n)
(2n + 1)(2n + 2)22n
)
.
22 JEFFREY C. LAGARIAS
After further changes of variable, he deduces in Sect. 21 the formula
1 + 1
33 + 1
53 + 1
73 + etc. = π2
4 log 2 + 2
∫ π
2
0
Φ log(sin Φ) dΦ.
This may be rewritten
7
8ζ(3) = π2
4 log 2 + 2
∫ π
2
0
x log(sinx)dx.
Euler notes also the “near miss” that a variant of the last int egral is exactly evaluable:
∫ π
2
0
log(sinx)dx = −π
2 log 2.
Euler continued to consider zeta values. In the 1775 paper [1 11, E597] (“ A new and
most easy method for summing series of reciprocals of powers ”), published posthumously
in 1785, he gave a new derivation of his formulas for the even z eta values ζ(2n). In the
1779 paper [113, E736], published in 1811, he studied the dil ogarithm function Li2(x) :=∑ ∞
n=1
xn
n2 . In Sect. 4 he establishes the functional equation
Li2(x) +Li2(1 −x) = π2
6 − (logx)(log(1 −x)).
The special case x = 0 of this functional equation gives again ζ(2) = π2
6 . Euler deduces
several other functional equations for the dilogarithm, an d by specialization, a number
of new series identities.
