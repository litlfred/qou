---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-022-315-diophantine-approximations-to-eulers-constan
section_title: "Diophantine approximations to Euler's constant"
section_number: 3.15
pages: 65-73
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
nal or irrational? This is unknown.
One can empirically test this possibility by obtaining good rational approximations
to Euler’s constant. The early calculations of Euler’s cons tant were based on Euler-
Maclaurin summation. In 1872 Glaisher [128] reviewed earli er work on Euler’s constant,
which included his own 1871 calculation accurate to 100 plac es ([127]) and uncovered
a mistake in an earlier calculation of Shanks. In 1878 the ast ronomer J. C. Adams [2]
determinedγ to 263 places, again using Euler-Maclaurin summation, an en ormous labor
done by hand. In 1952 J. W. Wrench, Jr [318], using a desk calcu lator, obtained γ to
328 places. In 1962 Knuth [179] automated this approach and o btained Euler’s constant
to 1272 places with an electronic computer. However this rec ord did not last for long. In
1963 D. W. Sweeney [292] introduced a new method to compute Eu ler’s constant, based
on the integral representation
γ =
∞∑
k=1
(−1)k−1nk
k!k −
∫ ∞
n
e−u
u du − logn,
By making a suitable choice of n in this formula, Sweeney obtained 3566 digits of γ. The
following year Beyer and Waterman [37] used a variant of this method to compute γ to
7114 places, however only the initial 4879 digits of these tu rned out to be correct, as
determined by later computations. In 1977 Brent [42] used a m odiﬁcation of this method
to compute γ and eγ to 20700 places. In 1980 Brent and McMillan [44] formulated n ew
algorithms based on the identity
γ = U (n)
V (n) − K0(2n)
I0(2n),
whose right hand side contains for ν = 0 the modiﬁed Bessel functions
Iν(z) :=
∞∑
k=0
(z
2 )ν+2k
k!Γ(ν +k + 1) and K0(z) := − ∂
∂νIν(z)|ν=0,
and
U (n) :=
∞∑
k=0
(nk
k!
) 2
(Hk − logn),
V (n) := I0(2n) =
∞∑
k=0
(nk
k!
) 2
.
The second term 0 < K0(2n)/I0(2n) < πe−4n can be made small by choosing n large,
hence γ is approximated by U (n)
V (n) , choosing n suitably (their Algorithm B1). With this
algorithm they computed both γ andeγ to 30000 places. They also determined the initial
66 JEFFREY C. LAGARIAS
part of the ordinary continued fraction expansions of both γ andeγ, and established the
following result.
Theorem 3.15.1. (Brent and McMillan 1980)
(1) If γ = m0
n0
is rational, with m0,n 0 ∈ Z>0 then its denominator n0 > 1015000.
(2) If eγ = m1
n1
is rational, with m1,n 1 ∈ Z>0 then its denominator n1> 1015000.
Proof. We follow Brent [42]. For any real number θ Theorem 17 of Khinchin [174] states:
if pn
qn
is an ordinary continued fraction convergent for θ then |qnθ −pn| ≤ | qθ −p| for
all integers p and q with 0 < |q| ≤ qn. It therefore suﬃces to ﬁnd a convergent pn
qn with
qn> 1015000 such that θ ⁄= pn
qn , and the latter inequality holds if qn+1 exists. □
The continued fraction expansion of γ begins
γ = [0; 1, 1, 2, 1, 2, 1, 4, 3, 13, 5, 1, 1, 8, 1, 2, 4, 1, 1, 40, 1, 11, 3, 7, 1, 7, 1, 1, 5, 1, 49, 4,... ],
see [274, Sequence A002852]. Brent and McMillan also comput ed various statistics for
the initial part of this continued fraction, concerning the number of partial quotients of
diﬀerent sizes of the initial continued fractions of γ and of eγ, in order to test whether γ
behaves like a “random” real number. They found good agreeme nt with the predicted
limiting distribution of partial quotients for a random rea l number θ = [a0,a 1,a 2, · · ·].
It is a theorem of Kuz’min that the distribution of the j-th partial quotient Prob[aj =k]
rapidly approaches the Gauss-Kuz’min distribution
p(k) := log 2(1 + 1
k ) − log2(1 + 1
k + 1 ),
as j → ∞, see Khinchin [174, III.15].
Diophantine approximations to γ can be extracted from various series expansions for
γ involving rational numbers. In 1910 Vacca [309] found the ex pansion
γ =
∞∑
k=1
(−1)k ⌊log2k⌋
k
=
(1
2 − 1
3
)
+ 2
(1
4 − 1
5 + 1
6 − 1
7
)
+ 3
(1
8 − 1
9 + · · · − 1
15
)
+ · · ·.
Truncating this expansion at k = 2m − 1 gives approximations pm
qm
to γ satisfying
0<γ − pm
qm
≤ 4(logm + 1)
m .
In 2010 Sondow [279] gave reﬁnements of this expansion yield ing approximations with
a convergence rate O( logm
mr ) for an arbitrary but ﬁxed r ≥ 2. However approximations
of these types fall far short of establishing irrationality of γ, since the denominators qm
grow exponentially with m.
Much recent work on Diophantine approximation of explicit c onstants θ has focused
on ﬁnding a series of rational approximations un
vn with the properties:
(1) Each sequence un,vn separately satisﬁes the same linear recurrence with coeﬃ-
cients that are polynomials in the ring Z[n], where n is the recurrence parameter.
(2) The initial conditions for the recurrences un,vn are rational, so that both se-
quences consist of rational numbers.
(3) One has un
vn →θ as n → ∞.
We give examples of such recurrences below, e.g. (3.15.1). F or such sequences the
power series U (z) = ∑ ∞
n=1unzn resp. V (z) = ∑ ∞
n=1vnzn will each (formally) satisfy a
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 67
homogeneous linear diﬀerential equation DF (z) = 0 in the z-variable, whose coeﬃcients
are polynomials in Q[z], i.e. the operator D has the form
D =
n∑
j=0
Rj(z) dj
dzj.
We will refer to such a sequence of approximations satisfyin g (1), (2) as being of H-type,
and will call any real number obtainable as a limit of such app roximations an elementary
H-period. More generally, the ring HP of H-periods will be the ring generated over Q
by elementary H-periods33. The ring HP is clearly countable, and its possible relations
to rings of periods P or exponential periods EP discussed in Section 3.14 remain to be
determined.
It turns out to be useful to single out a subclass of such numbe rs, which are the set of
such approximations for which the linear diﬀerential operat orsD have a special property:
G-operator Property . At some algebraic point z0 ∈ Q the linear diﬀerential operator
with coeﬃcients in C[z] has a full rank set of a G-function solutions.
The notion of G-function is presented in detail in Bombieri [38], Andr´ e [4], [8], and
Dwork, Gerotto and Sullivan [80]. We give a deﬁnition of a sub class of G-functions
obtained by specializing to the rational number case. (The g eneral case allows algebraic
number coeﬃcients all drawn from a ﬁxed number ﬁeld K.) It is a function given by a
power series F (z) =∑ ∞
n=0anzn, with rational an such that
(1) There is a constant C > 0 such that |an| ≤ Cn, so that the power series F (z)
has a nonzero radius of convergence.
(2) There is a constant C ′ > 0 such that the least common multiple of the denomi-
nators of a1,..,a n is at most ( C ′)n.
(3) The an = pn
qn
are solutions of a linear recurrence having coeﬃcients that are
polynomials in the variable n with integer coeﬃcients.
The notion of G-operator was formulated in Andr´ e [4, IV. 5], [6, Sect. 3]. A ndr´ e’s
deﬁnition of G-operator is given in another form, in terms of it satisfying the Galochkin
condition (from Galochkin [123], also see Bombieri [38]), b ut this class of operators is
known to coincide with those given by the deﬁnition above. Th e minimal diﬀerential
operator satisﬁed by a G-function is known to be a G-operator in Andr’e’s sense [6,
Theorem 3.2], by a result of D. and G. Chudnovsky. Conversely , any G-operator in
Andr´ e’s sense has a full rank set of G-function solutions at any algebraic point not a
singular point of the operator ([6, Theorem 3.5])..
Andr´ e [6, p. 719] has shown that G-operators, viewed in the complex domain, are of
a very restricted type. They must be Fuchsian on the whole Rie mann sphere P1(C), i.e.
they have only regular singular points, including the point ∞, see also [8, Theorem 3.4.1].
A conjecture formulated in Andr´ e [4], [6, p. 718] is that all G-operators should come
from (arithmetical algebraic) “geometry”, i.e. they each s hould be a product of factors
of Picard-Fuchs operators, controlling the variation of co homology in a parametrized
family of algebraic varieties deﬁned over ¯Q.
We will say that a real number θ that is a limit of a convergent sequence of rational
approximations un
vn withun,vn coeﬃcients in the power series expansions of two (rational)
G-functions is an elementary G-period. As above we obtain a ring GP of G-periods,
deﬁned as the ring generated over Q by elementary G-periods. This ring has recently
been shown in Fischler and Rivoal [118, Theorem 3], to coinci de with the ﬁeld Frac( G),
33The name H-period is proposed by analogy with the more studied class of G-periods given below.
68 JEFFREY C. LAGARIAS
in which Frac( G) is the fraction ﬁeld of a certain ring G constructed from G-function
values. The ring G is deﬁned to be the set of complex numbers f (α) where α ∈ ¯Q
and f (z) is any branch of a (multi-valued) analytic continuation of a G-function with
coeﬃcients deﬁned over some number ﬁeld which is nonsingula r at z =α. Fischler and
Rivoal [118, Theorem 1] show that the ring G coincides with the set of all complex
numbers whose real and imaginary parts can each be written as f (1), with f (z) being
some G-function with rational coeﬃcients (as in the deﬁnition abo ve) and whose power
series expansion has radius of convergence exceeding 1. The ir result [118, Theorem 3]
also establishes that the set of elementary G-periods is itself a ring containing all real
algebraic numbers, which coincides with Frac( G) ∩ R. Again, possible relations of the
ﬁeld GP with the Kontsevich-Zagier rings of periods P and extended periods EP remain
to be determined. 34
As already mentioned in Section 3.14, a famous result of Ap´ e ry ([10], [11]) in 1979
established that the period ζ(3) is irrational. Ap´ ery’s result was obtained by ﬁnding
rational approximations pn
qn
to ζ(3) which were generated by two diﬀerent solutions
{pn,qn :n ≥ 1}, to the second order linear recurrence with polynomial coeﬃ cients:
n3un = (34n3 − 51n2 + 27n − 5)un−1 − (n − 1)3un−2 (3.15.1)
with initial conditions p0 = 0,p 1 = 6 and q0 = 1,q 1 = 5, respectively. Here qn are now
called Ap´ ery numbers, and are given by
qn =
n∑
k=0
(n +k
k
) 2(n
k
) 2
, (3.15.2)
while pn are given by
pn =
n∑
k=0
(n +k
k
) 2(n
k
) 2( n∑
m=1
1
m3 +
k∑
m=1
(−1)m−1
2m3(n
m
)(n+m
m
)
)
, (3.15.3)
see Fischler [117, Sect. 1.2]). These approximations are cl osely spaced enough and good
enough to imply that, for any ǫ> 0, and all q ≥q(ǫ) one has
|ζ(3) − p
q |>q −θ+ǫfor all p ∈ Z,
with exponent θ = 13.41782, which implies that ζ(3) is irrational. The method permits
deriving families of approximations given by related recur rences forζ(m) for allm ≥ 2 (cf.
Cohen [61]) , but only for m = 2 and 3 are they are good enough to prove irrationality.
For each m ≥ 2 the associated power series
f (z) =
∑
n≥0
pnzn, g (z) =
∞∑
n=0
qnzn
will be solutions to a linear diﬀerential equation with polyn omial coeﬃcients, and are of
H-type. For m = 2, 3 these approximations are known to be of G-type. A conceptually
new proof of irrationality of ζ(3) using the same approximations, but connecting them
with modular forms on the congruence subgroup Γ 1(6) of SL(2, Z) was presented in 1987
by Beukers [33].
34The paper [118, Sect. 2.2] discusses the possibility that th e equality G = ˆP = P[ 1
π ] might hold,
and sketches an argument due to a reviewer that supports the c onjecture that G ⊆ ˆP.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 69
Ap´ ery’s discovery was based on series acceleration transformations of the series ζ(3) =∑ ∞
n=1
1
n3. An initial example of Ap´ ery of such accelerations is the ide ntity
ζ(3) = 5
2
∞∑
n=1
(−1)n−1
n3(2n
n
) , (3.15.4)
see [249, Sect. 3]. The partial sums of this series converge a t a rate O(4−n) to 2
5ζ(3),
but are by themselves insuﬃcient to prove irrationality. Ap ´ ery’s proof used further series
acceleration transformations, described in [249, Sect. 4] . It is interesting to note that the
identity (3.15.4) is a special case of identities in an 1890 m emoir of A. A. Markoﬀ [212] on
series acceleration, as is explained in Kondratieva and Sad ov [183]. In 1976 Gosper ([136],
[137]) noted related identities, also found by series accel eration techniques, including
ζ(3) =
∞∑
n=1
30n − 11
16(2n − 1)n3(2n−1
n
) 2.
A new approach to Ap´ ery’s irrationality proof ofζ(3) was found by Nesterenko [231] in
1996, which used a relation of the Ap´ ery approximations pn,qn to Pad´ e approximations
to polylogarithms. Nesterenko also found a new continued fr action for 2ζ(3),
2ζ(3) = 2 + 1
2 + 2
4 + 1
3 + 4
2 + 2
4 + 6
6 + 4
5 + 9
4 + · · ·
. (3.15.5)
Writing this as 2 ζ(3) = b0 + a1
b1 + · · ·, the numerators an grow quadratically in n while
the denominators bn grow linearly with n, and are given for k ≥ 0 (excluding a1) by
a4k+1 =k(k + 1), b 4k+1 = 2k + 2, a 4k+2 = (k + 1)(k + 2), b 4k+2 = 2k + 4,
a4k+3 = (k + 1)2, b 4k+3 = 2k + 3, a 4k+4 = (k + 2)2, b 4k+4 = 2k + 2.
This result was obtained starting from Pad´ e type simultane ous polynomial approxima-
tions to the logarithm, dilogarithm and trilogarithm found by Gutnik [152], see also the
survey of Beukers [32]. When specialized at the point x = 1 these Pad´ e approxima-
tions yield the sequences qn, −2pn. The continued fraction (3.15.5) was obtained from
a Mellin-Barnes type integral for a special case of the Meije r G-function [216], a gen-
eralized hypergeometric function (see [87, Chap. V]). A sur vey of methods using Pad´ e
approximations to polylogarithms is given in Nesterenko [2 32]. This approach has led to
further results, including a new proof of irrationality of ζ(3) of Nesterenko [233].
A natural question concerns whether γ has rational approximations of H-type. A
family of such rational approximations to γ were found in 2007 through the combined
eﬀorts of A. I. Aptekarev, A. I. Bogolyubskii, D. V. Khristofo rov, V. G. Lysov and D.
N. Tulyakov in the seven papers in the volume [12]. Their resu lt is stated in Aptekarev
and Tulyakov [15] in the following slightly improved form.
70 JEFFREY C. LAGARIAS
Theorem 3.15.2. (Aptekarev, Bogolyubskii, Khristoforov, Lysov, Tulyakov 2007) Eu-
ler’s constant is approximated by a ratio of two rational sol utions of the third-order
recurrence relation with polynomial coeﬃcients
(16n − 15)qn+1 = (128 n3 + 40n2 − 82n − 45)qn −n2(256n3 − 240n2 + 64n − 7)qn−1
+(16n + 1)n2(n − 1)2qn−2.
The two solutions {pn :n ≥ 0} and {qn :n ≥ 0} are determined by the initial conditions
p0 := 0, p1 := 2, p2 := 31,
and
q0 := 1, q1 := 3, q2 := 50.
They have the following properties:
(1) (Integrality) For n ≥ 0,
pn ∈ Z, qn ∈ Z.
(2) (Denominator growth rate) For n ≥ 1,
qn = (2n)!e
√
2n
4√n
( 1√π(4e)3/8 +O( 1√n )
)
.
(3) (Euler’s constant approximation) For n ≥ 1,
γ − pn
qn
= −2πe−2
√
2n
(
1 +O( 1√n )
)
.
The original result showed in place of (1) the weaker result t hat qn ∈ Z and Dnpn ∈ Z
with Dn = l.c.m.[1, 2,...,n ]. The integrality result for pn follows from a later result
of Tulyakov [305], which ﬁnds a more complicated system of re currences that these
sequences satisfy, in terms of which the integrality of pn is manifest. These approximants
clearly are of H-type.
The results in Theorem 3.15.2 are based on formulas derived f rom a family of multiple
orthogonal polynomials in the sense of Aptekarev, Branquin ho and van Assche [14].
These lead to exact integral formulas
qn =
∫ ∞
0
Qn(x)e−xdx,
and
pn −γqn =
∫ ∞
0
Qn(x)e−x logxdx, (3.15.6)
in which Qn(x) are the family of polynomials (of degree 2 n) given by
Qn(x) = 1
(n!)2
ex
x − 1
( d
dx
) n
xn
( d
dx
) n
(x − 1)2n+1xne−x.
Note for Q0(x) = 1 that (3.15.6) becomes the integral formula (2.2.8) for Γ ′(1). Also in
2009 Rivoal [261] found an alternative construction of thes e approximants that makes
use of Pad´ e acceleration methods for series similar to Euler’s divergent series (2.5.1). His
method applies more generally to numbers γ +logx, where x> 0 is rational. In 2010 Kh.
and T. Hessami Pilehrood [162, Corollary 4] found closed for ms for these approximants,
qn =
n∑
k=0
(n
k
) 2
(n +k)!, p n =
n∑
k=0
(n
k
) 2
(n +k)!(Hn+k + 2Hn−k − 2Hk),
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 71
where the Hk are harmonic numbers. These rational approximations pn
qn
thus are of a
kind similar in appearance to Ap´ ery’s approximation sequence (3.15.2), (3.15.3) to ζ(3),
and also satisfy a third order recurrence.
Recently Kh. and T. Hessami Pilehrood [163, Theorem 1, Corol lary 1] constructed an
elegant sequence of rational approximations converging to Euler’s constant, also analo-
gous to the Ap´ ery approximations to ζ(3), with slightly better convergence properties
than those given in Theorem 3.15.2, and having a surprising c onnection with certain
approximations to the Euler-Gompertz constant. They set
qn =
n∑
k=0
(n
k
) 2
k!, p n =
n∑
k=0
(n
k
) 2
k! (2Hn−k −Hk).
The sequence qn satisﬁes the homogeneous second order recurrence
qn+2 = 2(n + 2)qn+1 − (n + 1)2qn. (3.15.7)
and initial conditions q0 = 1,q 1 = 2. The sequence pn satisﬁes the inhomogeneous second
order recurrence
pn+2 = 2(n + 2)pn+1 − (n + 1)2pn − n
n + 2,
with initial conditions p0 = 0,p 1 = 1, and it satisﬁes a homogeneous third order recur-
rence.
Theorem 3.15.3. (Kh. and T. Hessami Pilehrood 2013) Let (qn)n≥0, (pn)n≥0 be deﬁned
as above. Then qn ∈ Z and Dnpn ∈ Z, where Dn =l.c.m.[1, 2,...,n ], and for all n ≥ 1,
γ − pn
qn
= −e−4√n
(
2π +O( 1√n )
)
.
Here the growth rate of the sequence qn is, for all n ≥ 1,
qn =n!e2√n
4√n
( 1
2√πe +O( 1√n )
)
These approximations converge to γ from one side. The sequence Dn needed to clear
the denominator of pn is well known to have growth rate
Dn =en(1+o(1)),
an asymptotic result that is equivalent in strength to the pr ime number theorem.
The Euler-Gompertz constant δ also has a convergent series of rational approximations
with the same denominator sequence qn as the Euler constant approximations above. The
new numerators sn satisfy the same recurrence (3.15.7) as the denominators qn, i.e.
sn+2 = 2(n + 2)sn+1 − (n + 1)2sn,
but with initial conditions s0 = 0,s 1 = 1. The sn are integers, and are also given by the
expression
sn =
n∑
k=1
a(k − 1)(k + 1)
(n
k
) (n − 1)!
(k − 1)!,
in which the function values a(m) are
a(m) =
m∑
k=0
(−1)kk!,
see [274, Sequence A002793]. Here the a(m) are the partial sums of Euler’s divergent
series discussed in Section 2.5. These approximations sn
qn
are exactly the partial quotients
sn
qn
of the Laguerre continued fraction (2.5.19) for the Euler-G ompertz constant.
72 JEFFREY C. LAGARIAS
n qn Dnpn Dn sn
0 1 0 1 0
1 2 1 1 1
2 7 8 2 4
3 34 118 6 20
4 209 1450 12 124
5 1546 53584 60 920
6 13327 461718 60 7940
7 130922 31744896 420 78040
8 1441729 699097494 840 859580
9 17572114 25561222652 2520 10477880
10 234662231 341343759982 2520 139931620
Table 2. Approximantspn/qn and sn/qn to γ and δ, with Dn = l.c.m.[1, 2,...,n ].
One has the following rate of convergence estimate for this s equence of rational ap-
proximations ([163, Theorem 2]).
Theorem 3.15.4. (Kh. and T. Hessami Pilehrood 2013) Let (qn)n≥0, (sn)n≥0 be deﬁned
as above. Then qn,sn ∈ Z, and for all n ≥ 1, the approximations sn/qn to the Euler-
Gompertz constant satisfy
δ − sn
qn
=e−4√n
(
2πe +O( 1√n )
)
.
The proof of Theorem 3.15.4 relates these approximations to values of a Mellin-Barnes
type integral
In = (n!)2 1
2πi
∫ c+i∞
c−i∞
Γ(s −n)2
Γ(s + 1) ds.
where the vertical line of integration has c > n. The integral is expressed in terms of
Whittaker function Wκ,ν(z) (a conﬂuent hypergeometric function). The proof displays
some identities involving the Euler-Gompertz constant and Whittaker function values,
namely
δ = W−1/2,0(1)
W1/2,0(1)
using
W−1/2,0(1) = δ√e, W 1/2,0(1) = 1√e.
Table 2 presents data on the approximations ( qn,pn,sn) for small n providing good
approximations to γ and δ. Recall that pn are rational numbers, while qn,Dnpn,sn are
integers, with Dn = l.c.m.[1, 2,...,n ].
The approximations given in Theorems 3.15.3 and 3.15.4, cer tify that both γ andδ are
elementaryH-periods, so that both γ,δ ∈ HP . These approximations are of insuﬃcient
quality to imply the irrationality of either Euler’s consta nt or of the Euler-Gompertz
constant. It remains a challenge to ﬁnd a sequence of Diophan tine approximations to γ
(resp. δ) that approach them suﬃciently fast to certify irrationali ty.
One may ask whether γ has Diophantine approximations of G-type. This is unknown.
The current expectation is that this is not possible, i.e. th at γ ⁄∈ GP. Based on the
observation of Rivoal and Fischler that GP = Frac(G), and the the belief ([118, Sect.
2.2]) that the ring G may coincide with the Kontsevich-Zagier ring ˆP of extended periods,
this expectation amounts to a stronger form of Conjecture 1. 0.2.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 73
We conclude this section with recent results concerning G-type and H-type approx-
imations to other constants considered by Euler. In 2010 Riv oal [263] showed that the
periods Γ( k
n )n, where k
n > 0 , can be approximated by sequences pn
qn of rational num-
bers of the G-type, so are elementary G-periods. In another paper Rivoal [262] ﬁnds
sequences of rational approximations showing that the indi vidual numbers Γ( k
n ), which
are not known to be periods for 0 <k<n , are elementary H-periods.
Finally we note that various authors have suggested other ap proaches to establishing
the irrationality of Euler’s constant, e.g. Sondow [276], [ 278]. and Sondow and Zudilin
[282].
