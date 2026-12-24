---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-016-38-generalized-euler-constants-and-the-riemann-h
section_title: "Generalized Euler constants and the Riemann hypothesis"
section_number: 3.8
pages: 46-48
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
Briggs [47] introduced the notion of an Euler constant associated to an arithmetic pro-
gression of integers. This notion was studied in detail by D. H. Lehmer [201] in 1975.
For the arithmetic progression h (mod k) with 0 ≤h<k we set
γ(h,k ) := lim
x→∞
( ∑
0<n≤x
n≡h ( mod k)
1
n − logx
k
)
.
These constants were later termed Euler-Lehmer constants by Murty and Saradha [228].
Here one has γ(0, 1) = γ, γ(1, 2) = 1
2 (γ + log 2) and γ(2, 4) = 1
4γ, where γ is Euler’s
constant. It suﬃces to study the constants where gcd( h,k ) = 1, other cases reduce to
these by dividing out the greatest common factor.
We next deﬁne generalized Euler constants γ(Ω) associated to a ﬁnite set of primes
Ω = {pi1,....,p ik }, possibly empty. These constants were introduced by Diamon d and
Ford [71] in 2008. To specify them, we ﬁrst deﬁne a zeta function ZΩ (s) by
ZΩ (s) :=

∏
p∈Ω
(1 − 1
ps )

ζ(s) =
∞∑
n=1
1Ω (n)n−s =
∑
gcd(n,PΩ )=1
n−s
where we set
1Ω (j) =
{
1 if ( n,P Ω ) = 1,
0 otherwise,
in which
PΩ :=
∏
p∈Ω
p.
The function ZΩ (s) deﬁnes a meromorphic function on the entire plane which has a
simple pole at s = 1 with residue
D(Ω) :=
∏
p∈Ω
(
1 − 1
p
)
.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 47
The generalized Euler constant γ(Ω) associated to Ω is the constant term in the Laurent
expansion of ZΩ (s) around s = 1, namely
ZΩ (s) = D(Ω)
s − 1 +γ(Ω) +
∞∑
j=1
γk(Ω)(s − 1)k.
In the case that Ω = ∅ is the empty set, this function ZΩ (s) is exactly the Riemann
zeta function, and γ(∅) = γ by Theorem 3.2.1. These numbers γ(Ω) generalize the
characterization of Euler’s constant in (3.2.2) in the sens e that
γ(Ω) = lim
n→∞
( n∑
j=1
1Ω (j)
j −D(Ω) log n
)
.
The constants γ(Ω) are easily shown to be ﬁnite sums of Euler-Lehmer constan ts
γ(Ω) =
∑
1≤h<PP
gcd(h,PΩ )=1
γ(h,P Ω ). (3.8.1)
Diamond and Ford [71, Theorem 1] show that these generalized Euler constants are
related to Euler’s constant in a second way which involves th e constant e−γ rather than
γ. Let Ω r denote the set of the ﬁrst r primes and set γr :=γ(Ωr).
Theorem 3.8.1. (Diamond and Ford 2008) Let Γ = inf {γ(P) : all ﬁnite P}. Then:
(1) The values of γ(P) are dense in [Γ, ∞).
(2) The constant Γ satisﬁes
0.56 ≤ Γ ≤e−γ. (3.8.2)
If Γ <e −γ then the value Γ is attained at some γr.
Proof. (1) This is shown as [71, Prop. 2].
(2) Diamond and Ford show that each γ(P) ≥γr for some 1 ≤r< |P|. This implies
Γ = inf {γr :r ≥ 1}. (3.8.3)
Merten’s formulas for sums and products yield the asymptoti c formula
γr ∼e−γ as r → ∞. (3.8.4)
which by (3.8.3) implies that Γ ≤e−γ. If Γ <e −γ then it must be attained by one of the
γr, For there must be at least one γr1 <e −γ, and by (3.8.4) there are only ﬁnitely many
γr ≤γr1. and one of these must attain the inﬁmum by the bound above. Di amond and
Ford established the lower bound γr ≥ 0.56 for all r ≥ 1. □
Diamond and Ford [71, Theorem 2] also show that the behavior o f the quantities γ(Ω)
is complicated as the set Ω increases, in the sense that γr is not a monotone function of
r, with γr+1 > γr and γr+1 < γr each occurring inﬁnitely often. Nevertheless Diamond
and Ford [71, Theorems 3, 4] obtain the following elegant ref ormulation of the Riemann
hypothesis.
Theorem 3.8.2. (Diamond and Ford 2008) The Riemann hypothesis is equivalent to
either one of the following assertions.
(1) The inﬁmum Γ of γ(P) satisﬁes
Γ = e−γ.
(2) For every ﬁnite set Ω of primes
γ(Ω) >e −γ. (3.8.5)
48 JEFFREY C. LAGARIAS
Here (2) implies (1), and (2) says that if the Riemann hypothe sis is true, then (3.8.5)
holds for all Ω and the inﬁmum Γ = e−γ is not attained, while if it does not hold, then
by Theorem 3.8.1 (1) the reverse inequality holds for inﬁnit ely many Ω, and the inﬁmum
is attained. Theorem 3.8.2 seems remarkable: on taking P = ∅ to be the empty set, it
already requires, for the truth of the Riemann hypothesis, t hat
γ = 0.57721... >e−γ = 0.56145...
In consequence the unique real root x0 ≈ 0.56714 of the equation x0 =e−x0 necessarily
satisﬁes γ >x0 >e −γ.
Results on the transcendence of Euler-Lehmer constants γ(h,k ) and generalized Euler
constantsγ(Ω) have recently been established, see Section 3.16.
Finally we note that one may deﬁne more generally higher order Euler-Lehmer con-
stants. For j ≥ 1 Dilcher [74] deﬁnes for h ≥ 1, and 0 <k ≤h, the constants
γj(h,k ) := lim
x→∞
( ∑
0<n≤x
n≡h( mod k)
(logn)j
n − (logx)j+1
k(j + 1)
)
.
Here j is the order, with γ1(h,k ) = γ(h,k ) being the Euler-Lehmer constants, and
γj(1, 1) = γj is the j-th Stieltjes constant (see Theorem 3.2.1), Dilcher relate s these
constants to values of derivatives of the digamma function a t rational points, and also
to derivatives of Dirichlet L-functions evaluated at s = 1.
