---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-003-chunks-16-20
section_title: "chunk of 120 liness 16-20"
pages: 16-20
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
), this yields
dω˜
p = 0 ⇒ (α + m)Pmω˜p = dρPmω˜p − Pm+1ω˜p
. (4.16)
Injecting this relation for m = 1 into (4.15), we find
ω˜
p = d[
ρ
α
−
ρ
α(α + 1)P1]˜ω
p +
1
α(α + 1)P2ω˜
p
.
Going on recursively, the procedure will stop because ˜ω
p
is polynomial in derivatives:
the total number of derivatives contained ˜ω
p
is bounded by some ¯m, so that Pm¯ +1ω˜
p =
0. Hence, the final result is dω˜
p = 0 ⇒ ω˜p = dηp−1
, with
η
p−1 =
Xm¯
m=0
(−)
mρ Pm ω˜p
α(α + 1)· · ·(α + m)
, α = n − p.
This proves the theorem, by noting that ω(0, 0, 0) can never be d exact.
Note that the above construction preserves polynomiality: η
p−1
is polynomial in
the fields and their derivatives if ω
p
is.
4.6 Cohomology of d in the complex of x-independent local
forms
The previous theorem holds in the space of forms that are allowed to have an explicit x-dependence. It is sometimes necessary to restrict the analysis to translationinvariant local forms, which have no explicit x-dependence. In that case, the cohomology is bigger, because the constant forms (polynomials in the dxµ
’s with constant
coefficients) are closed but not exact in the algebra of forms without explicit xdependence (dxµ = d(x
µ
), but x
µ
is not in the algebra). In fact, as an adaptation of
the proof of the previous theorem easily shows, this is the only additional cohomology.
Theorem 4.3 (algebraic Poincar´e lemma in the x-independent case): In the algebra of local forms without explicit x-dependence, the cohomology of d in form degree
strictly less than n is exhausted by the constant forms:
p < n : dωp = 0 ⇔ ω
p = dωp−1 + cµ1...µp dxµ1
. . .dxµp
(4.17)
where the cµ1...µp are constants.
If one imposes Lorentz invariance, the cohomology in form-degree 0 < p < n
disappears since there is no Lorentz-invariant constant form except for p = 0 or
p = n (see Sections 11.1 and 11.2 for a discussion of Lorentz invariance).
27

4.7 Effective field theories
The Lagrangian of effective Yang-Mills theory contains all terms compatible with
gauge invariance [119, 224]. Consequently, it is not a local function since it contains
an infinite number of derivatives.
However, the above considerations are relevant to the study of effective theories.
Indeed, in that case the Lagrangian L is in fact a formal power series in some free
parameters (including the gauge coupling constants). The coefficients of the independent powers of the parameters in this expansion are local functions in the above
sense and are thus defined in a jet-space of finite order. Equality of two formal power
series in the parameters always means equality of all the coefficients. For this reason, formal power series in parameters with coefficients that are local function(al)s –
in fact polynomials in derivatives by dimensional analysis – can be investigated by
means of the tools introduced for local function(al)s. These are the objects that we
shall manipulate in the context of effective field theories.
4.8 A guide to the literature
Useful references on jet-spaces are [178, 186, 6]. The algebraic Poincar´e lemma has
been proved by many authors and repeatedly rediscovered. Besides the references
just quoted, one can list (without pretendence of being exhaustive!) [214, 195, 208,
5, 82, 207, 62, 100, 85, 221]. We have followed the proof given in [94].
The very suggestive terminology “algebraic Poincar´e lemma” appears to be due
to Stora [192].
28

