---
doc_id: arxiv-2202.10298v2
doc_title: "STOKES PHENOMENA, POISSON–LIE GROUPS AND"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 2-7
source_pdf: 2202.10298v2.pdf
source_sha256: dca0d4c435cc5baa
toc_source: outline
doc_brief: "STOKES PHENOMENA, POISSON–LIE GROUPS AND — Let g be a complex semisimple Lie algebra, b± ⊂g a pair of opposite Borel subalgebras, and r ∈b−⊗b+ the corresponding solution of the classical Yang–Baxter"
---
1.1.
Let g be a complex semisimple Lie algebra and Uℏg its quantised enveloping
algebra. The starting point of the present paper is the construction of Uℏg from the
dynamical Knizhnik–Zamolodchikov (DKZ) equations obtained by the ﬁrst author
[29].
Let (·, ·) be an invariant inner product on g, Ω∈g⊗g the corresponding Casimir
element, and h ⊂g a Cartan subalgebra. Consider the DKZ on n = 2 points, that
is the End(Ug⊗2)–valued connection on C ∋z = z1 −z2 given by
d −

hΩ
z + ad µ(1)

dz
(1.1)
where µ ∈h, µ(1) = µ ⊗1, and h is a formal deformation parameter. Just as its
non–dynamical counterpart which is obtained for µ = 0, the connection (1.1) has a
regular singularity at z = 0, and admits a canonical fundamental solution Υ0 which
is asymptotic to zhΩas z →0.
1.2.
The dynamical term ad µ(1) gives rise to an irregular singularity at z = ∞.
Assuming that µ is real, so that all Stokes rays lie in R, and regular, it is proved in
[29] that (1.1) admits two canonical fundamental solutions Υ± which are asymptotic
to ez ad µ(1) · zhΩ0 as z →∞with Im z ≷0, where Ω0 ∈h ⊗h is the projection of Ω.
Consider now the regularised holonomy of (1.1) from ±ι∞to 0 i.e., the element
J± ∈Ug⊗2[[h]] given by J± = Υ0(z)−1 · Υ±(z), where Im z ≷0. One of the main
results of [29] is that J±, regarded as a twist, kills the KZ associator ΦKZ which
arises from the (non–dynamical, reduced) KZ equations on n = 3 points
d −h
Ω12
z
+ Ω23
z −1

dz
Let ∆± = J−1
± ∆(·)J± and R± = (J21
± )−1eℏΩ/2J± be the corresponding twisted
coproduct and R–matrix, where ℏ= 2πιh. It follows that (Ug[[ℏ]], ∆±, R±) is a
quasitriangular Hopf algebra, which can be shown to be isomorphic to the quantum
group Uℏg.
1.3.
In contrast to earlier constructions of Uℏg from the (non–dynamical) KZ
equations [12, 22, 15], the above construction is entirely transcendental i.e., does
not rely on cohomological arguments or the representation theory of g, and perhaps
more naturally explains how Uℏg arises from such equations.
One additional feature is its compatibility with the Casimir equations of g intro-
duced in [10, 24, 26, 18]. Speciﬁcally, the twist J± is a smooth function of µ ∈hR
reg,
and satisﬁes the PDE
dJ± = h
2
X
α∈Φ+
dα
α

∆(Kα)J± −J±(Kα
(1) + Kα
(2))

where Φ+ is a chosen system of positive roots, and Kα the Casimir of the sl2–
subalgebra of g corresponding to α. This compatibility is a key ingredient in proving
that the monodromy of the Casimir connection of g is given by Lustzig’s quantum
Weyl group operators [28, 29, 4].
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
3
1.4.
Let now G be the connected and simply connected complex Lie group corre-
sponding to g. Irregular singularities were exploited earlier by Boalch to linearise
the Poisson structure on the Poisson–Lie group G∗dual to G [6, 7].
Boalch considered connections on the holomorphically trivial G–bundle over P1
of the form
d −
 A
z2 + B
z

