---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-024-4-concluding-remarks
section_title: "Concluding remarks"
section_number: 4
pages: 77-81
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
Euler’s constant appears sui generis . Despite three centuries of eﬀort, it seems unre-
lated to other constants in any simple way.
A ﬁrst consequence arising from this is: the appearance of Euler’s constant in osten-
sibly unrelated ﬁelds of mathematics may signal some hidden relationship between these
ﬁelds. A striking example is the analogy between results concernin g the structure of
factorizations of random integers and cycle structure of ra ndom permutations. These
results are given for restricted factorizations in Section s 3.5 and 3.6 and for restricted
cycle structure of permutations in Sections 3.10 and 3.11, r espectively. Results in these
two ﬁelds were initially proved separately, and were later u niﬁed in limiting probability
models developed by Arratia, Barbour and Tavar´ e [17]. Thes e models account not only
for the main parts of the probability distribution but also f or tail distributions, where
there are large deviations results in which Euler’s constan t appears. On a technical level
an explanation for the parallel results in the two subjects w as oﬀered by Panario and
Richmond [242] at the level of asymptotic analysis of genera ting functions of a particu-
lar form. This research development is an example of one of Eu ler’s research methods
detailed in Section 2.6, that of looking for a general scheme uniting two special problems.
In a second direction, the study of Euler’s constant and mult iple zeta values can now
be viewed in a larger context of rings of periods connected wi th algebraic integrals. The
sui generis nature of γ is sharply formulated in the conjecture that it is not a Konts evich-
Zagier period. On the other hand, it is known to belong to the l arger ring of exponential
periods EP , as described in Section 3.14. This research development il lustrates another
78 JEFFREY C. LAGARIAS
of Euler’s research methods, to keep searching for a fuller u nderstanding of any problem
already solved.
In a third direction, one may ask for an explanation of the app earance of Euler’s
constant in various sieve method formulas. Here Friedlande r and Iwaniec [121, p. 239]
comment that these appearances stem from two distinct sourc es. The ﬁrst is through
Mertens’s product theorem 3.3.2. The second is via diﬀerenti al-diﬀerence equations of
the types treated in Sections 3.5 and 3.6.
In a fourth direction, there remain mysteries about the appe arance of Euler’s constant
in number theory in the gamma and zeta function.
Observation. Euler’s constant γ appears in the Laurent expansion of the Riemann
zeta function at s = 1 ; here the zeta function is a function encoding the propertie s of
the ﬁnite primes. Euler’s constant also appears in the Taylo r expansion of the gamma
function at s = 1; here the gamma function encodes properties of the (so-call ed) “inﬁnite
prime” or ”real prime” (Archimedean place).
The analogy between the ”real prime” and the ﬁnite primes tra ces back to Ostrowski’s
work in the period 1913-1917 which classiﬁed all absolute va lues on Q (Ostrowski’s
Theorem). Such analogies have been pursued for a century; a c omprehensive treatment
of such analogies is given in Haran [153].
A mild mystery is to give a conceptual explanation for this oc currence of Euler’s
constant in two apparently diﬀerent contexts, one associate d to the ﬁnite primes, and
the other associated to the real prime (Archimedean place). There is a known connection
between these two contexts, given by the product formula for rational numbers over all
places, ﬁnite and inﬁnite. It says
∏
p≤∞
|r|p = 1, r ∈ Q.
in which | · |p denotes the p-adic valuation, normalized with |p|p = 1
p and |x|∞ being
the real absolute value. Does this relation explain the comm on appearance? On closer
examination there appears to be a mismatch between these two occurrences, visible in
the functional equation of the Riemann zeta function. The fu nctional equation can be
written
ˆζ(s) = ˆζ(1 −s),
in which appears the completed zeta function
ˆζ(s) := π− s
2 Γ(s
2 )ζ(s) = π− s
2 Γ(s
2 )
∏
p
(
1 − 1
ps
) −1
.
The completed zeta function is given as an Euler product over all “primes”, both the
ﬁnite primes and the Archimedean Euler factor π− s
2 Γ(s
2 ). In this formula evaluation at
the point s = 1 for the Riemann zeta function corresponds to evaluation o f the gamma
function at the shifted point s′ = s
2 = 1
2 . The mismatch is that for the gamma function,
Euler’s constant most naturally appears in connection with its derivative at the point
s′ = 1, rather than at the point s′ = 1
2, cf (3.1.1). Is there a conceptual explanation of
this mismatch? Theorem 3.1.1 associates Euler’s constant w ith the digamma function
at s = 1
2 , but in that case an extra factor of log 2 appears. Perhaps thi s mismatch can
be resolved by considering an asymmetric functional equati on for the function Γ( s)ζ(s).
Here one has, valid for Re( s)> 1, the integral formula
Γ(s)ζ(s) =
∫ ∞
0
1
ex − 1xs−1dx.
One of Riemann’s proofs of the functional equation for ζ(s) is based on this integral.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 79
Another mystery concerns whether there may exist an interes ting arithmetical dy-
namical interpretation of Euler’s constant, diﬀerent from t hat given in Section 3.12. The
logarithmic derivative of the archimedean factor π− s
2 Γ(s
2 ) at the value s = 2 (that is,
s′ = 1) produces the value −g/2 where
g :=γ + logπ.
The constant g appears elsewhere in the “explicit formulas” of prime numbe r theory, as
a contribution at the (special) point x = 1 in the Fourier test function space, cf. [39, p.
280]. Perhaps one should search for a dynamical system whose entropy is the constant
−g := −γ − logπ ≈ −1.721945.
In a ﬁfth direction, Euler’s constant can be viewed as a value emerging from reg-
ularizing the zeta function at s = 1, identiﬁed with the constant term in its Laurent
series expansion at s = 1. There are a number of diﬀerent proposals for “renormalizi ng”
multiple zeta values, including the value of “ ζ(1)”, with the intent to preserve other
algebraic structures. This is an active area of current rese arch. Various alternatives are
discussed in Ihara, Kaneko and Zagier [171], Guo and Zhang [1 50] , [151], Guo, Paycha,
Xie and Zhang [149] and Manchon and Paycha [211]. Some of thes e authors (for example
[171]) prefer to assign the “renormalized” value 0 to “ ζ(1)”, to be obtained by further
subtracting oﬀ Euler’s constant.
This direction generalizes to algebraic number ﬁelds. For b ackground we refer to
Neukirch [235, Chap. VII. Section 5]. The Dedekind zeta func tion ζK(s) of a number
ﬁeld K is given by
ζK (s) =
∑
A
1
NK/Q(A)s
whereA runs over all the ideals in the ring of integers OK of the number ﬁeld, and NK/Q
is the norm function. This function analytically continues to a meromorphic function on
C which has a simple pole at s = 1, with Laurent expansion
ζK(s) = α−1(K)
s − 1 +α0(K) +
∞∑
j=1
αj(K)(s − 1)j. (4.1)
The termα−1(K) encodes arithmetic information about the ﬁeld K, given in the analytic
class number formula
Ress=1(ζK(s)) := α−1(K) = hKRK
egK
,
in which hK is the (narrow) class number of K, RK is the regulator of K (the log-
covolume of the unit group of K) and gK is the genus of K, given by
gK := log wK|dK |1/2
2r1(2π)r2
,
in which wK is the number of roots of unity in K,dK is the absolute discriminant of K,
r1 andr2 denote the number of real (resp. complex) Galois conjugate ﬁ elds to K, inside
¯Q. The constant term α0(K) is then an analogue of Euler’s constant for the number
ﬁeld K, since α0(Q) = γ. A reﬁned notion studies the constant term of a zeta function
attached to an individual ideal class C of a number ﬁeld K. Such a partial zeta function
has the form
ζ(C,s ) :=
∑
A∈C
1
NK/Q(A)s
where the sum runs over all integral ideals A of the number ﬁeld belonging to the ideal
class C. The Dedekind zeta function is the sum of ideal class zeta fun ctions over all
80 JEFFREY C. LAGARIAS
hK ideal classes. These partial zeta functions ζ(C,s ) extend to meromorphic functions
of s on C with only singularity a simple pole at s = 1 having a residue term that is
independent of C, i.e. α−1(C,K ) = 1
hK
α−1(K) ([235, Theorem VII (5.9)]).
For imaginary quadratic ﬁelds the constant term a0(C,K ) in the Laurent expansion
at s = 1 of an ideal class zeta function can be expressed in terms of a modular form
using the ﬁrst Kronecker limit formula; cf. Kronecker [187] . This limit formula concerns
the real-analytic Eisenstein series, for τ =x +iy with y >0 and s ∈ C
E(τ,s ) =
∑
(m,n)⁄=(0,0)
ys
|mτ +n|2s,
which for ﬁxed τ analytically continues to a meromorphic function of s ∈ C and has a
simple pole at s = 1 with residue π and Laurent expansion
E(τ,s ) = π
s − 1 +c0(τ ) +
∞∑
j=1
cn(τ )(s − 1)n.
The ﬁrst Kronecker limit formula expresses the constant ter m c0(τ ) as
c0(τ ) = 2π(γ − log 2) − log(√y|η(τ )|2),
in which η(τ ) is the Dedekind eta function, a modular form given by
η(τ ) = q1/24
∞∏
n=1
(1 −qn), with q =e2πiτ,
see [319, Sect. 2]. In 1923 Herglotz [160] found an analogous formula for the constant
term in the Laurent series expansion at s = 1 of ζ(C,s ) for an ideal class C of a real
quadratic ﬁeld, which involved Dedekind sums and an auxilia ry transcendental function.
In 1975 by Zagier [319] obtained another formula for this cas e which is expressed using
continued fractions and an auxiliary function.
In 2006 Ihara [172] studied another quantity extracted from the Laurent expansion
(4.1) of the Dedekind zeta function of a number ﬁeld at s = 1, given by
γ(K) := α0(K)
α−1(K),
which he termed the Euler-Kronecker constant of the number ﬁeld K. Here γ(K) rep-
resents a scaled form of the constant term, and it generalize s Euler’s constant since
γ(Q) = γ. Motivated by the function ﬁeld case, Ihara hopes that γ(K) encodes inter-
esting information of a diﬀerent type on the ﬁeld K, especially as K varies. Under the
assumption of the Generalized Riemann Hypothesis, Ihara ob tained upper and lower
bounds
−c1 logDK ≤γ(K) ≤c2 log logDK,
where DK is the (absolute value of the) discriminant of K and c1,c 2 > 0 are absolute
constants. Further unconditional upper bounds on γ(K) were obtained by Murty [230]
and lower bounds were given by Badzyan [22].
Finally, ongoing attempts to place Euler’s constant in a lar ger context have continued
in many directions. These include studies of new special fun ctions involving Euler’s
constant, such as the generalized Euler-constant function γ(z) proposed by Sondow and
Hadjicostas [280]. Two other striking formulas, found in 20 05 by Sondow [277], are the
double integrals ∫ 1
0
∫ 1
0
1 −x
(1 −xy)(− logxy)dxdy =γ
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 81
and ∫ 1
0
∫ 1
0
1 −x
(1 +xy)(− logxy)dxdy = log 4
π,
Guillera and Sondow [148] then found a common integral gener alization with a complex
parameter that uniﬁes these formulas with double integrals of Beukers [31] for ζ(2) and
ζ(3), see (3.14.1).
Many other generalizations and variants of Euler’s constan t have been proposed.
These include a p-adic analogue of Euler’s constant introduced by J. Diamond [72] in
1977 (see also Koblitz [181] and Cohen [62, Sect. 11.5]) and q-analogues of Euler’s con-
stant formulated by Kurokawa and Wakayama [188] in 2004. A to pic of perennial interest
is the search for new expansions and representations for Eul er’s constant. For example
1917 work of Ramanujan [254] was extended in 1994 by Brent [43 ]. Some new expan-
sions involve accelerated convergence of known expansions , e.g. Elsner [85], K. and T.
Hessami Pilehrood [161], and Pr´ evost [250]. Recent develo pments of the Dickman func-
tion led to the study of new constants involving Euler’s cons tant and polylogarithms, cf.
Broadhurst [48] and Soundararajan [284].
All these studies, investigations of irrationality, conne ctions with the Riemann hy-
pothesis, possible interpretation as a (non)-period, and f ormulating generalizations of
Euler’s constant, may together lead to a better understandi ng of the place of Euler’s
constantγ in mathematics.
Acknowledgments. This paper started with a talk on Euler’s constant given in 20 09 in
the “What is...?” seminar run by Li-zhen Ji at the University of Michigan. I am grateful
to Jordan Bell for providing Latin translations of Euler’s w ork in Sections 2.1–2.3, and
for pointing out relevant Euler papers E55, E125, E629, and t hank David Pengelley for
corrections and critical comments on Euler’s work in Sectio n 2. I thank Sylvie Paycha for
comments on dimensional regularization in Section 3.2; Dou g Hensley, Pieter Moree, K.
Soundararajan and Gerald Tenenbaum for remarks on Dickman’s function in Section 3.5;
Andrew Granville for extensive comments on the anatomy of in tegers ([141]), aﬀecting
Sections 3.5, 3.6 and 3.9-3.11; Tony Bloch for pointing out w ork of Cohen and Newman
described in Section 3.13; Maxim Kontsevich for comments on rings of periods in Section
3.14; and Stephane Fischler, Tanguy Rivoal and Wadim Zudili n for comments on Sections
3.15 and 3.16. I thank Daniel Fiorilli, Yusheng Luo and Rob Rh oades for important
corrections. I am especially grateful to Juan Arias de Reyna for detailed checking,
