---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-021-313-eulers-constant-as-a-lyapunov-exponent
section_title: "Euler's constant as a Lyapunov exponent"
section_number: 3.13
pages: 60-65
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
stant have formal resemblance to properties of a dynamical e ntropy. More precisely, the
quantityC =eγ might be interpretable as the growth rate of some dynamical q uantity,
withγ = logC being the associated (topological or metric) entropy. Here we present re-
sults about the growth rates of the size of products of random matrices having normally
distributed entires. These growth rates naturally involve γ, together with other known
constants.
Before stating results precisely, we remark that products o f random matrices often
have well-deﬁned growth rates, which can be stated either in terms of growth rates of
matrix norms or in terms of Lyapunov exponents. Let {A(j) : j ≥ 1} be a ﬁxed sequence
of d ×d complex matrices., and let M (n) = A(n)A(n − 1) · · ·A(2)A(1) be product of
d ×d complex matrices. We deﬁne for an initial vector v ∈ Cd and a vector norm || · ||,
the logarithmic growth exponent of v to be
λ(v) := lim sup
n→∞
1
n log ||M (n)v||
||v|| . (3.13.1)
This value depends on v and on the particular sequence {A(j) : j ≥ 1} but is independent
of the choice of the vector norm. For a ﬁxed inﬁnite sequence {A(j) : j ≥ 1} as v varies
there will at most d distinct values λ∗
1 ≤λ∗
2 ≤ · · · ≤ λ∗
d for this limit.
Now let the sequence {A(j) : j ≥ 1} vary, with each A(j) being drawn independently
from a given probability distribution on the set of d×d matrices. In 1969 Furstenberg and
Kesten [122] showed that for almost all vectors v (oﬀ a set of positive codimension) the
limiting valueλ∗
d takes with probability one a constant value λd, provided the distribution
satisﬁed the condition ∫
X
log+ ||A(x)||dµ(x)< ∞, (3.13.2)
where (X, Σ,µ ) is the probability space, || · || is a ﬁxed matrix norm, required to be
submultiplicative, i..e ||M1M2|| ≤ ||M1||||M2||, and where log + |x| := max(0, log |x|). A
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 61
corollary of the multiplicative ergodic theorem proved by O seledec in 1968 (see [241],
[252]) asserts that with probability one all these logarith mic exponents take constant
values, provided the probability distribution on random ma trices satisﬁes (3.13.2). These
constant values λ1 ≤ λ2 ≤ · · · ≤ λd are called the Lyapunov exponents of the random
matrix product, with λd being the maximal Lyapunov exponent . For almost all random
products and almost all starting vectors v0, one will have λ(v) = λd, compare Pollicott
[248]. The value Cd := exp(λd) may be thought of as approximating the exponential
growth rate of matrix norms ||M (n)TM (n)||1/2, as n → ∞.
In general the Lyapunov exponents are hard to determine. In 1 984 J. Cohen and C. M.
Newman[63, Theorem 2.5] obtained the following explicit re sult for normally distributed
variables. Note that condition (3.13.2) holds for such vari ables.
Theorem 3.13.1. (Cohen and Newman 1984) Let {A(1)ij : 1 ≤i,j ≤d} be independent,
identically distributed (i.i.d.) normal random variables with mean 0 and variance s, i.e.
A(1)ij ∼N (0,s 2). Let v(0) be a nonzero vector in Rd. Deﬁne for independent random
draws
v(n) = A(n)A(n − 1) · · ·A(1)v(0), n = 1, 2, 3,...
and consider 31
λ(v(0)) := lim
n→∞
1
n log ||v(n)|| (3.13.3)
using the Euclidean norm || · || on Rd. Then with probability one the limit exists in
(3.13.3), is nonrandom, is independent of v(0), and is given by
λ = 1
2 [log(s2) + log 2 +ψ(d
2 )], (3.13.4)
in which ψ(x) is the digamma function. Moreover as n → ∞ the random variables
1√n log(e−λn||v(n)||) converge in distribution to N (0,σ 2) with
σ2 = 1
4ψ′(d
2 ).
It is easy to deduce from Cohen and Newman’s result the follow ing consequence con-
cerning d ×d (non-commutative) random matrix products.
Theorem 3.13.2. LetA(j) bed ×d matrices with entries drawn as independent identi-
cally distributed (i.i.d.) normal random variables with va riance 1, i.e. N (0, 1). Consider
the random matrix product
S(n) = A(n)A(n − 1) · · ·A(1),
and let ||S||F =
√ ∑
i,j |Si,j|2 be the Frobenius matrix norm. Then, with probability one,
the growth rate is given by
lim
n→∞
(
||S(n)||2
F
) 1
n =