dz
(1.2)
where A ∈h is regular, and B ∈g. Assume that A is real, so that the Stokes
rays of (1.2) lie in R,1 and set H± = {z ∈C| Im z ≷0}. Then, there are unique
holomorphic fundamental solutions γ± : H± →G of (1.2), which are asymptotic to
e−A/z · z[B] as z →0 in H±, where [B] is the projection of B onto h.
Deﬁne the Stokes matrices S± ∈G by the analytic continuation identities
f
γ−= γ+ · S+
and
f
γ+ = γ−· S−· e2πι[B]
where e· denotes counterclockwise analytic continuation, and the identities hold
in H+ and H−respectively. The elements S± ∈G are unipotent. Speciﬁcally, A
determines a partition Φ = Φ+⊔Φ−of the root system by Φ± = {α ∈Φ| α(A) ≷0},
and S± lies in the unipotent subgroup N± ⊂G with Lie algebra n± = L
α∈Φ± gα.
1.5.
Let B± ⊂G be the Borel subgroups corresponding to Φ±, H = B+ ∩B−the
maximal torus with Lie algebra h, and consider the ﬁbred product
B+ ×H B−= {(b+, b−) ∈B+ × B−| π+(b+)π−(b−) = 1}
where π± : B± →H are the quotient maps. Following [7], we deﬁne the Stokes
map to be the analytic map S : g −→B+ ×H B−given by
B −→

S−1
+ · e−ιπ[B], S−· eιπ[B]
(1.3)
1.6.
The pair (B+, B−) gives rise to a solution r ∈b−⊗b+ of the classical Yang–
Baxter equations given by
r = xi ⊗xi + 1
2ta ⊗ta
(1.4)
where {xi}, {xi} are bases of n−, n+ which are dual with respect to (·, ·), and
{ta}, {ta} are dual bases of h. The element r gives g the structure of a quasitrian-
gular Lie bialgebra, with cobracket δ : g →g ∧g given by δ(x) = [x ⊗1 + 1 ⊗x, r].
The dual Lie bialgebra (g∗, δt, [·, ·]t) may be identiﬁed, as a Lie algebra, with
b+ ×h b−= {(X+, X−) ∈b+ ⊕b−|π+(X+) + π−(X−) = 0}
where π± : b± →h is the quotient map. This endows G∗= B+ ×H B−with the
structure of a Poisson–Lie group, which is dual to G.
1Contrary to the reality assumption made in 1.2, the assumption that A ∈hR is inessential,
and is only made in the Introduction to simplify the exposition.
4
V. TOLEDANO LAREDO AND X. XU
1.7.
Endow g∗with its standard Kirillov–Kostant–Souriau Poisson structure
{f, g}(x) = ⟨[dxf, dxg], x⟩
where dxh ∈T ∗
xg∗= g is the diﬀerential of h at x, and [·, ·] is the Lie bracket on g.
Let ν : g∗→g be the isomorphism induced by the bilinear form (·, ·), and
identify g and g∗by using ν∨= −1/(2πι)ν. The following remarkable result is due
to Boalch [6, 7].
Theorem. The map S : g∗→G∗is a Poisson map, and generically a local com-
plex analytic diﬀeomorphism. In particular, S gives a linearisation of the Poisson
structure on G∗.
1.8.
One of goals of the present paper is to prove that Boalch’s linearisation result,
speciﬁcally the fact that S is a Poisson map, can be obtained as a semiclassical limit
of the transcendental construction of Uℏg.
Our overall strategy is the following. Since S is holomorphic, it suﬃces to show
that its Taylor series bS at 0 ∈g∗is a formal Poisson map. This in turn follows
if bS can be quantised. We therefore seek quantisations Cℏ[[g∗]] and Cℏ[[G∗]] of the
algebras of functions on the formal Poisson–Lie groups corresponding to g∗and
G∗, together with an algebra isomorphism bS∗
ℏ: Cℏ[[G∗]] →Cℏ[[g∗]] such that the
following diagram is commutative
Cℏ[[g∗]]

Cℏ[[G∗]]
b
S∗
ℏ
o