5 Equations of motion and Koszul-Tate differential: H(δ)
The purpose of this section is to compute the homology3 of the Koszul-Tate differential δ in the algebra of local forms ΩF on the jet-space J
∞(F) of the original fields AI
µ
and ψ, the ghosts C
I
, the antifields, and their derivatives. To that end, it is necessary
to make precise a few properties of the equations of motion.
The action of the Koszul-Tate differential δ for gauge theories of the Yang-Mills
type has been defined in the introduction on the basic variables AI
µ
, ψ, C
I
, A∗I
µ
, ψ
∗
i
and C
∗
I
, through formula (2.8). The differential δ is then extended to the jet space
J
∞(F) by requiring that δ be a derivation (of odd degree) that commutes with ∂µ.
This yields explicitly
δ =
X
l≥0
∂(µ1...µl)L
µ
I
∂
∂A∗µ
I|(µ1...µl)
+
X
l≥0
∂(µ1...µl)Li
∂
∂ψ∗
i|(µ1...µl)
+
X
m≥0
∂(ν1...νm)[ − DµA
∗µ
I − eψ∗
i T
i
Ijψ
j
]
∂
∂C∗
I|(ν1...νm)
,
an expression that makes it obvious that δ is a derivation. By setting δ(dxµ) = 0,
one extends δ trivially to the algebra ΩF of local forms.
5.1 Regularity conditions
5.1.1 Stationary surface
The Euler-Lagrange equations of motion and their derivatives define surfaces in the
jet-spaces J
r
(E), J
∞(E) of the original fields AI
µ
, ψ
i
, the ghosts C
I and their derivatives.
Consider the collection R∞ of equations L
µ
I = 0, Li = 0, ∂νL
µ
I = 0 ∂νLi = 0,
∂(ν1ν2)L
µ
I = 0, ∂(ν1ν2)Li = 0, . . . defined on J
∞(E). They define the so-called stationary
surface Σ∞ on J
∞(E). In a given jet-space Jr
(E) of finite order r, the stationary
surface Σris the surface defined by the subset Rr ⊂ R∞ of the above collection of
equations which is relevant in J
r
(E).
Note that the equations of motion involve only the original classical fields AI
µ
and
ψ
i and their derivatives. They do not constrain the ghosts because one is dealing
with the original gauge-covariant equations and not those of the gauge-fixed theory.
This fact will turn out to be quite important later on.
5.1.2 Noether identities
Because of gauge invariance, the left hand sides of the equations of motion are not
all independent functions on J
∞(E), but they satisfy some relations, called Noether
3One speaks of “homology”, rather than cohomology, because δ acts like a boundary (rather than
coboundary) operator: it decreases the degree (antifield number) of the objects on which it acts.
29

identities. These read
∂(ν1...νk)[DµL
µ
I + eLiT
i
Ijψ
j
] = 0, (5.1)
for all k = 0, 1, . . . and I = 1, . . ., dim(G).
5.1.3 Statement of regularity conditions
The Yang-Mills Lagrangian L = (−1/4)δIJF
I
µνF
Jµν fulfills important regularity conditions which we now spell out in detail. For all r, the collection Rr of equations of
motion can be split into two groups, the “independent equations” La and the “dependent equations” L∆.
4 The independent equations are by definition such that they can
be taken to be some of the coordinates of a new coordinate system on V
r
, while the
dependent equations hold as consequences of the independent ones: La = 0 implies
L∆ = 0. Furthermore, there is one and only one dependent equation for each Noether
identity: these identities are the only relations among the equations and they are not
redundant. To be precise, when viewed as equations for the La and L∆, the Noether
identities ∂(ν1...νk)DµL
µ
I = 0 are strictly equivalent to
L∆ − La k
a
∆ = 0, (5.2)
for some local functions k
a
∆ of the fields and their derivatives (a complete set {L∆, La}
is given explicitly below). Thus, the left hand sides of the Noether identities
∂(ν1...νk)DµL
µ
I = 0, viewed as equations for the La and L∆, are of the form
∂(ν1...νk)DµL
µ
I = (L∆ − La k
a
∆)M∆(ν1...νk)I
, (5.3)
for some invertible matrix M∆
(ν1...νk)I
that may depend on the dynamical variables
(the range of (ν1 . . .νk)I is equal to the range of ∆).
Similarly, one can split the gauge fields and their derivatives into “independent
coordinates” yA, which are not constrained by the equations of motion in the jetspaces, and “dependent coordinates” za, which can be expressed in terms of the yA
on the stationary surface(s). For fixed yA, the change of variables from La to za is
smooth and invertible (a complete set {yA, za} is given explicitly below).
The same regularity properties hold for the Chern-Simons action, or if one minimally couples scalar or spinor fields to the Yang-Mills potential as in the standard
model.
The importance of the regularity conditions is that they will enable us to compute
completely the homology of δ by identifying appropriate contractible pairs. We shall
thus verify them explicitly.
We successively list the La, L∆, yA and za for the massless free Dirac field, for the
massless free Klein-Gordon field, for pure Yang-Mills theory and for the Chern-Simons
theory in three dimensions.
4By an abuse of terminology, we use “equations of motions” both for the actual equations and
for their left hand sides.
30

