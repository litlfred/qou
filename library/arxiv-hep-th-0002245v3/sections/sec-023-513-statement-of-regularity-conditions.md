---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-023-513-statement-of-regularity-conditions
section_title: "Statement of regularity conditions"
section_number: 5.1.3
pages: 31-34
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
The Yang-Mills Lagrangian L = (−1/4)δIJF I
µνF J µν fulﬁlls important regularity con-
ditions which we now spell out in detail. For all r, the collection Rr of equations of
motion can be split into two groups, the “independent equati ons” La and the “depen-
dent equations” L∆ .4 The independent equations are by deﬁnition such that they ca n
be taken to be some of the coordinates of a new coordinate syst em on V r, while the
dependent equations hold as consequences of the independen t ones: La = 0 implies
L∆ = 0. Furthermore, there is one and only one dependent equatio n for each Noether
identity: these identities are the only relations among the equations and they are not
redundant. To be precise, when viewed as equations for the La andL∆ , the Noether
identities∂(ν1...νk)DµLµ
I = 0 are strictly equivalent to
L∆ −Laka
∆ = 0, (5.2)
for some local functions ka
∆ of the ﬁelds and their derivatives (a complete set {L∆ ,L a}
is given explicitly below). Thus, the left hand sides of the N oether identities
∂(ν1...νk)DµLµ
I = 0, viewed as equations for the La and L∆ , are of the form
∂(ν1...νk)DµLµ
I = (L∆ −Laka
∆ )M∆
(ν1...νk)I, (5.3)
for some invertible matrix M∆
(ν1...νk)I that may depend on the dynamical variables
(the range of ( ν1...ν k)I is equal to the range of ∆).
Similarly, one can split the gauge ﬁelds and their derivativ es into “independent
coordinates” yA, which are not constrained by the equations of motion in the j et-
spaces, and “dependent coordinates” za, which can be expressed in terms of the yA
on the stationary surface(s). For ﬁxed yA, the change of variables from La to za is
smooth and invertible (a complete set {yA,z a} is given explicitly below).
The same regularity properties hold for the Chern-Simons ac tion, or if one min-
imally couples scalar or spinor ﬁelds to the Yang-Mills pote ntial as in the standard
model.
The importance of the regularity conditions is that they wil l enable us to compute
completely the homology of δ by identifying appropriate contractible pairs. We shall
thus verify them explicitly.
We successively list the La,L ∆ ,y A andza for the massless free Dirac ﬁeld, for the
massless free Klein-Gordon ﬁeld, for pure Yang-Mills theor y and for the Chern-Simons
theory in three dimensions.
4By an abuse of terminology, we use “equations of motions” bot h for the actual equations and
for their left hand sides.
Dirac ﬁeld: We start with the simplest case, that of the free (real) Dirac ﬁeld,
with equations of motion L ≡ γµ∂µΨ = 0. These equations are clearly independent
(no Noether identity) and imply no restriction on the undiﬀe rentiated ﬁeld compo-
nents. So, the stationary surface in J 0(E) is empty. The equations of motion start
“being felt” in J 1(E) since they are of the ﬁrst order. One may rewrite them as
∂0Ψ = γ0γk∂kΨ, so the derivatives ∂kΨ may be regarded as independent, while ∂0Ψ
is dependent. Similarly, the successive derivatives of ∂0Ψ may be expressed in terms
of the spatial derivatives of Ψ by diﬀerentiating the equati ons of motion, so one gets
the following decompositions:
{La} ≡ {L ,∂ µL,∂ (µ1µ2)L,... }, {L∆ } is empty, (5.4)
{yA} ≡ { Ψ , Ψ s, Ψ (s1s2),..., Ψ (s1...sm),... }, (5.5)
{za} ≡ { Ψ 0, Ψ (ρ10),..., Ψ (ρ1...ρm0),... }. (5.6)
The subset of equations Rr relevant in J r(E) is given by the Dirac equations and
their derivatives up to order r − 1.
Klein-Gordon ﬁeld: Again, the equation of motion L ≡ ∂µ∂µφ = 0 and all its
diﬀerential consequences are independent. Furthermore, t hey can clearly be used to
express any derivative of φ involving at least two temporal derivatives in terms of the
other derivatives.
{La} ≡ {L ,∂ µL,∂ (µ1µ2)L,... }, {L∆ } is empty, (5.7)
{yA} ≡ { φ,φ ρ,φ (s1ρ),...,φ (s1...smρ),... }, (5.8)
{za} ≡ { φ(00),φ (ρ100),...,φ (ρ1...ρm00),... }. (5.9)
Pure Yang-Mills ﬁeld: The equations of motion Lµ
I ≡ DνF νµ
I = 0 are deﬁned
inJ 2(E), where they are independent. The Noether identities invol ve the spacetime
derivatives of the Euler-Lagrange derivatives of the pure Y ang-Mills Lagrangian and
so start playing a rˆ ole inJ 3(E). They can be used to express ∂0 of the ﬁeld equation
forAI
0 in terms of the other equations. Thus, in J 3(E),Lµ
I = 0, ∂ρLm
I = 0 and ∂kL0
I =
0 are independent equations, while ∂0L0
I = 0 are dependent equations following from
the others. One can solve the equations Lm
I = 0 and L0
I = 0 for AI
m|(00) and AI
0|(11) in
terms of the other second order derivatives of the ﬁelds. Sim ilarly, the derivatives of
the equations Lm
I = 0 can be solved for AI
m|(ρ1...ρs00) while the independent derivatives
of L0
I = 0 can be solved for AI
0|(s1...sn11). A possible split of the equations and the
variables fulﬁlling the above requirements is therefore gi ven by
{La} ≡ { Lµ
I,∂ ρLm
I ,...,∂ (ρ1...ρs)Lm
I ,...,
∂kL0
I,...,∂ (k1...k2)L0
I,... }, (5.10)
{L∆ } ≡ { ∂0L0
I,∂ ρ∂0L0
I,...,∂ (ρ1...ρs)∂0L0
I,... }, (5.11)
{yA} ≡ { AI
µ,A I
µ|ρ,A I
m|(s1ρ),...,A I
m|(s1...skρ),...,
AI
0|(λ0),...,A I
0|(λ1...λk0),...,
AI
0|(¯lm),...,A I
0|(¯l1...¯lkm),... } (¯l, ¯li > 1), (5.12)
{za} ≡ { AI
m|(00),A I
m|(ρ00),...,A I
m|(ρ1...ρs00),...,
AI
0|(11),...,A I
0|(s11),...,A I
0|(s1...sn11),... }. (5.13)
Finally, the matrix M∆
(ν1...νk)I in Eq. (5.3) associated with this split of the equations
of motion is easily constructed: it is a triangular matrix wi th entries 1 on the di-
agonal and thus it is manifestly invertible. Indeed, one has , for the undiﬀerentiated
Noether identities, DµLµ
I = δJ
I∂0L0
J + “more”, where “more” denotes terms involv-
ing only the independent equuations. By diﬀerentiating the se relations, one gets
∂(ν1...νk)DµLµ
I = δJ
I∂(ν1...νk)∂0L0
J + “lower” + “more”, where “lower” denotes terms
involving the previous dependent equations.
Chern-Simons theory in three dimensions: The equations are this time Lµ
I ≡
εµρσFIρσ = 0. They can be split as above since the Noether identities ta ke the same
form. But there are less independent ﬁeld components since t he equations of motion
are of the ﬁrst order and thus start being relevant already in J 1. From the equations
Li
I = 0 and their derivatives, one can express the derivatives of the spatial components
AI
i of the vector potential with at least one ∂0 in terms of the derivatives of AI
0, which
are unconstrained. Similarly, from the equations L0
I = 0 and their spatial derivatives,
which are independent, one can express all spatial derivati ves of AI
2 with at least one
∂1 in terms of the spatial derivatives of AI
1. Thus, we have La and L∆ as in (5.10)
and (5.11), but the yA and za are now given by
{yA} ≡ { AI
µ,A I
0|ρ,...,A I
0|(ρ1...ρk),...,
AI
1|s,...,A I
1|(s1...sk),...,
AI
2|2,...,A I
2|2...2,... }, (5.14)
{za} ≡ { AI
m|0,A I
m|(0ρ),...,A I
m|(0ρ1...ρk),...,
AI
2|1,A I
2|(1s),...,A I
2|(1s1...sk),... }. (5.15)
We have systematically used Ψ (sρ) = ∂(sρ)Ψ etc and AI
0|(s11) = ∂(s11)AI
0 etc (with
s = 1,...,n − 1 and ρ = 0,...,n − 1). Note that the above splits are not unique.
Furthermore, they are not covariant. We will in practice not use any of these splits.
The only thing that is needed is the fact that such splits exis t.
It is clear that the regularity conditions continue to hold i f one minimally couples
the Klein-Gordon or Dirac ﬁelds to the Yang-Mills potential since the coupling terms
involve terms with fewer derivatives. Therefore, the regul arity conditions hold in
particular for the Lagrangian of the standard model.
For more general local Lagrangians of the Yang-Mills type, t he regularity condi-
tions are not automatic. For instance, they are not fulﬁlled in pure Chern-Simons
theory in ﬁve dimensions because the equations of motion of t hat theory have no part
linear in the ﬁelds and can therefore not be used as new admiss ible jet coordinates.
The results on H(δ) derived in this section are valid only for Lagrangians fulﬁ lling
the regularity conditions.
For non-local Lagrangians of the type appearing in the discu ssion of eﬀective ﬁeld
theories, the question of whether the regularity condition s are fulﬁlled does not arise
since the equations of motion imply no restriction in the jet -spaces J r(E) of ﬁnite
order. In some deﬁnite sense to be made precise below, one can say, however, that
these theories also fulﬁll the regularity conditions.
