---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-019-31-free-resolvent-in-odd-dimensions
section_title: "Free resolvent in odd dimensions"
section_number: 3.1
pages: 106-118
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
3. FREE RESOLVENT IN ODD DIMENSIONS
The main advantage of odd dimensions greater than one is the strong
Huyghens principle for the wave equation: if □u = 0 and the support of
initial data lies in |x| < R then support of u(t, •) lies in |t|−R < |x| < |t|+R.
The weak Huyghens principle valid in all dimensions says only that the
support of u(t, •) lies in |x| < |t| + R.
One consequence of the strong Huyghens principle is the analytic con-
tinuation of (−∆−λ2)−1 from Im λ > 0 to C.
3.1. FREE RESOLVENT IN ODD DIMENSIONS
The outgoing resolvent of the free Laplacian is deﬁned just as in the case of
dimension one:
(3.1.1)
R0(λ) := (−∆−λ2)−1 : L2(Rn) −→L2(Rn) ,
Im λ > 0 .
Its existence follows from using the Fourier transform which provides an
explicit diagonalization of −∆:
(3.1.2)
R0(λ)ϕ(x) :=
1
(2π)n
Z
Rn
ei⟨ξ,x⟩
|ξ|2 −λ2 bϕ(ξ)dξ ,
Im λ > 0 ,
bϕ(ξ) :=
Z
Rn ϕ(x)e−i⟨x,ξ⟩dx.
This formula is of course valid in all dimension but the operator R0(λ) has
much nicer properties when n is odd.
3.1.1. Relation to the wave equation. We will starts our presentation
with the properties of the wave equation. Thus we consider its unique for-
ward fundamental solution:
(3.1.3)
□E+ := (∂2
t −∆)E+ = δ0(x)δ0(t) ,
supp E+ ⊂{t ≥0} .
For n odd we have a particularly nice expression for the distribution E+.
Its action on ϕ ∈C∞
c (Rt × Rn
x) is given by
⟨E+, ϕ⟩=
Z ∞
0
⟨E+(t), ϕ(t, •)⟩dt ,
⟨E+(t), ψ⟩:=
1
4πk
 d
ds
k−1
eψ(√s)|s=t2,
n = 2k + 1,
t > 0,
eψ(r) := rn−2
Z
|ω|=1
ψ(rω)dω ,
(3.1.4)
and we have a distributional convergence E+(t) →0, E′
+(t) →δ0 as t →0+
– see [Ev98, §2.4.1] or [H¨oI, Section 6.2].
3.1. FREE RESOLVENT IN ODD DIMENSIONS
107
The crucial fact seen from this expression is the support property of E+:
for odd n ≥3
(3.1.5)
supp E+ = {(x, t) : |x| = |t|, t ≥0} .
This implies the strong Huyghens principle:
□u = f, supp f ⊂[−R, R]t × BRnx(0, R) , u|t<−R = 0 =⇒
u(t, x) = 0 ,
for |x| < t −2R.
The weak Huyghens principle valid in all dimensions says that u(t, x) = 0
for |x| > t + 2R.
The distribution E+(t) appearing in (3.1.4) is used to solve the initial
value problem:
□u = 0 , u(0, x) = ϕ0(x) ,
∂tu(0, x) = ϕ1(x) ,
u(t, x) = E+(t) ∗ϕ1(x) + ∂tE+(t) ∗ϕ0(x) ,
ϕj ∈C∞(Rn) ,
t ≥0.
(3.1.6)
Here u ∗v denotes the convolution of a compactly supported distribution u
with a smooth function v. Putting
E(t) :=