C[[g∗]]
C[[G∗]]
b
S∗
o
(1.5)
where the vertical arrows are the specialisations at ℏ= 0, and the bottom one the
pullback of bS.
1.9.
A formal quantisation of the dual P ∗of a Poisson–Lie group P can be obtained
from Drinfeld’s quantum duality principle as follows [11, 19]. Let U be a quantised
enveloping algebra which deforms the Lie bialgebra p of P. Thus, U is a topologically
free Hopf algebra over C[[ℏ]] such that U/ℏU is isomorphic to Up and, for any x ∈p
with cobracket δ(x) ∈p ∧p
δ(x) = ∆(ex) −∆21(ex)
ℏ

ℏ=0
where ex ∈U is an arbitrary lift of x. Then, U admits a canonical Hopf subalgebra U′
which is commutative mod ℏ, and endowed with a canonical Poisson isomorphism
ıU : U′/ℏU′ →C[[P ∗]].
The simplest example of Drinfeld duality arises when P is the Lie group G
endowed with the trivial Poisson structure. The corresponding Lie bialgebra is g
with the trivial cobracket, and P ∗is the additive abelian group g∗with cobracket
given by the transpose of the bracket on g. In this case, U can be taken to be Ug[[ℏ]]
with undeformed product and coproduct. The corresponding subalgebra U′ is the
Rees algebra of formal power series P
n≥0 xnℏn where the ﬁltration order of xn is at
most n, and the specialisation ıU is the symbol map U′/ℏU′ →Q
n≥0 Sng = C[[g∗]].
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
5
1.10.
To obtain a formal quantisation of G∗, we seek a QUE deforming the qua-
sitriangular Lie bialgebra (g, r), where r ∈b−⊗b+ is the canonical element (1.4).
One such quantisation is the Drinfeld–Jimbo quantum group Uℏg corresponding
to g. That, however, shifts the problem of ﬁlling in the diagram (1.5) to one of
ﬁnding an algebra isomorphism (Uℏg)′ →U′, where U = Ug[[ℏ]], and showing that
the latter quantises bS∗.
Alternatively, we may resort to a preferred quantisation of g, that is a QUE
which is equal to U as algebras. A class of such quantisations may be obtained
as a twist quantisation, that is by using an element J ∈1 + ℏ
2j + ℏ2U⊗2 satisfying
j −j21 = r −r21, together with the twist equation
Φ · J12,3 · J1,2 = J1,23 · J2,3
where Φ is a given associator. Then, UJ =
 U, J−1∆0(·)J, J−1
21 eℏΩ/2J