Dirac field: We start with the simplest case, that of the free (real) Dirac field,
with equations of motion L ≡ γ
µ∂µΨ = 0. These equations are clearly independent
(no Noether identity) and imply no restriction on the undifferentiated field components. So, the stationary surface in J
0
(E) is empty. The equations of motion start
“being felt” in J
1
(E) since they are of the first order. One may rewrite them as
∂0Ψ = γ
0γk∂kΨ, so the derivatives ∂kΨ may be regarded as independent, while ∂0Ψ
is dependent. Similarly, the successive derivatives of ∂0Ψ may be expressed in terms
of the spatial derivatives of Ψ by differentiating the equations of motion, so one gets
the following decompositions:
{La} ≡ {L, ∂µL, ∂(µ1µ2)L, . . .}, {L∆} is empty, (5.4)
{yA} ≡ {Ψ, Ψs, Ψ(s1s2), . . ., Ψ(s1...sm), . . .}, (5.5)
{za} ≡ {Ψ0, Ψ(ρ10), . . ., Ψ(ρ1...ρm0), . . .}. (5.6)
The subset of equations Rrrelevant in J
r
(E) is given by the Dirac equations and
their derivatives up to order r − 1.
Klein-Gordon field: Again, the equation of motion L ≡ ∂µ∂
µφ = 0 and all its
differential consequences are independent. Furthermore, they can clearly be used to
express any derivative of φ involving at least two temporal derivatives in terms of the
other derivatives.
{La} ≡ {L, ∂µL, ∂(µ1µ2)L, . . .}, {L∆} is empty, (5.7)
{yA} ≡ {φ, φρ, φ(s1ρ), . . ., φ(s1...smρ), . . .}, (5.8)
{za} ≡ {φ(00), φ(ρ100), . . ., φ(ρ1...ρm00), . . .}. (5.9)
Pure Yang-Mills field: The equations of motion L
µ
I ≡ DνF
νµ
I = 0 are defined
in J
2
(E), where they are independent. The Noether identities involve the spacetime
derivatives of the Euler-Lagrange derivatives of the pure Yang-Mills Lagrangian and
so start playing a rˆole in J
3
(E). They can be used to express ∂0 of the field equation
for AI
0
in terms of the other equations. Thus, in J
3
(E), L
µ
I = 0, ∂ρL
m
I = 0 and ∂kL
0
I =
0 are independent equations, while ∂0L
0
I = 0 are dependent equations following from
the others. One can solve the equations L
m
I = 0 and L
0
I = 0 for AI
m|(00) and AI0|(11) in
terms of the other second order derivatives of the fields. Similarly, the derivatives of
the equations L
m
I = 0 can be solved for AI
m|(ρ1...ρs00) while the independent derivatives
of L
0
I = 0 can be solved for AI
0|(s1...sn11). A possible split of the equations and the
variables fulfilling the above requirements is therefore given by
{La} ≡ {L
µ
I
, ∂ρL
m
I
, . . ., ∂(ρ1...ρs)L
m
I
, . . .,
∂kL
0
I
, . . ., ∂(k1...k2)L
0
I
, . . .}, (5.10)
{L∆} ≡ {∂0L
0
I
, ∂ρ∂0L
0
I
, . . ., ∂(ρ1...ρs)∂0L
0
I
, . . .}, (5.11)
{yA} ≡ {A
I
µ
, AI
µ|ρ
, AI
m|(s1ρ)
, . . ., AI
m|(s1...skρ)
, . . .,
A
I
0|(λ0), . . ., AI0|(λ1...λk0), . . .,
31

A
I
0|(
¯lm)
, . . ., AI
0|(
¯l1...¯lkm)
, . . .} (
¯l, ¯li > 1), (5.12)
{za} ≡ {A
I
m|(00), AIm|(ρ00), . . ., AIm|(ρ1...ρs00), . . .,
A
I
0|(11), . . ., AI
0|(s11), . . ., AI
0|(s1...sn11), . . .}. (5.13)
Finally, the matrix M∆
(ν1...νk)I
in Eq. (5.3) associated with this split of the equations
of motion is easily constructed: it is a triangular matrix with entries 1 on the diagonal and thus it is manifestly invertible. Indeed, one has, for the undifferentiated
Noether identities, DµL
µ
I = δ
J
I
∂0L
0
J + “more”, where “more” denotes terms involving only the independent equuations. By differentiating these relations, one gets
∂(ν1...νk)DµL
µ
I = δ
J
I ∂(ν1...νk)∂0L
0
J+ “lower” + “more”, where “lower” denotes terms
involving the previous dependent equations.
Chern-Simons theory in three dimensions: The equations are this time L
µ
I ≡
ε
µρσFIρσ = 0. They can be split as above since the Noether identities take the same
form. But there are less independent field components since the equations of motion
are of the first order and thus start being relevant already in J
1
. From the equations
L
i
I = 0 and their derivatives, one can express the derivatives of the spatial components
A
I
i of the vector potential with at least one ∂0 in terms of the derivatives of A
I
0
, which
are unconstrained. Similarly, from the equations L
0
I = 0 and their spatial derivatives,
which are independent, one can express all spatial derivatives of AI
2 with at least one
∂1 in terms of the spatial derivatives of AI
1
. Thus, we have La and L∆ as in (5.10)
and (5.11), but the yA and za are now given by
{yA} ≡ {A
I
µ
, AI
0|ρ
, . . ., AI
0|(ρ1...ρk)
, . . .,
A
I
1|s
, . . ., AI
1|(s1...sk)
, . . .,
A
I
2|2
, . . ., AI
2|2...2
, . . .}, (5.14)
{za} ≡ {A
I
m|0
, AI
m|(0ρ)
, . . ., AI
m|(0ρ1...ρk)
, . . .,
A
I
2|1
, AI
2|(1s)
, . . ., AI
2|(1s1...sk)
, . . .}. (5.15)
We have systematically used Ψ(sρ) = ∂(sρ)Ψ etc and A
I
0|(s11) = ∂(s11)A
I
0
etc (with
s = 1, . . ., n − 1 and ρ = 0, . . ., n − 1). Note that the above splits are not unique.
Furthermore, they are not covariant. We will in practice not use any of these splits.
The only thing that is needed is the fact that such splits exist.
It is clear that the regularity conditions continue to hold if one minimally couples
the Klein-Gordon or Dirac fields to the Yang-Mills potential since the coupling terms
involve terms with fewer derivatives. Therefore, the regularity conditions hold in
particular for the Lagrangian of the standard model.
For more general local Lagrangians of the Yang-Mills type, the regularity conditions are not automatic. For instance, they are not fulfilled in pure Chern-Simons
theory in five dimensions because the equations of motion of that theory have no part
linear in the fields and can therefore not be used as new admissible jet coordinates.
The results on H(δ) derived in this section are valid only for Lagrangians fulfilling
the regularity conditions.
32