E+(t),
t > 0,
−E+(−t),
t < 0,
E(0) := 0, gives
E(t) ∈C∞(Rt; D′(Rn)).
The solution of (3.1.6) can also be given using the spectral decomposition
of −∆and the functional calculus – this corresponds to the Fourier transform
decomposition:
u(t, x) = sin(t
√
−∆)
√
−∆
ϕ1(x) + cos(t
√
−∆)ϕ0(x) ,
f(
√
−∆)ϕ(x) :=
1
(2π)n
Z
Rn f(|ξ|)ei⟨x,ξ⟩bϕ(ξ)dξ ,
(3.1.7)
where f(ρ) = sin tρ/ρ or f(ρ) = cos tρ.
If we write
U(t) := sin(t
√
−∆)
√
−∆
,
then a comparison with (3.1.6) gives the Schwartz kernel of U(t):
(3.1.8)
U(t, x, y) = E(t, x −y),
see [H¨oI, Section 6.1] for the details on the pull back (by (x, y) 7→x −y
here) of distributions.
The strong Huyghens principle (3.1.5) implies that
(3.1.9)
(U(t)v) (x) = 0,
t > sup{|x −y|: y ∈supp v}.
108
3. FREE RESOLVENT IN ODD DIMENSIONS
For future reference we note that the spectral representation immediately
gives
(3.1.10)
∂k
t U(t) : Hs(Rn) −→Hs−k+1(Rn) ,
k ∈N ,
s ∈R .
The free resolvent R0(λ) given by (3.1.2) can be written using U(t):
(3.1.11)
R0(λ) =
Z ∞
0
eiλtU(t)dt .
In fact, for Im λ > 0,
1
|ξ|2 −λ2 =
Z ∞
0
sin t|ξ|
|ξ|
eitλdt ,
Im λ > 0 ,
where the integral converges since supλ∈R | sin tλ/λ| = |t|.
The formula
(3.1.11) then follows from (3.1.2) and (3.1.7).
This representation gives us the following important result:
THEOREM 3.1 (Free resolvent in odd dimensions). Suppose that
n ≥3 is odd. Then the resolvent deﬁned by
R0(λ) = (−∆−λ2)−1 : L2(Rn) →L2(Rn) ,
for Im λ > 0, continues analytically to an entire family of operators
R0(λ) : L2
comp(Rn) −→L2
loc(Rn) .
For any ρ ∈C∞
c (Rn) we have the following estimates:
(3.1.12)
ρR0(λ)ρ = O((1 + |λ|)j−1eL(Im λ)−) : L2(Rn) −→Hj(Rn) ,
j = 0, 1, 2, where L > diam (supp ρ) := sup{|x −y| : x, y ∈supp ρ}.
Proof. 1. For the statement about holomorphy it suﬃces show that for any
ρ ∈C∞
c (Rn),
ρR0(λ)ρ : L2 −→L2
continues from Im λ > 0 to an entire family of bounded operators.
2. If L > diam supp ρ then (3.1.9) gives ρU(t)ρ = 0 for t ≥L. Then (3.1.11)
shows that, for Im λ > 0 at ﬁrst,
(3.1.13)
ρR0(λ)ρ =
Z L
0
eiλtρU(t)ρ dt .
The right hand side is now deﬁned and, as an operator L2(Rn) →L2(Rn),
holomorphic for λ ∈C.
3. Since U(t) = sin t
√
−∆/
√
−∆, and supλ∈R | sin tλ/λ| = |t|, we have
∥U(t)∥L2→H1 ≤C∥U(t)∥L2→L2 + C∥
√
−∆U(t)∥L2→L2
= O(|t| + 1) .
3.1. FREE RESOLVENT IN ODD DIMENSIONS
109
This and (3.1.13) give the bound (3.1.12) for j = 1. For j = 0 we write
λρR0(λ)ρ =
Z L
0
Dt(eiλt)ρU(t)ρdt = −
Z L
0
eiλtρDtU(t)ρdt .
We have
DtU(t) = −i cos t
√
−∆= OL2→L2(1) ,
and the bound (3.1.12) for j = 0 follows.
4.
Finally, we consider (3.1.12) for j = 2.
Suppose that ρ1 ∈C∞
c (Rn)
satisﬁes
ρ1 = 1
near supp ρ,
diam(supp ρ1) < L.
Since (−∆−λ2)R0(λ) = I, we have
∥ρR0(λ)ρ∥L2→H2 ≤C∥∆ρR0(λ)ρ∥L2→L2 + C∥ρR0(λ)ρ∥L2→L2
≤C∥ρ∆R0(λ)ρ∥L2→L2 + C∥[∆, ρ](ρ1R0(λ)ρ1)ρ∥L2→L2
+ C∥ρR0(λ)ρ∥L2→L2
≤C|λ|2∥ρR0(λ)ρ∥L2→L2 + C∥ρ1R0(λ)ρ1∥L2→H1
+ C∥ρR0(λ)ρ∥L2→L2 + C ,
for some constants C (which may change from line to line). Hence (3.1.12)
for j = 2 follows from the estimates for j = 0, 1.
□
The wave equation representation and the formulæ for E(t) (and hence
U(t) in view of (3.1.8)) given in (3.1.4) can be used to derive an explicit
formula for the Schwartz kernel of R0(λ), R0(λ, x, y). Instead we take a
direct approach based on the Fourier transform representation (3.1.2).
3.1.2. An explicit formula for R0(λ) in odd dimensions. We start
with the following
LEMMA 3.2 (Oscillatory integrals over Sn−1). Suppose that n ≥3
is odd and dω denotes the standard measure on Sn−1 (induced from the
Lebesgue measure on Rn, Sn−1 := {x : |x| = 1, x ∈Rn}).
Then for ζ ∈R, and x ∈Rn,
Z
Sn−1 eiζ⟨ω,x⟩dω = 2π
n−1
2

