---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-017-39-eulers-constant-and-extreme-values-of-1it-and
section_title: "Euler's constant and extreme values of (1+it) and L(1, -d)"
section_number: 3.9
pages: 48-51
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
deepest questions in number theory concern the distributio n of values of the Riemann
zeta function and its generalizations, Dirichlet L-functions. In this section we consider
such value distributions at the special point s = 1 and on the vertical line Re( s) = 1.
Here Euler’s constant appears in connection with the size of extreme values of ζ(1 +it)
as t → ∞ . It also appears in the same guise in connection with extreme values of the
DirichletL-functionL(s,χ −d) at the point s = 1 where χ−d is the real primitive Dirichlet
character associated to the quadratic ﬁeld Q(
√
−d), and we let d → ∞. (The quantity −d
denotes a fundamental discriminant of an imaginary quadrat ic ﬁeld, which is necessarily
squarefree away from the prime 2.) In both case these connect ions were ﬁrst made by
J. E. Littlewood. Some of his results are conditional on the R iemann hypothesis or the
generalized Riemann hypothesis, while others are uncondit ional.
In these results Euler’s constant occurs by way of Merten’s T heorem 3.3.2. The basic
idea, in the context of large values of |ζ(1 +it)|, is that large values will occur (only)
when a suitable ﬁnite truncation of its Euler product repres entation is large, and this in
turn will occur when the phases of the individual terms in the product line up properly.
Mertens’s theorem is then used in estimating the size of this Euler product.
We ﬁrst consider extreme values of ζ(1 +it). To place results in context, it is known
unconditionally that |ζ(1 + it)| = O(log |t|) and that 1
|ζ(1+it)| = O(log |t|) as |t| → ∞ .
In 1926 Littlewood determined, assuming the Riemann hypoth esis, the correct maximal
order of growth of the Riemann zeta function on the line Re( s) = 1, and in 1928 he
obtained a corresponding bound for 1
ζ(1+it) .
Theorem 3.9.1. (Littlewood 1926, 1928) Assume the Riemann hypothesis. Then
(1) The maximal order of |ζ(1 +it)| is at most log logt, with
lim sup
t→∞
|ζ(1 +it)|
log logt ≤ 2eγ.
(2) The maximal order of 1
|ζ(1+it)| is at most log logt, with
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 49
lim sup
t→∞
1
|ζ(1 +it)| log logt ≤ 2
ζ(2)eγ
Proof. The bound (1) is [205, Theorem 7] and the bound (2) is [206, The orem 1]. □ .
Littlewood also established unconditionally a lower bound for the quantity in (1) and,
conditionally on the Riemann hypothesis, a lower bound for t hat in (2), both of which
matched the bounds above up to a factor of 2. In 1949 a method of Chowla [58] made
this lower bound for the quantity in (2) unconditional. Thes e combined results are as
follows.
Theorem 3.9.2. (Littlewood 1926, Titchmarsh 1933) The following bounds hold uncon-
ditionally.
(1) The maximal order of |ζ(1 +it)| is at least log logt, with
lim sup
t→∞
|ζ(1 +it)|
log logt ≥eγ.
(2) The maximal order of 1
|ζ(1+it)| is at least log logt, with
lim sup
t→∞
1
|ζ(1 +it)| log logt ≥ 1
ζ(2)eγ
Proof. The bound (1) is Theorem 8 of [205]. The lower bound (2) was pro ved, assuming
the Riemann hypothesis, in 1928 by Littlewood [206]. An unco nditional proof was later
given by Titchmarsh [299], see also [300, Theorem 8.9(B)]. □
Littlewood’s proof of (1) used Diophantine approximation p roperties of the values
logp for primes p, namely the fact that they are linearly independent over the rationals.
This guarantees that there exist suitable values of t where the all terms in the Euler
product∏
p≤X(1 − 1
p1+it )−1 have most phases t logp near 0 (mod 2 π) for p ≤X.
Littlewood was struck by the fact that the unconditional low er bound for
lim supt→∞
|ζ(1+it)|
log logt in Theorem 3.9.2(1) and the conditional upper bound for it gi ven in
Theorem 3.9.1(1) diﬀer by the simple multiplicative factor 2 . He discusses this fact at
length in [206], [207]. The Riemann hypothesis is not suﬃcie nt to predict the exact value!
It seems that more subtle properties of the Riemann zeta func tion, perhaps related to
Diophantine approximation properties of prime numbers or o f the imaginary parts of
zeta zeros, will play a role in determining the exact constan t. Littlewood favored the
right answer as being the lower bound in Theorem 3.9.2 saying ([207, p. 359]):
The results involving c [= eγ] are evidently ﬁnal except for a certain
factor 2. I showed also that on a certain further hypothesis ( which there
is, perhaps, no good reason for believing) this factor 2 disa ppears.
In the fullness of time this statement has been elevated to a c onjecture attributed to
Littlewood.
There is now relatively strong evidence favoring the conjec ture that the lower bound
(1) in Theorem 3.9.2 should be equality. In 2006 Granville an d Soundararajan [143] ob-
tained a bound for the frequency of occurrence of extreme val ues of |ζ(1+it)|, considering
the quantity
ΦT (τ ) := 1
T meas{t ∈ [T, 2T ] : |ζ(1 +it)|>e γτ },
where meas denotes Lebesgue measure. They established a res ult [143, Theorem 1]
showing that for all suﬃciently large T , uniformly in the range 1 ≪τ ≤ log logT + 20,
50 JEFFREY C. LAGARIAS
there holds
ΦT (τ ) = exp
(
− 2eτ −C−1
τ
(
1 +O( 1√τ + ( eτ
logT )1/2)
))
. (3.9.1)
where C is a positive constant. An extension of these ideas establis hed the following
result ([143, Theorem 2]).
Theorem 3.9.3. (Granville and Soundararajan 2006) For all suﬃciently large T , the
measure of the set of points t in [T, 2T ] having
|ζ(1 +it)| ≥ eγ(
log logT + log log logT − log log log logT − logA +O(1)
)
is at least T 1− 1
A, uniformly for A ≥ 10.
They observe that if the estimate (3.9.1) remained valid wit hout restriction on the
range of τ , this would correspond to the following stronger assertion .
Conjecture 3.9.4. (Granville and Soundararajan 2006) There is a constant C1 such
that for T ≥ 10,
max
T ≤t≤2T
|ζ(1 +it)| =eγ(
log logT + log log logT +C1 +o(1)
)
This conjecture implies that the lower bound (1) in Theorem 3 .9.2 would be an equality.
We next consider the distribution of extreme values of the Di richlet L-functions
L(s,χ −d) at s = 1, for real primitive characters χ−d(n) = ( −d
n ), where −d is the discrim-
inant of an imaginary quadratic ﬁeld Q(
√
−d). The Dirichlet L-function
L(s,χ −d) =
∞∑
n=1
(−d
n
)
n−s,
is a relative of the Riemann zeta function, having an Euler pr oduct and a functional
equation. Dirichlet’s class number formula states that for a fundamental discriminant
−d with d> 0,
L(1,χ −d) = 2πh (−d)
w−d
√
d
,
where h(−d) is the order of the ideal class group in Q(
√
−d) and w−d is the number of
units in Q(
√
−d) so that w−d = 2 for d >4, w−3 = 6 and w−4 = 4. Thus the size of
L(1,χ −d) encodes information on the size of the class group, and the f ormula shows that
L(1,χ −d)> 0.
Theorem 3.9.5. (Littlewood 1928) Assume the Generalized Riemann hypothesis for
all real primitive characters L(s,χ −d) where −d is the discriminant of an imaginary
quadratic ﬁeld Q(
√
−d). Then:
(1) The maximal order of L(1,χ −d) is at most log logd, with
lim sup
d→∞
L(1,χ −d)
log logd ≤ 2eγ.
(2) The maximal order of 1
L(1,χ−d) is at most log logd, with
lim sup
d→∞
1
L(1,χ −d) log logd ≤ 2
ζ(2)eγ.
Proof. The bounds (1) and (2) are the content of [207, Theorem 1]. □
There are corresponding unconditional lower bounds that di ﬀer from these by a factor
of 2, as noted by Littlewood in 1928 for the bound (1), and comp leted by a result of
Chowla [58] for the bound (2).
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 51
Theorem 3.9.6. (Littlewood 1928, Chowla 1949) The following bounds hold uncondi-
tionally as d → ∞ with −d a fundamental discriminant.
(1) The maximal order of L(1,χ −d) is at least log logd, with
lim sup
d→∞
L(1,χ −d)
log logd ≥eγ.
(2) The maximal order of 1
L(1,χ−d) is at least log logd, with
lim sup
d→∞
1
L(1,χ −d) log logd ≥ 1
ζ(2)eγ.
Proof. The bound (1) is due to Littlewood [207]. The bound (2) is due t o Chowla [58,
Theorem 2]. □
There is again a factor of 2 diﬀerence between the uncondition al lower bound and the
conditional upper bound. In 1999 Montgomery and Vaughan [22 2] formulated a model
for the general distribution of sizes of Dirichlet characte r values at s = 1, and based on
it they advanced very precise conjectures in favor of the low er bounds being the correct
answer, as follows.
Conjecture 3.9.7. (Montgomery and Vaughan 1999)
(1) For each ǫ> 0, for all D ≥D(ǫ) there holds
max
d≤D
L(1,χ −d) ≤eγ log logD + (1 +ǫ) log log logD,
(2) For each ǫ> 0, for all D ≥D(ǫ) there holds
max
d≤D
1
L(1,χ −d) ≤ 1
ζ(2)eγ log logD +O
( 1
(log logD)(log log logD)
)
.
In 2003 Granville and Soundararajan [142] obtained detaile d probabilistic estimates for
the number of characters having extreme values eγτ . Their results imply unconditionally
that there are inﬁnitely many d with
L(1,χ −d) ≥eγ(
log logd + log log logd − log log log logd − 10
)
.
In their later paper [143, Theorem 3] they sketched a proof th at for any ﬁxed A ≥ 10
for all suﬃciently large primes q there are at least q1− 1
A Dirichlet characters χ (modq)
such that
|L(1,χ )| ≥ eγ(
log logd + log log logd − log log log logd − logA +O(1)
)
.
Finally we remark on a related problem, concerning the distr ibution of the phase
arg(ζ(1 +it)). In 1972 Pavlov and Faddeev [243] observed that the phase o f ζ(1 +it)
appears in the scattering matrix data for the hyperbolic Lap lacian operator acting on
the modular surface X(1) = PSL (2, Z)\H, where H = {z = x +iy : y = Im(z) > 0}
denotes the upper half plane. Then in 1980 Lax and Phillips [1 99, Sect. Theorem 7.19]
treated this case as an example of their version of scatterin g theory for automorphic
functions (given in [198]). Recently Y. Lamzouri [194] obta ined interesting results on
the joint distribution of the modulus and phase ( |ζ(1 +it)|, arg(ζ(1 +it))).
