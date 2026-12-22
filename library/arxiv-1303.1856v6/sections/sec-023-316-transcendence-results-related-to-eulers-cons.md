---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-023-316-transcendence-results-related-to-eulers-cons
section_title: "Transcendence results related to Euler's constant"
section_number: 3.16
pages: 73-77
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
results for numbers involving Euler’s constant came from th e breakthrough of Shidlovskii
[269], [270] in the 1950’s and 1960’s on transcendental valu es of E-functions, which is
detailed in his book [271]. The class of E-functions was introduced in 1929 by Siegel
[272, p. 223], consisting of those analytic functions F (z) = ∑ ∞
n=0cnzn
n! whose power
series expansions have the following properties:
(1) The coeﬃcients cn belong to a ﬁxed algebraic number ﬁeld K (a ﬁnite extension
of Q). For each ǫ > 0, the maximum of the absolute values of the algebraic
conjugates of cn is bounded by O(nnǫ) as n → ∞.
(2) For each ǫ> 0 such that there is a sequence of integers q0,q 1,q 2... such that qncn
is an algebraic integer, with qn =O(nnǫ) as n → ∞.
(3) The function F (z) satisﬁes a (nontrivial) linear diﬀerential equation
n∑
j=0
Rj(z) dj
dzjy(z) = 0,
whose coeﬃcients are polynomials Rj(z) ∈ K1[z], where K1 is some algebraic
number ﬁeld. 35
EachE-function is an entire function of the complex variable z. The set of all E-functions
forms a ring E (under (+, ×)) which is also closed under diﬀerentiation, and this ring is
an algebra over ¯Q.
We also deﬁne a subclass of E-functions called E∗-functions in parallel with the class
of G-functions, following Shidlovskii [271, Chap. 13]. An anal ytic function F (z) =∑ ∞
n=1cnzn
n! is an E∗-function if it has the following properties:
(1) F (z) is an E-function.
(2) There is some constant C >0 such that the maximum of the absolute values of
the algebraic conjugates of cn is bounded by O(Cn) as n → ∞.
(3) There is some constant C ′> 0 such that there is a sequence of integers q0,q 1,q 2...
such that each qncn is an algebraic integer, and with qn =O((C ′)n) as n → ∞.
This deﬁnition narrows the growth rate conditions on the coe ﬃcients compared to Siegel’s
conditions. The set of all E∗-functions forms a ring E∗ closed under diﬀerentiation which
is also an algebra over ¯Q. Certainly E∗ ⊆ E, and it is conjectured that the two rings are
equal ([271, p. 407]). Results of Andr´ e ([6], [7]) apply to t he class E∗.
Siegel [272, Teil I] originally applied his method to prove t ranscendence of algebraic
values of the Bessel function J0(α) for algebraic α where J0(α) ⁄= 0. In formalizing his
method in 1949, Siegel [273] ﬁrst converted an n-th order diﬀerential operator to a linear
35This condition on K1 could be weakened to require only that the coeﬃcients are in C[z].
74 JEFFREY C. LAGARIAS
system of ﬁrst order linear diﬀerential equations
dyi
dx =
n∑
j=1
Rij(x)yj, 1 ≤i ≤n,
where the functions Ri,j(x) are rational functions. In order for his proofs to apply,
he required this system to satisfy an extra condition which h e called normal. Siegel
was able to verify normality in a few cases, including the exp onential function and
certain Bessel functions. A great breakthrough of Shidlovs kii [269] in 1959 permitted
the method to prove transcendence of solution values for all cases where the obvious
necessary conditions are satisﬁed. The Siegel-Shidlovski i theorem states that if the Ei(x)
are algebraically independent functions over the rational function ﬁeld K(x), then at
any non-zero algebraic number not a pole of any function Rij(x), the values Ej(α)
are algebraically independent. For treatments of these res ults see Shidlovskii [271] and
Feldman and Nesterenko [114, Chap. 5].
More recent progress on E-functions includes a study in 1988 of the Siegel normality
condition by Beukers, Brownawell and Heckman [34] which obt ains eﬀective measures
of algebraic independence in some cases. In 2000 Andr´ e [6, T heorem 4.3] (see also [8])
established that for each E∗-function the minimal order linear diﬀerential equation wit h
C(z) coeﬃcients that it satisﬁes has singular points only at z = 0 and z = ∞; that is, it
has a basis of n independent holomorphic solutions at all other points. Fur thermorez = 0
is necessarily a regular singular point and ∞ is an irregular singular point of a restricted
type. This result goes a long way towards explaining why all t he known E∗-functions are
of hypergeometric type. Andr´ e [7] applied this characteri zation to give a new proof of
the Siegel-Shidlovskii theorem. Finally we remark that alt hough transcendence results
are usually associated to E-functions and irrationality results to G-functions, in 1996
Andr´ e [5] obtained transcendence results for certain G-function values.
Returning to Euler’s constant, in 1968 Mahler [209] applied Shidlovskii’s methods to
certain Bessel functions. For example
J0(z) =
∞∑
n=0
(−1)n
(n!)2 (z
2 )2n
is a Bessel function of the ﬁrst kind, and
Y0(z) = 2
π
(
log(z
2 ) +γ
)
J0(z) + 2
π
( ∞∑
n=1
(−1)n−1 Hn
(n!)2 (z2
4 )n
)
(3.16.1)
is a Bessel function of the second kind, see [1, (9.1.13)]. He re J0(z) is an E∗-function,
but Y0(z), which contains Euler’s constant in its expansion (3.16.1 ), is not, because it
has a logarithmic singularity at x = 0. However the modiﬁed function
˜Y0(z) := π
2Y0(z) −
(
log(z
2 ) +γ
)
J0(z) =
∞∑
n=1
(−1)n−1 Hn
(n!)2 (z2
4 )n
is an E∗-function, and Mahler uses this fact. He noted the following special case of his
general results.
Theorem 3.16.1. (Mahler 1968) The number
π
2
Y0(2)
J0(2) −γ
is transcendental.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 75
We have J0(2) = ∑ ∞
n=0
(−1)n
(n!)2 and π
2Y0(2) = γJ0(2) +∑ ∞
n=1(−1)n−1 Hn
(n!)2, from which
it follows that Mahler’s transcendental number is
π
2
Y0(2)
J0(2) −γ =
∑ ∞
n=1
(−1)n−1Hn
(n!)2
∑ ∞
n=0
(−1)n
(n!)2
.
More recent transcendence results apply to Euler’s constan t along with other con-
stants. In 2012 Rivoal [264] proved a result which, as a speci al case, implies the tran-
scendence of at least one of the Euler constant γ and the Euler-Gompertz constant δ. It
uses the Shidlovskii method and improves on an observation o f Aptekarev [13] that at
least one of γ andδ must be irrational. This transcendence of at least one of γ andδ was
also established about the same time by Kh. and T. Hessami Pil ehrood [163, Corollary
3].
Theorem 3.16.2. (Rivoal 2012) Euler’s constantγ and the Euler-Gompertz constant
δ :=
∫ ∞
0
e−w
1 +wdw =
∫ 1
0
dv
1 − logv
together have the following properties:
(1) (Simultaneous Diophantine Approximation) One cannot a pproximate the pair (γ,δ )
very well with rationals (p
q, r
q ) having the same denominator. For each ǫ >0 there is a
constantC(ǫ)> 0 such that for all integers p,q,r with q ⁄= 0, there holds
|γ −p
q | + |δ − r
q | ≥ C(ǫ)
H 3+ǫ,
whereH = max(|p|, |q|, |r|).
(2) (Transcendence) The transcendence degree of the ﬁeld Q(e,γ,δ ) generated by e,γ
and δ over the rational numbers Q is at least two.
Proof. This follows from a much more general result of Rivoal’s [264 , Theorem 1], which
concerns values of the function
Gα(z) := z−α
∫ ∞
0
(t +z)α−1e−tdt.
Here we specialize to the case α = 0, and on taking z = 1 we have
G0(1) =
∫ ∞
0
e−t
t + 1dt =δ,
using Hardy’s integral (2.5.10). The function G0(z) satisﬁes a linear diﬀerential equation,
but is not an E-function in the sense of transcendence theory. Rivoal make s use of the
identity
γ + logz = −e−zG0(z) − E (−z), (3.16.2)
valid for z ∈ C /integerdivide R≤0, where the entire function
E(z) :=
∞∑
n=1
zn
n ·n!,
is an E∗-function.
Result (i) follows from the assertion of Theorem 1 (ii) of Riv oal [264], specialized to pa-
rameter valuesα = 0 and z = 1. This result uses explicit Hermite-Pad´ e approximants to
the E∗-functions 1,ez, Eα(z), where Eα(z) = ∑ ∞
m=0
zm
m!(m+α+1) , with α ⁄= −1, −2, −3,... .
Here E(z) corresponds to α = −1 with the divergent constant term dropped from the
power series expansion.
76 JEFFREY C. LAGARIAS
Result (ii) follows from the assertion of Theorem 2 (ii) of Ri voal [264], which asserts
for (complex) algebraic numbers z ⁄∈(−∞, 0] that the ﬁeld generated over Q by the
three numbers ez, γ+ logz, G0(z) has transcendence degree at least two. It makes use
of (3.16.2), which can be rewritten as the integral identity
−γ = logz +z
∫ 1
0
e−tz logtdt +e−z
∫ ∞
0
e−t
t +zdt
It uses the specialization z = 1, which essentially gives Hardy’s identity (2.5.11) divi ded
bye, which we may rewrite as
−E(−1) = γ + δ
e.
The result then follows using Shidlovskii’s Second Fundame ntal Theorem [271, p. 123].
□
Rivoal [264] remarks that the transcendence result Theorem 3.16.2 (2) is implicit in
the approach that Mahler [209] formulated in 1968. At the end of his paper Mahler [209,
p. 173] states without details that his method extends to sho w that for rational ν0 > 0
and nonzero algebraic numbers α, the integrals
Ik(ν0,α ) :=
∫ 1
0
xν0−1(logx)ke−αxdx, k = 0, 1, 2,...
are algebraically independent transcendental numbers. Ch oosing ν0 = 1,α = 1 and
k = 0, 1, we have
I0(1, 1) :=
∫ 1
0
e−xdx = 1 − 1
e,
and, using (2.5.9),
I1(1, 1) =
∫ 1
0
(logx)e−xdx =
∫ ∞
0
(logx)e−xdx − 1
e
∫ ∞
0
log(x + 1)e−xdx = −γ −δ
e.
Mahler’s statement asserts that these are algebraically in dependent transcendental num-
bers. This assertion implies that Q(γ,δ,e ) has transcendence degree at least two over
Q.
We next present recent results which concern the transcende nce of collections of gener-
alized Euler constants discussed in Section 3.8. These resu lts are applications of Baker’s
results on linear forms in logarithms, and allow the possibi lity of one exceptional alge-
braic value. Recall that the Euler-Lehmer constants, for 0 ≤h < kstudied by Lehmer
[201], are deﬁned by
γ(h,k ) := lim
x→∞
( ∑
0≤n<x
n≡h ( mod k)
1
n − logx
k
)
.
In 2010 M. R. Murty and N. Saradha [228, Theorem 1] obtained th e following result.
Theorem 3.16.3. (Murty and Saradha 2010) In the inﬁnite list of Euler-Lehmer con-
stants
{γ(h,k ) : 1 ≤h<k, for all k ≥ 2},
at most one value is an algebraic number. If Euler’s constant γ is an algebraic number,
then only the number γ(2, 4) = 1
4γ in the above list is algebraic.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 77
Their proof uses the fact that a large set of linear combinati ons of γ(h,k ) are equal to
logarithms of integers. Then Baker’s bounds for linear form s in logarithms of algebraic
numbers are applied to derive a contradiction from the assum ption that the set contains
at least two algebraic numbers. An immediate consequence of Theorem 3.16.3 is the fact
that over all rational numbers 0 < x ≤ 1 at least one of Γ( x), Γ ′(x) is transcendental,
with at most one possible exceptional x. ([228, Corollary]), see also Murty and Saradha
[227].
In a related direction Murty and Zaytseva [229, Theorem 4] ob tained a corresponding
transcendence result for the generalized Euler constants γ(Ω) associated to a ﬁnite set Ω
of primes that were introduced by Diamond and Ford [71]. Reca ll from Section 3.8 that
these constants are obtained by setting ζΩ (s) = ∏
p∈Ω
(
1 −p−s
)
ζ(s) and deﬁning γ(Ω)
as the constant term in its Laurent expansion around s = 1, writing
ζΩ (s) = D(Ω)
s − 1 +γ(Ω) +
∞∑
n=1
γn(Ω)(s − 1)n.
In particular γ(∅) = γ.
Theorem 3.16.4. (Murty and Zaytseva 2013) In the inﬁnite list of Diamond-Ford gen-
eralized Euler constants γ(Ω) where Ω runs over all ﬁnite subsets of primes (including
the empty set), all numbers are transcendental with at most o ne exception.
The constants γ(Ω) can be expressed as ﬁnite linear combinations of Euler-L ehmer
numbers, cf. (3.8.1), so this result is closely related to th e previous theorem. This result
is also proved by contradiction, using Baker’s results on li near forms in logarithms. If γ
were algebraic then γ(∅) would be the unique exceptional value. However one expects
there to be no algebraic value in the list.