eiζ|x|Fn(ζ|x|) + e−iζ|x|Fn(−ζ|x|)

,
(3.1.14)
where Fn(k) is given by
(3.1.15)
Fn(k) := e−2ik(−∂k)
n−3
2

e2ik/ik
n−1
2

,
REMARK. The integral in (3.1.14) can be expressed using the Bessel
function J n−2
2
but we take a direct approach.
110
3. FREE RESOLVENT IN ODD DIMENSIONS
Proof. 1.
It is clear that the right hand side is a function of ζ and |x|.
Hence we can assume that x = |x|e1 where e1 = (1, 0, . . . , 0) ∈Rn. Using
the parametrization of Sn−1 by BRn−1(0, 1):
ω = (±
p
1 −r2, rθ),
θ ∈Sn−2,
0 ≤r ≤1,
and putting cn := vol (Sn−2) and k := ζ|x|, we have
Z
Sn−1 eik⟨ω,e1⟩dω = cn
Z 1
0

eik
√
1−r2 + e−ik
√
1−r2
rn−2
√
1 −r2 dr
= 2cn
Z 1
0
cos(ky)(1 −y2)
n−3
2 dy
= 2cn(1 + ∂2
k)
n−3
2
Z 1
0
cos(ky)dy
= cn(1 + ∂2
k)
n−3
2
eik −e−ik
ik

.
2. Putting Dk := (1/i)∂k, we factorize
(1 + ∂2
k)
n−3
2
= (1 + Dk)
n−3
2 (1 −Dk)
n−3
2
= (e−ikDkeik)
n−3
2 (−eikDke−ik)
n−3
2
= e−ikD
n−3
2
k
e2ik(−Dk)
n−3
2 e−ik
= e−ik(−∂k)
n−3
2 e2ik(−∂k)
n−3
2 e−ik.
Hence
(1 + ∂2
k)
n−3
2
eik
ik

= e−ik(−∂k)
n−3
2 e2ik(−∂k)
n−3
2 (1/ik)
=
  n−3
2

! e−ik(−∂k)
n−3
2

e2ik/ik
n−1
2

,
with the action on −e−ik/ik obtained by taking complex conjugates. We
now recall that cn = 2π(n−1)/2/
  n−3
2

! which gives (3.1.14).
□
From Lemma 3.2 we obtain a formula for the Schwartz kernel of R0(λ):
THEOREM 3.3 (Schwartz kernel of the resolvent in odd dimen-
sions). Suppose that n ≥3 is odd. Then the Schwartz kernel of the resolvent
R0(λ) deﬁned in Theorem 3.1 is given by
(3.1.16)
R0(λ, x, y) =
eiλ|x−y|
|x −y|n−2 Pn(λ|x −y|),
Pn(k) := i2−n+1π−n−1
2 kn−2Fn(k),
3.1. FREE RESOLVENT IN ODD DIMENSIONS
111
where Fn is given in (3.1.14); Pn is a polynomial of degree (n −3)/2 with
Pn(0) =
(n −3)!
π
n−1
2 2n−1  n−3
2

