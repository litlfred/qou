---
doc_id: arxiv-cond-mat-9802013v1
doc_title: "arXiv:cond-mat/9802013v1 2 Feb 1998"
section_id: sec-002-3-forcing-via-feynman-kac-semigroups
section_title: "Forcing via Feynman-Kac semigroups"
section_number: 3
pages: 13-18
source_pdf: arxiv-cond-mat-9802013v1.pdf
source_sha256: cbb27d7fcb803604
toc_source: inferred
---
The conditional Wiener measure dµ(⃗ y,s)
(⃗ x,t)(⃗ ω), appearing in the Feynman-Kac kernel
deﬁnition (17), if unweighted (set c(⃗ ω(τ),τ ) = 0) gives rise to the familiar heat
kernel. This, in turn, induces the Wiener measure PW of the set of all sample
paths,which originate from ⃗ yat time s and terminate (can be located) in the Borel
setA ∈R3 after timet−s: PW[A] =
∫
Ad3x
∫
dµ(⃗ y,s)
(⃗ x,t)(⃗ ω) =
∫
Adµ where, for simplicity
of notation, the (⃗ y,t−s) labels are omitted and µ(⃗ y,s)
(⃗ x,t) stands for the heat kernel.
Having deﬁned an Itˆ o diﬀusion⃗X(t) =
∫ t
0⃗b(⃗ x,u)du +
√
2ν⃗W(t) we are interested
in the analogous path measure: P ⃗X[A] =
∫
Adx
∫
dµ(⃗ y,s)
(⃗ x,t)(⃗ ω⃗X) =
∫
Adµ(⃗X).
Under suitable (stochastic, [32]) integrability conditions imposed on t he forward
drift, we have granted the absolute continuityPX ≪PW of measures, which implies
the existence of a strictly positive Radon-Nikodym density. Its can onical Cameron-
Martin-Girsanov form, [48, 32], reads:
dµ(⃗X)
dµ (⃗ y,s,⃗ x,t) =exp 1
2ν [
∫ t
s
⃗b(⃗X(u),u )d⃗X(u) − 1
2
∫ t
s
[⃗b(⃗X(u),u )]2du] . (30)
If we assume that drifts are gradient ﬁelds, curl⃗b = 0, then the Itˆ o formula
allows to reduce, otherwise troublesome, stochastic integration in the exponent of
13
(30), [48, 59], to ordinary Lebesgue integrals:
1
2ν
∫ t
s
⃗b(⃗X(u),u )d⃗X(u) = Φ(⃗X(t),t ) − Φ(⃗X(s),s ) −
∫ t
s
du [∂tΦ + 1
2 ∇ ·⃗b](⃗X(u),u ) .
(31)
After inserting (31) to (30) and next integrating with respect to t he conditional
Wiener measure, on account of (9) we arrive at the standard form of the Feynman-
Kac kernel (17). Notice that (31) establishes a probabilistic basis f or logarithmic
transformations (19) of forward and backward drifts: b = 2 ν∇logv = 2 ν∇Φ,
b∗ = −2ν∇logu = −2ν∇Φ∗. The forward version is commonly used in connec-
tion with the transformation of the Fokker-Planck equation into th e generalised
heat equation, [46, 32]. The backward version is the Hopf-Cole tran sformation,
mentioned in Section 1, used to map the Burgers equation into the ve ry same gen-
eralised heat equation as in the previous case, [2, 47].
However, presently we are interested in non-conservative drift ﬁ elds, curl⃗b ⁄= 0,
and in that case the stochastic integral in (30) is the major source of computational
diﬃculties, [48, 59, 35], for nontrivial vector potential ﬁeld conﬁgurations. It explains
the virtual absence of magnetically forced diﬀusion problems in the n onequilibrium
statistical physics literature.
At this point, some steps of the analysis performed in Ref. [65] in the context
of the ”Euclidean quantum mechanics”, cf. also [37], are extremely u seful. Let us
emphasize that electromagnetic ﬁelds we utilize, are always meant to be ordinary
Maxwell ﬁelds with no Euclidean connotations (see e.g. Chap.9 of Ref. [59] for the
Euclidean version of Maxwell theory).
Let us consider a gradient drift-ﬁeld diﬀusion problem according to S ection 1,
with (17), (31) involved and thus an adjoint pair (18) of parabolic eq uations com-
pletely deﬁning the Markovian diﬀusion process. Furthermore, let ⃗A(⃗ x) be the
time-independent vector potential for the Maxwellian magnetic ﬁeld ⃗B = curl ⃗A.
We pass from the gradient realisation of drifts to the new one, gene ralizing (19),
for which the following decomposition into the gradient and nonconse rvative part is
valid:
⃗b(⃗ x,t) = 2ν ∇log Φ(⃗ x,t) − ⃗A(⃗ x) , (32)
We denote θ(⃗ x,t) ˙ =exp [Φ(⃗ x,t)] and admit that (32) is a forward drift of an Itˆ o
diﬀusion process with a stochastic diﬀerential d⃗X(t) = [2ν ∇θ
θ − ⃗A]dt +
√
2νd⃗W(t).
On purely formal grounds, we deal here with an example of the Came ron-Martin-
Girsanov transformation of the forward drift of a given Markovian diﬀusion process
and we are entitled to ask for a corresponding measure transform ation, (30).
To this end, let us furthermoreassume thatθ(⃗ x,t) =θ solves a partial diﬀerential
14
equation
∂tθ = −ν[∇ − 1
2ν
⃗A(⃗ x)]2θ +c(⃗ x,t)θ (33)
with the notation c(⃗ x,t) = 1
2ν Ω(⃗ x,t) patterned after (9). Then, by using the Itˆ o
calculus and (32), (33) on the way, see e.g. Ref. [65], we can rewrite (30) as follows:
dµ(⃗X)
dµ (⃗ y,s,⃗ x,t) = (34)
=exp 1
2ν [
∫ t
s
(2ν ∇θ
θ − ⃗A)(⃗X(u),u )d⃗X(u) − 1
2
∫ t
s
(2ν ∇θ
θ − ⃗A)2(⃗X(u),u )du]
= θ(⃗X(t),t )
θ(⃗X(s),s )
exp[− 1
2ν
∫ t
s
[⃗A(u)d⃗X(u) + ν(∇ · ⃗A)(⃗X(u))du + Ω( ⃗X(u),u )du]] ,
where ⃗X(s) =⃗ y,⃗X(t) =⃗ x.
More signiﬁcant observation is that the Radon-Nikodym density (34 ), if inte-
grated with respect to the conditional Wiener measure, gives rise t o the Feynman-
Kac kernel (23) of the non-selfadjoint semigroup (suitable integrability conditions
need to be respected here as well, [65]), with the generator H ⃗A = −ν[∇ − 1
2ν
⃗A(⃗ x)]2 +
c(⃗ x,t) deﬁned by the right-hand-side of (33):
∂tθ(⃗ x,t) =H ⃗Aθ(⃗ x,t) =
= [−ν△ + ⃗A(⃗ x) · ∇ + 1
2(∇ · ⃗A(⃗ x)) − 1
4ν [⃗A(⃗ x)]2 +c(⃗ x,t)]θ(⃗ x,t) (35)
= −ν△θ(⃗ x,t) + ⃗A(⃗ x) · ∇θ(⃗ x,t) +c ⃗A(⃗ x,t)θ(⃗ x,t) .
Here:
cA(⃗ x,t) =c(⃗ x,t) + 1
2(∇⃗A)(⃗ x) − 1
4ν [⃗A(⃗ x)]2 . (36)
An adjoint parabolic partner of (35) reads:
∂tθ∗ = −H ∗
⃗Aθ∗ =ν△θ∗ + ∇[⃗A(⃗ x)θ∗] −cA(⃗ x,t)θ∗ = (37)
=ν[∇ + 1
2ν
⃗A(⃗ x)]2θ∗ −c(⃗ x,t)θ∗ .
Consequently, our assumptions (32), (33) involve a generalization of the adjoint
parabolic system (18) to a new adjoint one comprising (33), (37). O bviously, the
original form of (18) is immediately restored by setting⃗A =⃗0, and executing obvious
replacementsθ∗ →u, θ →v.
15
Let us emphasize again, that in contrast to Ref. [65], where the non -Hermitean
generator 2νH ⃗A, (33), has been introduced as ”the Euclidean version of the Hamil-
tonian” H = −2ν2(∇ − i
2ν
⃗A)2 + Ω, our electromagnetic ﬁelds stand for solutions of
the usual Maxwell equations and are not Euclidean at all.
As long as the coeﬃcient functions (both additive and multiplicative) o f the
adjoint parabolic system (35), (37) are not speciﬁed, we remain wit hin a general
theory of positive solutions for parabolic equations with unbounded coeﬃcients (of
particular importance, if we do not impose any asymptotic fall oﬀ res trictions),
[30, 62, 63, 64]. The fundamental solutions, if their existence can be granted, usually
live on space-time strips, and generally do not admit unbounded time in tervals. We
shall disregard these issues at the moment, and assume the existence of fundamental
solutions without any reservations.
By exploiting the rules of functional (Malliavin, variational) calculus, u nder an
assumption that we deal with a diﬀusion (in fact, Bernstein) proces s associated
with an adjoint pair (35), (36), it has been shown in Ref. [65] that if the forward
conditonal derivatives of the process exist, then ( D+⃗X)(t) = 2ν ∇θ
θ − ⃗A =⃗b(⃗ x,t),
(32) and:
(D2
+⃗X)(t) = (D+⃗X)(t) ×curl ⃗A(⃗ x) + ∇Ω(⃗ x,t) +νcurl (curl ⃗A(⃗ x)) (38)
where ⃗X(0) = 0, ⃗X(t) =⃗ x, × denotes the vector product in R3 and 2νc = Ω.
Since ⃗B =curl ⃗A =µ0⃗H, we identify in the above the standard Maxwell equation
for curl ⃗H comprising magnetic eﬀects of electric currents in the system: curl ⃗B =
µ0[ ˙⃗D+σ0⃗E +⃗Jext] where ⃗D =ǫ0⃗E while ⃗Jext represents external electric currents. In
case of ⃗E =⃗0, the external currents only would be relevant. A demandcurlcurl ⃗A =
∇(∇⃗A) − △⃗A = 0 corresponds to a total absence of such currents, and the Coulomb
gauge choice ∇⃗A = 0 would leave us with harmonic functions ⃗A(⃗ x).
Consequently, a correct expression for the magnetically implement ed Lorentz
force has appeared on the right-hand-side of the forward accele ration formula (38),
with the forward drift (32) replacing the classical particle velocity ˙⃗ qof the classical
formula (25).
The above discussion implicitly involves quite sophisticated mathematic s, hence
it is instructive to see that we can bypass the apparent complication s by directly
invoking the universal deﬁnitions (7) and (11) of conditional expec tation values,
that are based on exploitation of the Itˆ o formula only. Obviously, under an assump-
tion that the Markovian diﬀusion process with well deﬁned transition probability
densities p(⃗ y,s,⃗ x,t) and p∗(⃗ y,s,⃗ x,t), does exist.
We shall utilize an obvious generalization of canonical deﬁnitions (19) of both
forward and backward drifts of the diﬀusion process deﬁned by the adjoint parabolic
16
pair (18), as suggested by (32) with ⃗A = ⃗A(⃗ x):
⃗b = 2ν ∇θ
θ − ⃗A , ⃗b∗ = −2ν ∇θ∗
θ∗
− ⃗A . (39)
We also demand that the corresponding adjoint equations (35), (3 7) are solved by
θ and θ∗ respectively.
Taking for granted that identities (D+⃗X)(t) =⃗b(⃗ x,t), ⃗X(t) =⃗ xand (D−⃗X)(t) =
⃗b∗(⃗ x,t) hold true, we can easily evaluate the forward and backward accele rations
(substitute (39), and exploit the equations (35), (37)):
(D+⃗b)(⃗X(t),t ) =∂t⃗b + (⃗b · ∇)⃗b +ν△⃗b = (40)
=⃗b × ⃗B +νcurl ⃗B + ∇ Ω
and
(D−⃗b∗)(⃗X(t),t ) =∂t⃗b∗ + (⃗b∗ · ∇)⃗b∗ −ν△⃗b∗ = (41)
=⃗b∗ × ⃗B −νcurl ⃗B + ∇ Ω .
Let us notice that the forward and backward acceleration formula s do not coin-
cide as was the case before ( cf. Eq. (8), (12)). There is a deﬁnite time-asymmetry
in the local description of the diﬀusion process in the presence of ge neral magnetic
ﬁelds, unless curl ⃗B = 0. The quantity which is explicitly time-reversal invariant
can be easily introduced:
⃗ v(⃗ x,t) = 1
2(⃗b +⃗b∗)(⃗ x,t) ⇒ (42)
1
2(D2
+ +D2
−)(⃗X(t)) =⃗ v× ⃗B + ∇ Ω .
As yet there is no trace of Lorentzian electric forces, unless extr acted from the term
∇ Ω(⃗ x,t). This step we shall accomplish in Section 4.
For a probability density θ∗θ = ρ of the related Markovian diﬀusion process,
[36, 31], we would have fulﬁlled both the Fokker-Planck and the continuity equations:
∂tρ =ν△ρ − ∇(⃗bρ) = −∇(⃗ vρ) = −ν△ρ − ∇(⃗b∗ρ), as before (cf. Section 1).
In the above, the equation (41) can be regarded as the Burgers e quation with
a general external magnetic (plus other external force contrib utions if necessary)
forcing, and its deﬁnition is an outcome of the underlying mathematic al structure
related to the adjoint pair (33), (37) of parabolic equations.
Our construction shows that solutions of the magnetically forced ( hence nongra-
dient) solution of the Burgers equation (41) are given in the form (3 9). In reverse,
17
the mere assumption about the decomposition of drifts, (39), into the gradient
and nongradient part, implies that the corresponding evolution equ ation (41) is the
Burgers equation with the nonconservative forcing. The force te rm has a speciﬁc
Lorentz form. Although we invoke electromagnetism, the decomposition (39) can be
regarded to refer to an abstract nongradient component. In an alogy to the previous
Onsager-Machlup example, (24)-(28), the ﬁctituous Lorentz fo rce term would arise
anyway.