For non-local Lagrangians of the type appearing in the discussion of effective field
theories, the question of whether the regularity conditions are fulfilled does not arise
since the equations of motion imply no restriction in the jet-spaces J
r
(E) of finite
order. In some definite sense to be made precise below, one can say, however, that
these theories also fulfill the regularity conditions.
5.1.4 Weakly vanishing forms
An antifield independent local form vanishing when the equations of motion hold is
said to be weakly vanishing. This is denoted by ω ≈ 0. An immediate consequence
of the regularity conditions is
Lemma 5.1 If an antifield independent local form ω ∈ ΩE is weakly vanishing, ω ≈
0, it can be written as a linear combination of equations of motion with coefficients
which are local forms, and is thus δ-exact in the space ΩF of local forms,
ω ≈ 0, antifd(ω) = 0 ⇔ ω = δη, antifd(η) = 1.
Proof In the coordinate system (x, dx, La, yA), ω satisfies ω(x, dx, 0, yA) = 0. Using
a homotopy formula like in (4.6), one gets ω = La
R 1
0
dλ[
∂
∂La
ω](x, dx, λLb, yA). Since
the La are equations of motion, there are antifield variables φ
∗
a
such that δφ∗
a = La.
This gives ω = δη where η = φ
∗
a
R 1
0
dλ[
∂
∂La
ω](x, dx, λLb, yA). Going back to the
original coordinate system proves the lemma.
If both the equations of motion and the form ω are polynomial, η is also polynomial.
5.2 Koszul-Tate resolution
Forms defined on the stationary surface can be viewed as equivalence classes of forms
defined on the whole of jet-space modulo forms that vanish when the equations of
motion hold. It turns out that the homology of δ is precisely given, in degree zero, by
this quotient space. Furthermore, its homology in all other degrees is trivial. This is
why one says that the Koszul-Tate differential implements the equations of motion.
More precisely, one has
Theorem 5.1 (Homology of δ in the algebra ΩF of local forms involving the original
fields, the ghosts and the antifields)
The homology of δ in antifield number 0 is given by the equivalence classes of local
forms (∈ ΩE) modulo weakly vanishing ones, H0(δ, ΩF ) = {[ω0]}, with ω0 ∼ ω
′
0
if
ω0 − ω
′
0 ≈ 0.
The homology of δ in strictly positive antifield number is trivial, Hm(δ, ΩF ) = 0
for m > 0.
In mathematical terminology, one says that the Koszul-Tate complex provides a
“resolution” of the algebra of local forms defined on the stationary surface.
33