!
,

z
n−3
2 Pn(1/z)

|z=0 = 1
4π
1
(2πi)
n−3
2
.
(3.1.17)
REMARK. Formulæ (3.1.17) give the extremal coeﬃcients of the poly-
nomial Pn(z): Pn(0) determines the leading asymptotic of R0(λ, x, y) as
|x −y| →0 and, (z
n−3
2 Pn(1/z))z=0, the leading asymptotic as |x −y| →∞.
In dimension n = 3, (3.1.16) takes the simple form
R0(λ, x, y) =
eiλ|x−y|
4π|x −y|.
Proof. 1. We prove the formula for Im λ > 0 and continue both sides ana-
lytically in λ. We start by rewriting (3.1.2) using polar coordinates ξ = ζω,
ω ∈Sn−1, ζ ∈R and Lemma 3.2:
R0(λ, x, y) =
1
(2π)n
Z ∞
0
Z
Sn−1
eiζ⟨ω,x−y⟩
ζ2 −λ2 dωζn−1dζ
= 1
2
1
(2π)n
Z
R
Z
Sn−1
eiζ⟨ω,x−y⟩
ζ2 −λ2 dωζn−1dζ
=
1
2nπ
n+1
2
Z
R
eiζ|x−y|Fn(ζ|x −y|) ζn−1
ζ2 −λ2 dζ
+
1
2nπ
n+1
2
Z
R
e−iζ|x−y|Fn(−ζ|x −y|) ζn−1
ζ2 −λ2 dζ.
We note that switching to the integral over (0, ∞) to the integral over R
was justiﬁed as for n odd ζn−1 = (−ζ)n−1.
2. For |x −y|̸ = 0, the functions Fn(±ζ|x −y|)ζn−1 are holomorphic in ζ
and hence we can deform the contours in the two integrals on the right hand
side: to Im ζ = N →∞and Im ζ = −N →∞, respectively. For the ﬁrst
integral we obtain a contribution from the pole at ζ = λ and for the second
from the pole at ζ = −λ. The residue theorem then gives
(3.1.18)
R0(λ, x, y) = 2−n+1π−n−1
2 ieiλ|x−y|λn−2Fn(λ|x −y|),
and this gives (3.1.16).
112
3. FREE RESOLVENT IN ODD DIMENSIONS
3.
To compute the highest and lowest coeﬃcients of Pn we use (3.1.15)
which gives
Pn(0) = π−n−1
2 2−n+1   n−1
2
   n−1
2
+ 1

· · ·
  n−1
2
+ n−5
2

= π−n−1
2 2−n+1 (n −3)!
  n−3
2

! .
Similarly we obtain the formula for the highest coeﬃcient of Pn(z).
□
We ﬁnish with an explicit version of Stone’s formula (B.1.12) for the free
Laplacian in odd dimensions:
THEOREM 3.4 (Stone’s formula for the free Laplacian). Suppose
n ≥3 is odd and R0(λ) = (−∆−λ2)−1, Im λ > 0.
Then the analytic
continuation of the Schwartz kernel R0(λ, x, y) satisﬁes
(3.1.19) R0(λ, x, y) −R0(−λ, x, y) = i
2
λn−2
(2π)n−1
Z
Sn−1 eiλ⟨ω,x−y⟩dω,
λ ∈C,
where dω denotes the standard measure on Sn−1.
REMARK. We refer to (3.1.19) as Stone’s formula as it is special case
of a formula valid for all self-adjoint operators – see Theorem B.10. The
right hand side is related to the spectral measure of −∆obtained using the
Fourier transform and the left hand side is the diﬀerence of boundary values
of resolvents at the real axis: for λ > 0,
R0(λ) = lim
ε→0+(−∆−λ2 −iε)−1,
R0(−λ) = lim
ε→0+(−∆−λ2 + iε)−1,
where the limits are taken in the sense of operators C∞
c (Rn) →C∞(Rn)
(with ﬁner formulations possible).
Proof. We could use contour deformation starting with (3.1.2) as in §3.1.4
below but we can use (3.1.18) and Lemma 3.2.
Indeed, from (3.1.18) we see that
R0(λ, x, y) −R0(−λ, x, y) =
i2−n+1π−n−1
2 λn−2(eikFn(k) + e−ikFn(−k))|k=λ|x−y|,
which combined with (3.1.14) gives (3.1.19).
□
3.1.3. Asymptotic behaviour of R0(λ)f. The next theorem gives asymp-
totics of R0(λ)f, f ∈E′(Rn) as |x| →∞for λ̸ = 0.
This result does not depend on the parity of the dimension.
3.1. FREE RESOLVENT IN ODD DIMENSIONS
113
THEOREM 3.5 (Outgoing asymptotics). Suppose that n ≥3 is odd
and that f ∈E′(Rn) is a compactly supported distribution (or f ∈S (Rn)).
Then for λ ∈R \ 0,
R0(λ)f(|x|θ) = eiλ|x||x|−n−1
2 h(|x|, θ) ,
h(x, θ) ∼
∞
X
j=0
|x|−jhj(θ) ,
h0(θ) = 1
4π
 λ
