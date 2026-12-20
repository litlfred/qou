---
doc_id: arxiv-1805.06739v2
doc_title: "Octonions, exceptional Jordan algebra, and the role of the group F4 in particle physics 1"
section_id: sec-005-21-eight-dimensional-alternative-algebras
section_title: "Eight dimensional alternative algebras"
section_number: 2.1
pages: 11-13
source_pdf: arxiv-1805.06739v2.pdf
source_sha256: 7201a60bfd1117dc
toc_source: outline
---
Eight dimensional alternative algebras
The multiplication table of the imaginary octonions (see Appendix A) can
be introduced by ﬁrst selecting a quaternion subalgebra
ejek = ϵjklel −δjk,
j, k, l = 1, 2, 4,
ϵ124 = 1 = ϵ412 = ϵ241 = 1 = −ϵ214 = . . . .
(2.1)
The somewhat exotic labeling of the units (jumping over 3) is justiﬁed by
the following memorable multiplication rules mod7:
eiej = ek ⇒ei+1ej+1 = ek+1,
e2ie2j = e2k ≡e2k(mod7)
e7ej = e3j(mod7),
for j = 1, 2, 4 (e7e4 = e5).
(2.2)
A convenient complex isotropic basis for the vector representation of the
isometry Lie algebra so(8) of O (which contains the authomorphism algebra
g2 of the octonions) is given by:
ρϵ = 1
2(1 + iϵe7),
ζϵ
j = ρϵej = 1
2(ej + iϵe3j)
j = 1, 2, 4, ϵ = ±
(2.3)
(the imaginary unit i commutes with the octonion units ea). The multipli-
cation table of the octonion units is summarized by the following relations:
(ζϵ
j)2
=
0 = ρ+ρ−,
(ρϵ)2 = ρϵ, ρ+ + ρ−= 1,
ζϵ
jζϵ
k = ϵjklζ−ϵ
l
ζϵ
jζ−ϵ
k
=
−ρ−ϵδjk,
⇒[ζ+
j , ζ−
k ]+ = δjk,
j, k, l = 1, 2, 4.
(2.4)
The idempotents ρ± (which go back to G¨ursey) are also exploited in [D10].
The last equation (2.4) coincides with the canonical anticommutation rela-
tions for fermionic creation and annihilation operators (cf. [CGKK]).
The split octonions xs ∈Os with units ˜ea can be embedded in the algebra
CO of complexiﬁed octonions by setting ˜eµ = eµ, µ = 0, 1, 2, 4; ˜e7 = ie7,
˜e3j = ie3j(mod7), so that
xs
=
7
X
a=0
xa
s˜ea ⇒N(xs) = xsx∗
s
=
X
µ=0,1,2,4
(xµ
s)2 −(x7
s)2 −(x3
s)2 −(x6
s)2 −(x5
s)2.
(2.5)
10
The quark-lepton correspondence suggests the splitting of octonions into a
direct sum,
O = C ⊕C3; x = a + z e = a + z1e1 + z2e2 + z4e4 (e1e2 = e4)
a = x0 + x7e7, zj = xj + x3j(mod7)e7 (x12 ≡x5)
(2.6)
thus e7 playing the role of imaginary unit within the real octonions. The
Cayley-Dickson construction corresponds to the splitting of O into two quater-
nions:
O = H ⊕H : x = u + e7v, u = x0 + xjej, v = x7 + x3jej.
(2.7)
One may speculate that upon complexiﬁcation u and v could be identiﬁed
with the "up-" and "down-", leptons and quarks: u = (ν; uj, j = 1, 2, 4).
v = (e−, dj) j playing the role of a colour index, but we shall not pursue this
line of thought. For xr = ur + e7vr,
r = 1, 2 the Cayley-Dickson formula
(1.16) and its expression in terms of the complex variable ar, zj
r reads:
x1x2 = u1u2 −v2v∗
1 + e7(u∗
1v2 + u2v1) =
a1a2 −z1z2 + (a1z2 + a2z1 + z1 × z2)e
(2.8)
where the star indicates quaternionic conjugation while the bar stands for
a change of the sign of e7 (¯zj = xj −e7x3j). The two representations (2.8)
display the covariance of the product under the action of two subgroups of
maximal rank of the automorphism group of the octonions. If p and q are
two unit quaternions
p
=
p0 + pjej,
q = q0 + qjej
pp∗
=
N(p) = (p0)2 + p2 = 1 = qq∗⇔(p, q) ∈SU(2) × SU(2), (2.9)
it is easy to verify, using the ﬁrst equation (2.8), that the transformation
(p, q) : x = u + e7v, →pup∗+ e7pvq∗,
(p, q) ∈SU(2) × SU(2)
Zdiag
2
(2.10)
where Zdiag
2
= {(p, q) = (1, 1), (−1, −1)}, is an automorphism of the octonion
algebra. Similarly, if U ∈SU(3) acts on x (2.6) as
U : x = a + zjej →a + U i
jzjei then U(x1)U(x2) = U(x1x2).
(2.11)
11
The subgroups (2.10), (2.11) are the two closed connected subgroups of
maximal rank of the compact group G2 corresponding to the Borel - de
Siebenthal theory [BdS] that plays a central role in [TD] as well as in Chapter
4 below.
