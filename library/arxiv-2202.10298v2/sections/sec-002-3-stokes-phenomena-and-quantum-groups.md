---
doc_id: arxiv-2202.10298v2
doc_title: "STOKES PHENOMENA, POISSON–LIE GROUPS AND"
section_id: sec-002-3-stokes-phenomena-and-quantum-groups
section_title: "Stokes phenomena and quantum groups"
section_number: 3
pages: 11-16
source_pdf: 2202.10298v2.pdf
source_sha256: dca0d4c435cc5baa
toc_source: outline
doc_brief: "STOKES PHENOMENA, POISSON–LIE GROUPS AND — Let g be a complex semisimple Lie algebra, b± ⊂g a pair of opposite Borel subalgebras, and r ∈b−⊗b+ the corresponding solution of the classical Yang–Baxter"
---
This section is an exposition of [29]. We explain in particular how the dynamical
KZ equations give rise to a twist which kills the KZ associator.
Sections 3.1–
3.3 contain background material required to do calculus with values in inﬁnite–
dimensional ﬁltered vector spaces and their endomorphisms. Throughout the paper,
h, ℏare two formal parameters related by ℏ= 2πιh.
3.1. Filtered vector spaces. Let V be a vector space over a ﬁeld k endowed with
a decreasing ﬁltration
V = V0 ⊇V1 ⊇V2 ⊇· · ·
and ı the map V →lim
←−V/Vn. Recall that V is said to be separated if ı is injective,
and complete if ı is surjective.
If k = C, and the quotients V/Vn are ﬁnite–dimensional, we shall say that a map
F : X →V, where X is a topological space (resp. a smooth or complex manifold) is
continuous (resp. smooth or holomorphic) if its truncations Fn : X →V/Vn are. If
V is separated and complete, giving such an F amounts to giving continuous (resp.
smooth or holomorphic) maps Fn : X →V/Vn such that Fn = Fm mod Vm/Vn,
for any n ≥m.
3.2. Filtered endomorphisms. Let V be as in 3.1, and E ⊂Endk(V) the subal-
gebra deﬁned by
E = {T ∈Endk(V)| T (Vm) ⊆Vm, m ≥0}
Consider the decreasing ﬁltration E = E0 ⊇E1 ⊇· · · where En ⊂E is the two–
sided ideal given by En = {T ∈E| Im(T ) ⊆Vn}. Note that if the quotients V/Vn
are ﬁnite–dimensional, the same holds for
E/En ∼= {T ∈Endk(V/Vn)| T (Vm/Vn) ⊆Vm/Vn, 0 ≤m ≤n}
In particular, if k = C, we may speak of a continuous (resp. smooth, holomorphic)
map with values in E.
12
V. TOLEDANO LAREDO AND X. XU
Lemma.
(1) If V is separated, so is E.
(2) If V is complete, so is E.
Proof. (1) holds because T
n≥0 En = {T ∈E| Im(T ) ⊆T
n≥0 Vn}. (2) Let Tn ∈
E/En be such that Tn = Tm mod E/Em for any n ≥m. It suﬃces to ﬁnd T ∈
Endk(V) such that T = Tn mod En for any n ≥0, for it then follows that T ∈E.
Let {vi}i∈I be a basis of V. For any i ∈I, {Tnvi} is a well–deﬁned element of
limn V/Vn. By completeness of V, there exists ui ∈V such that u = Tnvi mod Vn
for any n. Setting T vi = ui gives the required T .
□
3.3. Filtered algebras. Let A be a k–algebra endowed with an increasing algebra
ﬁltration k = A0 ⊆A1 ⊆· · · , and A[[ℏ]]o the (completed Rees) algebra given by
A[[ℏ]]o = {
X
k≥0
akℏk ∈A[[ℏ]]| ak ∈Ak}
Endow A[[ℏ]]o with the decreasing ﬁltration
A[[ℏ]]o
n = A[[ℏ]]o ∩ℏnA[[ℏ]]
(3.1)
with respect to which it is easily seen to be separated and complete. Note that
each A[[ℏ]]o
n is a two–sided, C[[ℏ]]–ideal in A[[ℏ]]o, and that the quotients
A[[ℏ]]o/A[[ℏ]]o
n ∼= A0 ⊕ℏA1 ⊕· · · ⊕ℏn−1An−1
are ﬁnite–dimensional if A is ﬁltered by ﬁnite–dimensional subspaces.
3.4. Example. We shall be interested in the case when A = Ug⊗m is a tensor
power of an enveloping algebra, with ﬁltration given by Ak = (Ug≤k)⊗m. Then,
Ug⊗m[[ℏ]]o = U′ ⊗U⊗m−1 ∩U ⊗U′ ⊗U⊗m−2 ∩· · · ∩U⊗m−1 ⊗U′
(3.2)
where U = Ug[[ℏ]] and U′ = Ug[[ℏ]]o. Note that Ug⊗m[[ℏ]]o ∩Ug⊗m = k. However, if
x ∈Ug≤k, i = 1, . . . , m, and
x(i) = 1⊗i−1 ⊗x ⊗1⊗m−i ∈Ug⊗m
then ℏk−1ad x(i) is a derivation of Ug⊗m[[ℏ]]o, which preserves the ﬁltration Ug⊗m[[ℏ]]o
n.
3.5. The dynamical KZ equations. Let now g be a complex reductive Lie al-
gebra, h ⊂g a Cartan subalgebra, and (·, ·) an invariant inner product on g. Let
Φ = {α} ⊂h∗be the root system of g relative to h, choose xα ∈gα for any α ∈Φ
such that (xα, x−α) = 1, and set
Kα = xαx−α + x−αxα
Endow A = Ug⊗2[[ℏ]]o with the ﬁltration An = Ug⊗2[[ℏ]]o ∩ℏnUg⊗2 as in (3.1),
and ﬁlter E = {T ∈EndC(A)| T (An) ⊆An} as in 3.2. Since the quotients A/An
and E/En are ﬁnite–dimensional, we may speak of continuous, smooth or holomor-
phic functions with values in A and E.
The dynamical KZ (DKZ) connection is the E–valued connection on C given by
∇DKZ = d −