2πi
 1
2 (n−3)
ˆf(λθ) ,
(3.1.20)
as |x| →∞.
Proof. 1. The proof is based on the formula (3.1.16) for the Schwartz kernel
of R0(λ) and the following expansions valid as |x| →∞:
|x −y| = |x|(1 −2⟨x/|x|, y⟩/|x| + |y|2/|x|2)
1
2
= |x| −⟨x/|x|, y⟩+ (|y|2/2 −⟨x/|x|, y⟩2/2)/|x| + · · ·
= |x| −⟨x/|x|, y⟩+
K−1
X
k=1
ak(y, x/|x|)|x|−k + O(|y|K+1|x|−K).
(3.1.21)
The last bound is valid for y ∈Rn, |x| > 1 and |ak(y, ω)| ≤Ck|y|k+1.
Similarly,
|x −y|−p = |x|−p(1 −2⟨x/|x|, y⟩/|x| + |y|2/|x|2)−p/2
= |x|−p (1 −p⟨x/|x|, y⟩/|x| + · · · )
= |x|−p
 
1 +
K−1
X
k=1
bk(y, x/|x|)|x|−k + O(|y|K|x|−K)
!
,
(3.1.22)
where |bk(y, ω)| ≤Ck|y|k.
2. We now use (3.1.16) and (3.1.17) (see the remark following the theorem)
to write
R0(λ, x, y) = 1
4π
λ
n−3
2
(2πi)
n−3
2
eiλ|x−y|
|x −y|
n−1
2

1 + · · · + an|x −y|−n−3
2

.
Pairing this with f(y) ∈E′(Rn) (or integrating against f(y) ∈S (Rn)) and
using expansions (3.1.21) and (3.1.22) gives (3.1.20).
□
3.1.4. Continuation of the resolvent using contour deformation.
We will now consider another way of continuing the resolvent kernel R0(λ, x, y).
To streamline the notation we will write
R0(λ, x, y) = R0(λ, x −y),
114
3. FREE RESOLVENT IN ODD DIMENSIONS
0
λ
−λ
γn(λ), n odd
0
λ
−λ
γn(λ), n even
Figure 3.1.
Contour deformation used to deﬁne R0(λ) for Im λ ≥0.
and we think of R0(λ, x) as a distribution in the x variables.
Then for
ϕ ∈C∞
c (Rn) (for any n, odd or even)
(3.1.23)
R0(λ)(ϕ) =
1
(2π)n
Z
Rn
bϕ(ξ)
|ξ|2 −λ2 dξ,
Im λ > 0,
where the left hand side is understood as the distributional pairing of R0(λ)(x)
and ϕ(x).
REMARK. The spectral representation (3.1.23) immediately implies bounds
on the free resolvent for Im λ > 0:
∥R0(λ)∥L2→Hk ≃sup
t>0
(1 + t)k/2
|t −λ2|
≤C′
⟨λ⟩k
|λ| Im λ,
k = 0, 1, 2.
(3.1.24)
This estimate is independent of the dimension.
We can re-write the integral in (3.1.23) using polar coordinates in ξ = ρθ,
ρ ∈(0, ∞), θ ∈Sn−1 so that
R0(λ)(ϕ) =
1
(2π)n
Z
Sn
Z ∞
0
bϕ(ρθ)
ρ2 −λ2 ρn−1dρdθ,
Im λ > 0,
where dθ is the element of integration on Sn−1.
We can rewrite the integral in ρ as a contour integral over the following
contours:
γn =
 R,