Proof The idea is to exhibit appropriate contractible pairs using the regularity conditions. First, one can replace the jet-space coordinates AI
µ
, ψi and their derivatives
by yA and La. As we have seen, this change of variables is smooth and invertible.
In the notation (a, ∆), the antifields A
∗I
µ
, ψ∗
i and their derivatives are (φ
∗
a
, φ∗
∆)
with δφ∗
a = La and δφ∗∆ = L∆. The second step is to redefine the antifields φ
∗
∆ using
the matrix M∆
(ν1...νk)I
for the Noether identities (5.1) analogous to the matrix in (5.3)
for the pure Yang-Mills case. One defines φ˜∗
(ν1...νk)I
:= (φ
∗
∆ − φ
∗
ak
a
∆)M∆
(ν1...νk)I
. This
definition makes the action of the Koszul-Tate differential particularly simple since
one has δφ˜∗
(ν1...νk)I = 0. Indeed (L∆ − Lak
a
∆)M∆
(ν1...νk)I
identically vanishes by the
Noether identity. In fact, one has φ˜∗
(ν1...νk)I = δC∗I|(ν1...νk)
.
In terms of the new variables, the Koszul-Tate differential reads
δ = La
∂
∂φ∗
a
+
X
k≥0
φ˜∗
(ν1...νk)I
∂
∂C∗
I|(ν1...νk)
,
which makes it clear that La, φ∗
a