hΩ
z + ad µ(1)

dz
(3.3)
where µ ∈h, Ω∈g ⊗g is the invariant tensor corresponding to (·, ·) and, given
an element a ∈A, we abusively denote by a the corresponding left multiplication
operator L(a) ∈E.
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
13
3.6. Fundamental solution at z = 0.
Proposition.
(1) For any µ ∈h, there is a unique holomorphic function H0 : C →A such
that H0(0, µ) = 1 and, for any determination of log z, the E–valued function
Υ0(z, µ) = ez ad µ(1) · H0(z, µ) · zhΩ
satisﬁes ∇DKZΥ0 = 0.
(2) H0 and Υ0 are invariant under the diagonal action of h.
(3) H0 and Υ0 are holomorphic functions of µ, and Υ0 satisﬁes

dh −h
2
X
α∈Φ+
dα
α ∆(Kα) −z ad dµ(1)

Υ0 = Υ0

dh −h
2
X
α∈Φ+
dα
α ∆(Kα)


3.7. Fundamental solutions at z = ∞. Let H± = {z ∈C| Im(z) ≷0}.
Theorem.
(1) For any µ ∈hR
reg, there are unique holomorphic functions H± : H± →A
such that H±(z, µ) tends to 1 as z →∞in any sector of the form | arg(z)| ∈
(δ, π −δ), δ > 0 and, for any determination of log z, the E–valued function
Υ±(z, µ) = H±(z, µ) · zhΩ0 · ez ad µ(1)
satisﬁes ∇DKZΥ± = 0.
(2) H± and Υ± are invariant under the diagonal action of h.
(3) H± and Υ± are smooth functions of µ, and Υ± satisﬁes

dh −h
2
X
α∈Φ+
dα
α ∆(Kα) −z ad dµ(1)

Υ± = Υ±

dh −h
2
X
α∈Φ+
dα
α (Kα
(1) + Kα
(2))