oriented from −∞to +∞,
for n odd
R−+ R+,
R± oriented from 0 to ±∞,
for n even,
(3.1.25)
R0(λ)(ϕ) = 1
2
1
(2π)n
Z
Sn
Z
γn
bϕ(ρθ)
ρ2 −λ2 ρn−1dρdθ,
Im λ > 0.
We can now deform the contours in a λ-dependent way, as shown in
Fig. 3.1 for λ ∈R \ {0}. For Im λ < 0 the further deformation leads to
3.1. FREE RESOLVENT IN ODD DIMENSIONS
115
0
λ
−λ
n odd
Figure 3.2.
Contour deformations used to deﬁne R0(λ) for λ > 0 for
n odd. Because of the orientation R0(e−πiλ) = R0(λ) for λ > 0 and the
operator is deﬁned in C.
contours shown in Fig. 3.2 (n odd) and Fig. 3.3 (n even):
γn(λ) = γn + δn(λ) + δn(−λ),
where, for some r < | Im ζ|,
δn(ζ) =

∂D(ζ, r)
for Im ζ < 0 and n odd, or for n even,
−∂D(ζ, r)
Im ζ > 0 and n odd,
where the boundary of a disc is positively oriented.
For n odd the contour integrals over δn(±λ) can be absorbed into γn as
λ crosses the real axis again and this shows that we can continue R0(λ)ϕ,
ϕ ∈C∞
c
to a holomorphic function in C \ {0}. This gives the holomorphic
continuation of the distributional kernel, R0(λ, x, y).
For n even the contour integrals over δn(±λ) cannot be absorbed into
γn as λ crosses the real axis again due to the wrong orientation: that means
that R0(λ, x, y) continues to the logarithmic cover of C\{0} when n is even.
The integrals over δn(±λ) can be evaluated by the residue theorem and that
shows that for n even
R0(λeiℓπ)(x) = R0(λ)(x) + ℓ
2i(−1)
n−2
2 (ℓ+1)
λn−2
(2π)n−1
Z
Sn−1 eiλ⟨x,ω⟩dω.
3.1.5. Additional estimates. We conclude this section with two low en-
ergy estimates which will be useful in §3.9. In particular, they can be omitted
till that section is reached.
116
3. FREE RESOLVENT IN ODD DIMENSIONS
0
λ
−λ
n even
Figure 3.3.
Contour deformations used to deﬁne R0(λ) for λ > 0 for
n even. Now R0(e−πiλ) = R0(λ) can be expressed using an integral ove-
gral over the circular contour which doubles rather than gets absorbed.
The resolvent is deﬁned on the logarithmic plane.
LEMMA 3.6. Suppose that ρ ∈C∞
c (Rn), n ≥3, odd. Then for any C0 > 0
and k ∈N there exist C1 such that
(3.1.26)
∥λρR0(λ)R0(λ0)kR0(λ)ρ∥L2→H2k ≤C1,
for 0 ≤|λ| ≤C0 ≤1
2 Im λ0 ≤2C0, Im λ ≥0.
Proof. 1. It is convenient to prove a stronger estimate for the same range of
λ and λ0:
(3.1.27)
∥e−⟨x⟩λR0(λ)R0(λ0)kR0(λ)e−⟨x⟩∥L2→H2k ≤C.
2. We ﬁrst prove
(3.1.28)
∥e−⟨x⟩λR0(λ)R0(λ0)kR0(λ)e−⟨x⟩∥L2→L2 ≤C,
for any k ≥0. In fact, using R0(λ0)R0(λ) = (λ2 −λ2
0)−1(R0(λ) −R0(λ0))
R0(λ)R0(λ0)kR0(λ) = ak(λ2 −λ2
0)−kR0(λ)2 + bk(λ2 −λ2
0)−k−1R0(λ)
+
k−1
X
ℓ=0
ckℓ(λ2 −λ2
0)−2−ℓR0(λ0)k−ℓ.
Since |λ2 −λ0|2 > (Im λ0)2 −|λ|2 > 3C2
0 > 0 and since ∥R0(λ0)∥L2→L2 ≤
C|λ0|−1(Im λ0)−1 ≤C′C−2
0
(see (3.1.24)) we only need to show that
∥e−⟨x⟩R0(λ)e−⟨x⟩∥L2→L2 ≤C and ∥e−⟨x⟩λR0(λ)2e−⟨x⟩∥L2→L2 ≤C.
The ﬁrst estimate follows the representation of the Schwartz kernel of R0(λ)
given in Theorem 3.3 and the Schur criterion (A.5.3). For the second esti-
mate we note that
λR0(λ)2 = 1
2∂λR0(λ)
3.1. FREE RESOLVENT IN ODD DIMENSIONS
117
which gives an expression for the Schwartz kernel of λR0(λ)2. Then the
Schur criterion gives the second estimate.
This gives (3.1.26) for k = 0.
3. To move to k ∈N, we start with the following observation: suppose that
e−⟨x⟩u ∈H2(Rn). Then with ∥• ∥:= ∥• ∥L2
(3.1.29)
∥∆(e−⟨x⟩u)∥≤C∥e−⟨x⟩∆u∥+ C∥e−⟨x⟩u∥.
In fact,
∆(e−⟨x⟩u) = e−⟨x⟩ ∆u −2⟨x⟩−1x · ∇u + (n + (n −1)|x|2)⟨x⟩−3u