is a QUE
which quantises (g, r), and (UJ)′ is a formal quantisation of G∗.
1.11.
A general result of Enriquez–Halbout asserts that if the twist J is admissible,
that is such that ℏlog(J) ∈(U′)⊗2, the Drinfeld algebras (UJ)′ and U′ coincide [14].
In this case, the equality e : (UJ)′ →U′ clearly is an algebra isomorphism, and
descends to a Poisson isomorphism ecl,J : C[[G∗]] →C[[g∗]] given by the composition
ecl,J = ıU ◦e0 ◦ı−1
UJ
where ıU : U′/ℏU′ →C[[g∗]] is the symbol map, ıUJ : (UJ)′/ℏ(UJ)′ →C[[G∗]] the
canonical identiﬁcation mentioned in 1.9, and e0 = id the reduction of e mod ℏ.
One of the main results of this paper is that if J = J+ is (one of) the twist(s)
arising from the dynamical KZ equations described in 1.2, then J is admissible,
and the corresponding map ecl,J is equal to the Stokes map bS∗. In particular, the
latter is a Poisson map.
1.12.
A key ingredient in proving the identity ecl,J = bS∗is a result of Enriquez–
Etingof–Marshall [13] which gives an explicit formula for ecl,J, under the additional
assumptions that Φ is a Lie associator and that the admissible twist J lies in
U′ ⊗U ∩U ⊗U′.
Consider to that end the quotient U ⊗U′/ℏU ⊗U′ ∼= Ug[[g∗]], where the latter is
the algebra of Ug–valued formal power series on g∗. Let G[[g∗]]+ ⊂Ug[[g∗]] be the
prounipotent group of C[[g∗]]–points of G such that their value at 0 ∈g∗is equal to
1. Then, the following holds [13]
(1) The semiclassical limit = scl (J), that is the image of J in Ug[[g∗]], lies in
G[[g∗]]+ and is therefore a formal map g∗→G.
(2) Let
β : G∗→G,
(b+, b−) →b+ · b−1
−
be the big cell map. Then, the composition of ecl,J with β is the formal
map g∗→G given by the twisted exponential map
e(λ) = (λ)−1 · eν(λ) · (λ)
(1.6)
where ν : g∗→g is the isomorphism given by the inner product.
6
V. TOLEDANO LAREDO AND X. XU
1.13.
Since β is an isomorphism when regarded as a formal map, it suﬃces to
prove that ecl,J ◦bβ∗= bS∗◦bβ∗= [
β ◦S
∗
that is, by (1.6) that
[
β ◦S = (λ)−1 · eν(λ) · (λ)
(1.7)
By deﬁnition of S (1.3), the composition β◦S is the map B →S−1
+ ·e−2πι[B]·S−1
−,
which is the clockwise monodromy around z = 0 of (1.2) expressed in the solution
γ−. By parallel transport to z = ∞, where (1.2) has a regular singularity with
residue −B, β ◦S is also equal to
B →C−1
−· e−2πιB · C−
(1.8)
where C−= C−(B) ∈G is the connection matrix, that is the element relating γ−to
the canonical fundamental solution γ∞which is asymptotic to z2πιB near z = ∞.
Comparing the right–hand sides of (1.7) and (1.8), and recalling that g∗and
g are identiﬁed by −1/2πι · ν, it therefore suﬃces to show that B →c
C−is the
semiclassical limit of the DKZ twist J.2
1.14.
The fact that J is a quantisation of the connection matrix C−follows from
the uniqueness of canonical fundamental solutions of (1.2), when the structure
group is an arbitrary aﬃne algebraic group, speciﬁcally the prounipotent group
G[[g∗]]+ [9].
It stems from the basic, but seemingly novel observation that the
semiclassical limit of the DKZ equation (1.1) is equal to the ODE (1.2).3
More precisely, if Υ is a solution of
dΥ
dz =

ad µ(1) + hΩ
z

Υ
with values in U ⊗U′, the semiclassical limit γ of Υ, as a formal function of λ ∈g∗
with values in Ug, is readily seen to satisfy
dγ
dz =

ad µ + ν(λ)
2πιz

γ
where ν(λ) = id ⊗λ(Ω) which, after the change of variable z →1/z, and the
replacement ad µ →−A, ν(λ) →−2πιB is precisely the equation (1.2).4
1.15. Outline of paper. In Sections 2 and 3, we review the deﬁnition of the
Stokes data and map for the connection (1.2), and the transcendental construction
of Uℏg given in [29]. In Section 4, we show that quantum R–matrix of Uℏg is a
Stokes matrix of the dynamical KZ equation. Section 5 reviews Drinfeld’s duality
principle. Section 6 contains the ﬁrst part of our main results, namely the fact
that the semiclassical limits of the DKZ equations and its canonical solutions at 0
and ∞are equal to the connection (1.2) and its canonical solutions, after a change
of variables.
Section 7 describes the linearisation formula of Enriquez–Etingof–
Marshall. Finally, in Section 8, we prove that the Stokes map is Poisson and, in
Section 9 relate quantum and classical isomonodromic equations.
2The problem of obtaining a quantisation of the connection matrix C−formulated in [31],
together with our intuition that such a quantisation should be given by the DKZ twist J, were in
fact the original impetus of this project.
3This is related to, but diﬀerent from, the fact that a diﬀerent semiclassical limit of the KZ
equations are the (non–linear) Schlesinger equations [25].
4The appearance of the factor 2πι is due to the fact that the identiﬁcation U′/ℏU′ ∼
= c
Sg is
given by mapping x ∈g to ℏx = 2πιhx ∈U′.
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
7
Acknowledgements. We would like to thank Anton Alekseev and Pavel Etingof
for their helpful discussions and useful comments.