3.8. Remark. The PDEs (3) in Proposition 3.6 and Theorem 3.7 do not take
values in E, since left multiplication by h∆(Kα), hK(1)
α
and hK(2)
α
does not preserve
A. Let, however, A ⊊e
A ⊂Ug⊗2[[ℏ]] be the Rees algebra with respect to the laxer
ﬁltration (Ug⊗2)k = P
a+b=2k Ug≤a ⊗Ug≤b, and eE the corresponding algebra of
endomorphisms. Then, Υ0, Υ±, and left multiplication by h∆(Kα), hK(1)
α
and hK(2)
α
all lie in eE, and these PDEs should be understood as holding in eE.
3.9. Z2–equivariance. Let U ⊂C be an open subset. For any functions F : U →
A and G : U →E, deﬁne F ∨: −U →A and G∨: −U →E by
F ∨(z) = ez ad(µ(1)+µ(2))(F(−z)21)
and
G∨(z) = ez ad(µ(1)+µ(2)) · G(−z)21
where G(−z)21 = (1 2) · G(−z) · (1 2). If F, G are local solutions of the dynamical
KZ equations with values in A and E respectively, then so are F ∨, G∨.
Lemma. The following holds
(1) For z ∈H±,
Υ∨
0 (z) = Υ0(z) · e∓πιhΩ
(2) For z ∈H∓,
Υ∨
±(z) = Υ∓(z) · e±πιhΩ0
14
V. TOLEDANO LAREDO AND X. XU
Proof. (1) The uniqueness of the holomorphic part H0 of Υ0 implies that (ez ad µ(1)·
H0)∨= ez ad µ(1) · H0. It follows that Υ∨
0 (z) = H0(z) · (−z)hΩ= Υ0(z) · e∓ιπhΩ0
since log(−z) = log z ∓ιπ, depending on whether Im z ≷0.
(2) Similarly, for z ∈H∓,
Υ∨
±(z) = ez ad(µ(1)+µ(2)) · (1 2) · H±(−z) · e−z ad µ(1) · (−z)hΩ0 · (1 2)
= H∨
±(z) · ez ad µ(1) · (−z)hΩ0
The uniqueness of H± implies that H∨
± = H∓, from which the result follows.
□
3.10. Another Z2–equivariance. Let U ⊂C be an open subset. For any func-
tions F : U →A and G : U →E, deﬁne eF : U →A and eG : U →E by
eF(z) = e−z ad(µ(1)+µ(2))(F(z)21)
and
eG(z) = e−z ad(µ(1)+µ(2)) · (1 2) · G(z) · (1 2)
If F, G are local solutions of the dynamical KZ equations with parameter µ ∈h,
then eF, eG are solutions of the DKZ equations with parameter −µ.
Lemma. The following holds
eΥ0(z; µ) = Υ0(z; −µ)
and
eΥ±(z; µ) = Υ±(z; −µ)
Proof. By deﬁnition,
eΥ0(z; µ) = e−z ad(µ(1)+µ(2)) · ez ad µ(2) · H21
0 (z; µ) · zℏΩ= e−z ad µ(1) · H21
0 (z; µ) · zℏΩ
which coincides with Υ0(z; −µ) by uniqueness. Similarly,
eΥ±(z; µ) = e−z ad(µ(1)+µ(2)) · H21
± (z; µ) · ez ad µ(2) · zℏΩ0
= H21
± (z; µ) · e−z ad µ(1) · zℏΩ0 = Υ±(z; −µ)
where the second equality uses the fact that H± is of weight zero, and the third
follows by uniqueness.
□
3.11. Diﬀerential twist. Fix henceforth the standard determination of log z with
a cut along the negative real axis, and let Υ0, Υ± be the corresponding fundamental
solutions of the dynamical KZ equations given in 3.6 and 3.7 respectively. We shall
consider Υ0 and Υ± as (single–valued) holomorphic functions on C \ R≤0.
Deﬁnition. The diﬀerential twist is the smooth function J± : hR
reg →Ug⊗2[[ℏ]]o
deﬁned by
J± = Υ0(z)−1 · Υ±(z)
where z ∈C \ R≤0.
Remark. J± takes in fact values in E. However, the form of Υ0 and Υ± shows
that
J± = z−hΩ· H0(z)−1 · exp(−z ad µ(1)) (H±) · zhΩ0
so that it is a left multiplication operator. We therefore abusively identify J± and
J±(1⊗2).
Proposition. The following holds
J−= eπιhΩ· J21
+ · e−πιhΩ0
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
15
Proof. Let G∨(z) = ez ad(µ(1)+µ(2)) ·G(−z)(1 2) be the involution deﬁned in 3.9. By
deﬁnition, J21
+ = (Υ∨
0 )−1 · Υ∨
+, where the right–hand side is evaluated for Im z < 0.
By Lemma 3.9, this is equal to e−πιhΩ· Υ−1
0
· Υ−· eπιhΩ0.
□
3.12.
For any µ ∈hR
reg, set Φ+(µ) = {α ∈Φ|α(µ) > 0}.
Theorem.
(1) J± kills the KZ associator ΦKZ ∈Ug⊗3[[ℏ]]o, that is
ΦKZ · ∆⊗id(J±) · J± ⊗1 = id ⊗∆(J±) · 1 ⊗J±
(2) J± = 1⊗2 + ℏ
2j± mod ℏ2, where
j± = ∓Ω−+ 1
πι
X
α∈Φ+(µ)
(log α + γ) (Ωα + Ω−α)
with Ωα = xα⊗x−α, Ω± = P
α∈Φ+(µ) Ω±α, and γ = limn(Pn
k=1
1
k −log(n))
the Euler–Mascheroni constant. In particular,
j± −j21
± = Ω± −Ω∓
(3.4)
(3) As a function of µ ∈hR
reg, J± satisﬁes
dhJ± = h
2
X
α∈Φ+(µ)
dα
α