2e−γ+Hd/2−1 if d is even,
1
2e−γ+2Hd−1−H(d−1)/2 if d is odd.
(3.13.5)
HereHn denotes the n-th harmonic number, using the convention that H0 = 0.
31Cohen and Newman write the left sides of (3.13.3) and (3.13.4 ) as log λ, but here we replace these
by the rescaled variables λ(v0) and λ, in order to match the deﬁnition of Lyapunov exponent given i n
(3.13.1).
62 JEFFREY C. LAGARIAS
Proof. We use an exponentiated version of the formula (3.13.4) in Th eorem 3.13.1, setting
the variances = 1 and multiplying both sides of (3.13.4) by 2 before exponen tiating. We
obtain, for a nonzero vector v(0), that with probability one,
lim
n→∞
(
||S(n)v(0)||2) 1
n = 2eψ( d
2 ). (3.13.6)
where || · || is the Euclidean norm on vectors. To obtain the Frobenius nor m bound we
use the identity ||S||2
F = ∑ d
j=1 ||Sej||2 where ei is the standard orthonormal basis of
column vectors. On taking vectors vj(0) = ej we obtain
||S(n)||2
F =
d∑
j=1
||S(n)vj(0)||2,
and using (3.13.6) and the fact that lim n→∞d
1
n = 1, we obtain with probability one that
lim
n→∞
(
||S(n)||2
F
) 1
n = 2eψ( d
2 ).
On applying the digamma formulas for ψ(d
2 ) given in Theorem 3.1.1, with the convention
H0 = 0, and noting for d = 2m + 1 that
2eψ(d/2) = 1
2e−γ+2H2m−1−Hm−1 = 1
2e−γ+2H2m− 2
2m −Hm−1 = 1
2e−γ+2H2m−Hm,
we obtain (3.13.5). □
Rephrased in terms of Lyapunov exponents, Theorem 3.13.2 sa ys that the correspond-
ing d ×d matrix system, for odd dimension d has top Lyapunov exponent
λd = 1
2
(
−γ − log 2 + 2Hd−1 −H d−1
2
)
,
and for even dimension d has top Lyapunov exponent
λd = 1
2
(
−γ + log 2 +H d
2 −1
)
.
The simplest expressions occur in dimension d = 1, giving λ1 = 1
2 (−γ − log 2), and in
d = 2, giving λ2 = 1
2 (−γ + log 2).
Note that any real number can be obtained as a maximal Lyapuno v exponent in
Theorem 3.13.1 simply by adjusting the variance parameter s properly in the normal
distributionN (0,s ). It follows that the content of the speciﬁc formulas in Theo rem 3.13.2
is in part arithmetic, where one speciﬁes the variance s of the normal distributions to be
a ﬁxed rational number. Moreover, if we rescale s to choose normal distributions N (0,s )
with variance s = 2 in dimension 1 and with variance s = 1
2 in dimension 2, then we
obtain the Lyapunov exponents λd = 1
2 (−γ) in these dimensions.
Returning to the theme of Euler’s constant being (possibly) interpretable as a dynam-
ical entropy, one approach to the Riemann hypothesis sugges ts that it may be related
to an (as yet unknown) arithmetical dynamical system, cf. De ninger [67], [68], [69], [70].
There is a statistical mechanics interpretation of the Riem ann zeta function as a par-
tition function given in Bost and Connes [40], with subseque nt developments described
in Connes and Marcolli [64]. For some other views on arithmet ical dynamical systems
related to zeta functions see Lagarias [190], [192] and Lapi dus [197, Chap. 5]. Here
we note the coincidence that in formulations of the Riemann h ypothesis given earlier in
Theorems 3.7.1 and 3.7.3, a “growth rate” e±γ naturally appears.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 63
3.14. Euler’s constant and periods. In 2001 M. Kontsevich and D. Zagier [186] de-
ﬁned a period to be a complex number whose real and imaginary parts are valu es of ab-
solutely convergent integrals of rational functions with r ational coeﬃcents, over domains
in Rn given by polynomial inequalities with rational coeﬃcients . More conceptually
these are values of integrals of an algebraic diﬀerential for m with algebraic coeﬃcients,
integrated over an algebraic cycle, see Kontsevich [185, Se ction 4.3]. We will call such
an integral a period integral. They observed that for the real part one can reduce such
integrals to the case where all coeﬃcients are rational numb ers, all diﬀerentials are top
degree, integrals are taken over divisors with normal cross ings deﬁned over Q. In partic-
ular they introduced a ring P of eﬀective periods, which includes the ﬁeld of all algebraic
numbers Q as a subring, as well as a ring of extended periods ˆP obtained by adjoining
to P the constant 1
2πi , which conjecturally is not a period.
One has, for n ≥ 2 the representation
ζ(n) =
∫
0<t1<t2<...<tn<1
dt1
1 −t1
dt2
t2
· · ·dtn
tn
as a period integral. Thus convergent positive integer zeta values are periods. One more
generally can represent all (convergent) multiple zeta val ues
ζ(n1,n 2,...,n k) :=
∑
m1>m2>...>mk>0
1
mn1
1 mn2
2 · · ·mnk
k
.
at positive integer arguments as period integrals. Other pe riod integrals are associated
with special values of L-functions, a direction formulated by Deligne [65]. An over view
paper of Zagier [320] gives a tour of many places that multipl e zeta values appear.
Some other examples of periods given by Kontsevich and Zagie r are the values log α
for α a positive real algebraic number. In addition the values (Γ( p
q ))q where p
q is a
positive rational number are periods, see Kontsevich and Za gier [186, p. 775], Andr´ e [9,
Chap. 24]. This can be deduced using Euler’s Beta integral (2 .3.1). Another well known
example is ([20, (5.11)])
∫ 1
0
dt√
1 −t4 = (Γ( 1
4 ))2
√
32π
,
giving a period of an elliptic curve with complex multiplica tion.
Periods arise in many places. They arise in evaluating Feynm an integrals in quantum
ﬁeld theory calculations. For more work on periods and zeta v alues in this context, see
Belkale and Brosnan [28]. Periods appear as multiple zeta va lues in Drinfeld’s associator,
cf. Drinfeld [76], [77], [78]. Periods appear in Vassiliev’ s knot invariants, due to the
connection found by Kontsevich [184], see Bar-Natan [25]. T hey appear in expansions of
Selberg integrals, cf. Terasoma [296]. They appear in the th eory of motives as periods of
mixed Tate motives, cf. Terasoma [297], [298], and Deligne a nd Goncharov [66]. Other
constants that are periods are values of polylogarithms at i ntegers. Algebraic multiples of
beta values B(r
n, s
n ) occur as periods of diﬀerentials on abelian varieties, cf. G ross [146,
Rohrlich appendix]. In 2002 P. Cartier [55] gave a Bourbaki s eminar expos´ e surveying
multiple zeta values, polylogarithms and related quantiti es.
There is a good deal known about the irrationality or transce ndence of speciﬁc periods.
The transcendence of ζ(2n) for n ≥ 1 is immediate from their expression as powers of
π. For odd zeta values, in 1978 Apery ([10], [11]) established that ζ(3) is irrational, see
van der Poorten [249] and Section 3.15 for more details. In 19 79 F. Beukers [31] gave an
elegant proof of the irrationality of ζ(3) suggested by the form of Apery’s proof, showing
64 JEFFREY C. LAGARIAS
that certain integer linear combinations of period integra ls deﬁned for integer r,s ≥ 0 by
Ir,s :=
∫ 1
0
∫ 1
0
− logxy
1 −xy xrysdxdy =
∫ 1
0
∫ 1
0
∫ 1
0
xrys
1 − (1 −xy)zdzdxdy
were very small. He evaluated
I0,0 =
∫ 1
0
∫ 1
0
− logxy
1 −xy dxdy = 2ζ(3), (3.14.1)
and for r ≥ 1,
Ir,r = 2
(
ζ(3) − 1
13 − 1
23 − · · · − 1
r3
)
= 2
(
ζ(3) −Hn,3
)
.
As a necessary part of the analysis he also showed for r > sthat each Ir,s = Is,r is a
rational number with denominator dividing D3
r where Dr is the least common multiple
[1, 2,...,r ]. It is now known that inﬁnitely many odd zeta values are irra tional, without
determining which ones (Rivoal [260], Ball and Rivoal [24]) . In particular Zudilin [321]
showed that at least one of ζ(5),ζ (7),ζ (9),ζ (11) is irrational. See Fischler [117] for a
survey of recent developments on irrationality of zeta valu es. The state of the art for
showing transcendence of periods is surveyed by Waldschmid t [312].
There is currently no eﬀective way known to decide whether a gi ven number is a period.
One can certify a number is a period by directly exhibiting it as a ¯Q-linear combination of
values of known period integrals. However no properties of p eriods are currently known
which would be useful in distinguishing them from non-perio ds. Kontsevich and Zagier
[186, Problem 3] raise the problem of exhibiting a single spe ciﬁc number that is provably
not a period.
As mentioned in the introduction it is conjectured: Euler’s constant is not a period.
The conjectures that e andγ are not periods appears in [186, Sec. 1.1]. We have already
seen a number of diﬀerent integral representations for Euler ’s constant, which however
involve exponentials and/or logarithms, in addition to rat ional functions. These integrals
do not resolve the question whether γ is a period.
Kontsevich and Zagier [186, Sec. 4.3] also suggest enlargin g the class of periods to
allow exponential functions in the integrals. They deﬁne an exponential period to be an
absolutely convergent (multiple) integral of the product o f an algebraic function with
the exponential of an algebraic function, taken over a real s emi-algebraic set, where all
polynomials entering the deﬁnition of the algebraic functi ons and the semi-algebraic set
have algebraic coeﬃcients 32. The set of all such values forms a ring EP , which we call
the ring of exponential periods, and which contains the ﬁeld ¯Q of all algebraic integers.
This ring is countable, and is known to include the constant e, all values Γ( p
q ) at rational
arguments, namely p
q ∈ Q /integerdivide Z≤0, and the constant
√π =
∫ ∞
−∞
e−t2
dt.
It also includes various values of period determinants for c onﬂuent hypergeometric func-
tions studied by Terasoma [295, Theorem 2.3.3] and by Bloch a nd Esnault [35, Proposi-
tion 5.4]. Here we observe that:
(1) Euler’s constant γ ∈ EP .
(2) The Euler-Gompertz constant δ ∈ EP .
32The semialgebraic set is cut out by a system of (real) polynom ial inequalities fj (x1, ..., xn) ≥ 0, and
it is supposed that the coeﬃcients of the fj are all real algebraic numbers.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 65
M. Kontsevich observes that an integral representation cer tifying that γ ∈ EP is obtain-
able from (2.2.8) by substituting − logx =
∫ 1
x
dy
y for 0 < x <1 and log x =
∫x
1
dy
y for
x> 1, yielding
γ =
∫ 1
0
∫ 1
x
e−x
y dydx −
∫ ∞
1
∫ x
1
e−x
y dydx.
An integral representation certifying that δ ∈ EP is given by (2.5.10), stating that
δ =
∫ ∞
0
e−t
1 +tdt.
It is not known whether δ is a period.