= e−⟨x⟩∆u −2⟨x⟩−1x · ∇(e−⟨x⟩u) + O(1)e−⟨x⟩u.
Thus,
∥∆(e−⟨x⟩)u∥2 ≤2∥e−⟨x⟩∆u∥2 + 8∥∇(e−⟨x⟩u)∥2 + C∥e−⟨x⟩u∥2
= 2∥e−⟨x⟩∆u∥2 −8⟨∆(e−⟨x⟩u), e−⟨x⟩u⟩+ C∥e−⟨x⟩u∥2
≤2∥e−⟨x⟩∆u∥2 + 1
2∥∆(e−⟨x⟩u)∥2 + (C + 32)∥e−⟨x⟩u∥2.
Since we assumed e−⟨x⟩u ∈H2, the integration by parts was justiﬁed. Hence,
we can move the ∆(e−⟨x⟩u) term to the left hand side, proving (3.1.29).
4. The estimate (3.1.29) shows that
∥e−⟨x⟩λR0(λ)R0(λ)kR0(λ)e−⟨x⟩∥L2→H2k ≤
C∥e−⟨x⟩λR0(λ)∆k R0(λ0)kR0(λ)e−⟨x⟩∥L2→L2
+ C∥e−⟨x⟩λR0(λ)R0(λ)kR0(λ)e−⟨x⟩∥L2→L2.
But then (3.1.26) follows from (3.1.28) by iterating the identity −∆R0(λ0) =
I + λ2
0R0(λ0) k times.
□
The second lemma provides a basic weighted estimate on the resolvent
up to the real axis near 0 energy. It can be reﬁned in many ways – see
[JK79],[Je80a],[Mu82] for classical estimates and [Va18] for recent devel-
opments.
LEMMA 3.7. Suppose that n ≥3 is odd and s ≥0, s /∈N. Then, for
C0, C1 > 0 there exists C3 such that for
|λ| ≤C0 Im λ ≤C1,
(3.1.30)
∥⟨x⟩−sR0(λ)⟨x⟩−s∥L2→L2 ≤C2 + C2|λ|s−2.
Proof. From Theorem 3.3 we know that for Im λ ≥0,
|R0(λ, x, y)| ≤
n−3
2
X
k=0
ck|λ|k|x −y|2+k−ne−Im λ |x−y|.