∆(Kα)J± −J±(Kα
(1) + Kα
(2))

Remark. Note that the PDE satisﬁed by J± is independent of the chamber which
µ lies in since d log α = d log(−α) and Kα = K−α. Note also that this PDE takes
values in A. Indeed, although neither the left multiplication operator L(h∆(Kα))
nor the right multiplication R(hK(1)
α
+ hK(2)
α ) leaves A inavariant, the fact that
∆(Kα) = K(1)
α + K(2)
α + 2(Ωα + Ω−α) implies that
L(h∆(Kα)) −R(hK(1)
α + hK(2)
α ) = 2L(hΩα + hΩ−α) + ad(hK(1)
α + hK(2)
α )
which preserves A since hΩα ∈A, and ad(hK(i)
α ) leave A invariant by 3.3.
3.13. Quantisation of (g, r). Fix a chamber C ⊂hR
reg, and set Φ+ = Φ+(µ), µ ∈C.
Let
r = Ω+ + 1
2Ω0 =
X
α∈Φ+
xα ⊗x−α + 1
2Ω0
be the Drinfeld–Sklyanin r–matrix corresponding to C, and (g, r) the corresponding
quasitriangular Lie bialgebra.6
Set RKZ = eℏΩ/2, and let
(Ug[[ℏ]], ∆0, RKZ, ΦKZ)
be the quasitriangular quasi–Hopf algebra structure on Ug[[ℏ]] underlying the mon-
odromy of the KZ equations [12], where ∆0 is the standard cocommutative coprod-
uct on Ug. If µ ∈C, the diﬀerential twist J± = J±(µ) allows to twist this structure,
6Note that the r considered in 2.10 corresponds to the antifundamental chamber.
16
V. TOLEDANO LAREDO AND X. XU
and yields a quasitriangular Hopf algebra (Ug[[ℏ]], ∆±, R±), where7
∆±(x) = J−1
± · ∆0(x) · J±
and
R± = (J−1
± )21 · RKZ · J±
Theorem.
(1) (Ug[[ℏ]], ∆+, R+) is a quantisation of (g, r).
(2) (Ug[[ℏ]], ∆−, R−) is a quantisation of (g, r21).
(3) (Ug[[ℏ]], ∆±, R±) is isomorphic, as a quasitriangular Hopf algebra, to the
Drinfeld–Jimbo quantum group corresponding to g.
Proof. (1)–(2) By (3.4), the coeﬃcient of ℏin R± is 1
2(Ω± Ω+ ∓Ω−), which is
equal to r for R+ and r21 for R−.
(3) This follows, for example, from Drinfeld’s uniqueness of the quantisation of
(g, r) [11] given that the Chevalley involution of g clearly lifts to (Ug[[ℏ]], ∆±, R±).
□
Remark. It follows from (4) of Theorem 3.12 that
R−= R0
KZ · R21
+ · (R0
KZ)−1
(3.5)
