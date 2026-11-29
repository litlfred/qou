---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-036-42-meromorphic-continuation
section_title: "Meromorphic continuation"
section_number: 4.2
pages: 231-243
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
231
The spaces H and the operator P satisfy the black box assumptions
(4.1.1),(4.1.4),(4.1.5) and (4.1.6) with Rn \ B(0, R0) replaced by a half-line
[a, ∞). To check the condition (4.1.12), that is the fact that
(4.1.18)
1l[0,a)(P + i)−1 is a compact operator on H,
we ﬁrst note that on the ﬁrst component of Ha, the operator is
(4.1.19)
1lX0(P + i)−1 = 1lX0(−∆g −1
4 + i)−1ι−1 : H →H2(X0),
and hence it is compact on H ≃L2(X). Denoting by 1lH0a the orthogonal
projection onto H0
a in (4.1.13) and using (4.1.16) we see that
1lH0a(P + i)−1u = {bn(r)}n∈Z∗,
1lH0a u = {an(r)}n∈Z∗,
(−∂2
r + e2rn2 + i)bn(r) = an(r),
n̸ = 0,
r > a.
(4.1.20)
Since ι−1(P + i)−1u ∈H2(X) ⊂H1(X), we see from (4.1.17) that
X
n∈Z∗
Z ∞
a
(|∂rbn(r)|2 + n2e2r|bn(r)|2)dr ≤C∥u∥2
H
But this and an adaptation of the Rellich–Kondrachev criterion (Theorem
B.4, Exercise 4.2) shows that the map
(4.1.21)
u 7−→{bn(r)}n∈Z∗∈H0
a
is compact. That completes the proof of (4.1.18) and shows that P satisﬁes
the assumptions of Deﬁnition 4.1.
The same procedure work for surfaces of the form
X = X0 ∪X1 ∪· · · XN,
∂X0 =
N
G
j=1
∂Xj,
(Xj, g|Xj) ≃([aj, ∞)r × (R/bjZ)θ, dr2 + e−2rdθ2),
(4.1.22)
aj ∈R, bj > 0.
Example 3 shows that HR0 can be a genuinely abstract Hilbert space un-
like the geometrically simple spaces HR0 = L2(B(0, R0)) and HR0(B(0, R0)\
O) in Examples 1 and 2 respectively. We will use Example 3 to illustrate
other interesting facts such as the Fermi Golden Rule.
4.2. MEROMORPHIC CONTINUATION
In this section we will prove that for a black box Hamiltonians, P(h), deﬁned
in §4.1, the resolvent
(P(h) −λ2)−1 : H −→D,
Im λ > 0,
λ2 /∈Spec(P(h)),
232
4. BLACK BOX SCATTERING IN Rn
continues meromorphically as an operator from Hcomp to Dloc. When n is
odd the continuation is to λ ∈C and when n is even to the logarithmic cover
of C:
(4.2.1)
Λ = exp−1(C \ {0}).
Since it does not require much additional work, we temporarily break our
simplifying assumption that n is odd.
To obtain meromorphic continuation the condition (4.1.12) is essential.
Our taking λ2 as the spectral parameter is discussed in §2.1. We recall that
Im λ > 0 corresponds to the spectral parameter λ2 in C \ [0, ∞).
Since the statement about meromorphic continuation is purely func-
tional analytic in nature we consider P = P(1) only. We start with two
lemmas.
LEMMA 4.2 (Compactness with a larger cut-oﬀ). Suppose that P is
a black box Hamiltonian. For R > R0 let 1lB(0,R) be the orthogonal projection
onto HR0 ⊕L2(B(0, R) \ B(0, R0)). Then for λ2 /∈Spec(P), Im λ > 0, the
operators
(4.2.2)
1lB(0,R)(P −λ2)−1,
(P −λ2)−1 1lB(0,R),
R ≥R0,
are compact H →H.
Proof. 1. For R = R0 and the ﬁrst operator in (4.2.2) compactness follows
from (4.1.12) and the resolvent identity:
1lB(0,R0)(P −λ2)−1 = 1lB(0,R0)(P +i)−1 +1lB(0,R0)(P +i)−1(i+λ2)(P −λ2)−1.
(A compact operator composed with a bounded operator gives a compact
operator.)
2. To handle the case of R > R0 we note that the inclusion
H2(B(0, R) \ B(0, R0)) ,→L2(B(0, R) \ B(0, R0)),
is compact. Since (P −λ2)−1 : H →D, (4.1.4) shows that
(1lB(0,R) −1lB(0,R0))(P −λ2)−1 is compact.
Hence the ﬁrst operator in (4.2.2) is compact.
3.
For Im λ > 0 we have Im(−¯λ) > 0.
Hence 1lB(0,R)(P −(−¯λ)2)−1 is
compact. By taking the adjoint we see that the second operator in (4.2.2)
is compact.
□
The next lemma is a version of the free resolvent estimate (3.1.24). For
future reference we formulate it in the semiclassical version:
4.2. MEROMORPHIC CONTINUATION
233
LEMMA 4.3 (Estimates on the resolvent in the physical half plane).
Suppose that P(h) is a semiclassical black box Hamiltonian. Then for k =
0, 1, 2 and τ > 0, we have
(4.2.3)
∥1lRn\B(0,R0)(P(h) −iτ)−1∥H→Hk
h(Rn\B(0,R0)) ≤C⟨τ⟩k/2τ −1,
where ∥u∥2
Hk
h(Ω) := P
|α|≤k ∥(hD)αu∥2
L2(Ω).
Proof. 1. Self-adjointness of P(h) implies that
∥(P(h) −iτ)−1∥H→H = 1
τ .
This and (4.1.1) give (4.2.3) for k = 0. Since
P(h)(P(h) −iτ)−1 = I + iτ(P(h) −iτ)−1
we see that
∥(P(h) −iτ)−1∥H→Dh ≤C ⟨τ⟩
τ ,
where the norm on Dh = D is given by (4.1.8). This and (4.1.4) give (4.2.3)
for k = 2.
2. From the interpolation estimate
∥u∥H1
h(Rn\B(0,R0)) ≤C∥u∥
1
2
L2(Rn\B(0,R0)∥u∥
1
2
H2
h(Rn\B(0,R0),
(see for instance [Ev98, §5.4]) we obtain (4.2.3) for k = 1 from the estimates
for k = 0, 2.
□
We are now ready for the main result of this section. We state it for
h = 1:
THEOREM 4.4 (Meromorphic continuation for black box Hamil-
tonians). Suppose that P is a black box Hamiltonian in the sense of Deﬁ-
nition 4.1. Then
(4.2.4)
R(λ) := (P −λ2)−1 : H →D is meromorphic for Im λ > 0.
In particular, the spectrum of P in (−∞, 0) is discrete.
Moreover, when n is odd, the resolvent in (4.2.4) extends to a meromor-
phic family
(4.2.5)
R(λ) : Hcomp →Dloc,
λ ∈C.
When n is even (4.2.5) holds with C replaced by the logarithmic plane Λ
deﬁned in (4.2.1).
234
4. BLACK BOX SCATTERING IN Rn
Proof. 1. We ﬁrst consider the case of Im λ > 0. We choose χ0 ∈C∞
c (Rn; [0, 1])
with the property that
χ0(x) ≡1 for x ∈B(0, R0 + ε), ε > 0.
We then choose χj ∈C∞
c (Rn; [0, 1]), j = 1, 2, 3 so that
(4.2.6)
χj(x) ≡1 for x ∈supp χj−1,
supp χj ⊂B(0, R),
for some ﬁxed R > R0.
We also choose λ0 with Im λ0 > 0, λ2
0 /∈Spec(P) and deﬁne
Q(λ, λ0) := Q0(λ) + Q1(λ0),
Q0(λ) := (1 −χ0)R0(λ)(1 −χ1),
Q1(λ0) := χ2(P −λ2
0)−1χ1.
(4.2.7)
Here R0(λ) = (−∆−λ2)−1 is the free resolvent – see §3.1.
From (4.1.7) we deduce that P(1 −χ0) = −∆(1 −χ0), and hence
(4.2.8) (P −λ2)Q0(λ) = 1−χ1 +K0(λ), K0(λ) := −[∆, χ0]R0(λ)(1−χ1).
Since Im λ > 0 and supp χ0 ⊂B(0, R), we have
[∆, χ0]R0(λ)(1 −χ1) : L2 →H2(B(0, R) \ B(0, R0)).
We conclude that K0(λ) is a compact operator on H.
The corresponding contribution of Q1(λ0) is
(P −λ2)Q1(λ0) = χ1 + K1(λ, λ0),
K1(λ, λ0) := (λ2
0 −λ2)χ2(P −λ2
0)−1χ1 + [P, χ2](P −λ2
0)−1χ1.
(4.2.9)
Since supp χ2 ⊂B(0, R), compactness of operators (4.2.2) shows that
K1(λ, λ0) : H →H is a compact operator.
We remark that this conclusion is valid for any λ ∈C for n odd and λ ∈Λ
for n even.
2. Putting (4.2.7),(4.2.8) and (4.2.9) together gives
(4.2.10) (P −λ2)Q(λ, λ0) = I + K(λ, λ0), K(λ, λ0) := K0(λ) + K1(λ, λ0),
where Im λ > 0, K(λ, λ0) is a compact operator. By Theorem C.8, (I +
K(λ, λ0))−1 : H →H will form a meromorphic family of operators in Im λ >
0 if we show that that inverse exists for a suitably chosen λ. That will be
achieved after making a suitable choice of λ0.
We choose
(4.2.11)
λ0 = eiπ/4µ,
µ ≫1,
4.2. MEROMORPHIC CONTINUATION
235
so that Lemma 4.3 (applied with h = 1) gives
∥[P, χ2](P −λ2
0)−1χ1∥H→H
≤C∥1lRn\B(0,R0)(P −iµ2)−1∥H→H1(Rn\B(0,R0)) ≤C
µ ≪1,
and
∥[∆, χ0]R0(λ0)(1 −χ1)∥H→H
≤C∥1lRn\B(0,R0)(−∆−iµ2)−1∥H→H1(Rn\B(0,R0)) ≤C
µ ≪1.
Deﬁnitions of K0(λ), K1(λ, λ0) and K(λ, λ0) in (4.2.8),(4.2.9) and (4.2.10)
respectively then give
∥K(λ0, λ0)∥H→H ≤∥K0(λ0)∥H→H + ∥K(λ0, λ0)∥H→H ≪1.
This implies that for our choice of λ0 and for λ = λ0, I+K(λ, λ0) is invertible
on H. Hence, Theorem C.8 implies that
(I + K(λ, λ0))−1 : H →H,
Im λ > 0,
is a meromorphic family of operators. Hence (4.2.10) shows that for Im λ > 0
and λ2 /∈Spec(P),
(4.2.12)
(P −λ2)−1 = Q(λ, λ0)(I + K(λ, λ0))−1.
That provides the meromorphy of the left hand side as an operator H →H
in Im λ > 0. Thus we have proved (4.2.4).
3. We now consider meromorphic extension to the lower half plane and start
with the case of n odd. We will use (4.2.10) with λ0 given by (4.2.11).
For χ3 with the property (4.2.6) and K(λ, λ0) given in (4.2.10) we have
(1 −χ3)K(λ, λ0) = 0.
Hence
I + K(λ, λ0) = (I + K(λ, λ0)(1 −χ3))(I + K(λ, λ0)χ3),
(I + K(λ, λ0)(1 −χ3))−1 = I −K(λ, λ0)(1 −χ3).
(4.2.13)
From (4.2.12) we see that for Im λ > 0 (as meromorphic families of opera-
tors)
(4.2.14) (P −λ2)−1 = Q(λ, λ0)(I + K(λ, λ0)χ3)−1(I −K(λ, λ0)(1 −χ3)).
4. To conclude the proof of (4.2.5) we observe the following facts valid for
n odd:
C ∋λ 7−→K0(λ)χ3,
C ∋λ 7−→K1(λ, λ0)
are meromorphic families of compact operators on H.
236
4. BLACK BOX SCATTERING IN Rn
We note that if n ≥3 then the families are in fact holomorphic – see §3.1.
When n = 1 the only pole is at λ = 0, see §2.2.
In Step 2 of the proof we showed that I + K(λ0, λ0) is invertible on H.
The ﬁrst equation in (4.2.13) gives
(I + K(λ0, λ0)χ3)−1 = (I + K(λ0, λ0))−1(I + K(λ0, λ0)(1 −χ3)).
Consequently Theorem C.8 shows that
(4.2.15)
λ 7→(I + K(λ, λ0)χ3)−1 : H →H
is a meromorphic family of operators on C. We then note that
C ∋λ 7→Q(λ, λ0) is a meromorphic family of operators H →Dloc,
and
λ 7→I −K(λ, λ0)(1 −χ3) : Hcomp →Hcomp ⊂H.
In the last mapping property, the only term which is not bounded on H
comes from K0(λ). But we do have [−∆, χ0]R0(λ)(1−χ1) : Hcomp →Hcomp.
Using (4.2.15) we conclude that
λ 7→R(λ) := Q(λ, λ0)(I + K(λ, λ0)χ3)−1(I −K(λ, λ0)(1 −χ3)),
is a meromorphic family of operators Hcomp →Dloc for λ ∈C. In view
of (4.2.14) this gives the meromorphic extension of (P −λ2)−1, Im λ > 0,
acting between these spaces.
5. For n even we use the fact that for the logarithmic plane Λ,
Λ ∋λ →R0(λ) : L2
comp(Rn) →H2
loc(Rn),
is a holomorphic family of operators. Hence all the statement in steps 3 and
4 of the proof hold if C is replaced by Λ and lead to the construction of the
meromorphic extension R(λ) : Hcomp →Dloc, λ ∈Λ.
□
As an immediate consequence of Theorem 4.4 we have a general result
about spectra of black box Hamiltonians:
THEOREM 4.5 (Spectrum of black box Hamiltonians). Let P sat-
isfy the assumptions of Theorem 4.4 and let n be odd. Then
Spec(P) = Speccont(P) ∪Specpp(P),
Speccont(P) = [0, ∞),
Specpp(P) = {zj}N+
j=N−,
zj ≤zj+1,
(4.2.16)
where N± can take values ±∞, the multiplicities are ﬁnite, and the set
{zj}N+
j=N−is discrete.
4.2. MEROMORPHIC CONTINUATION
237
REMARK. The theorem is also valid for n even but a more detailed anal-
ysis is needed near 0 – see Vodev [Vo94a],[Vo94b].
EXAMPLES. 1. Potential scattering. For P(h) = −h2∆+ V , V ∈
L∞
comp(Rn) we obtain meromorphic extensions of (P(h)−λ2)−1 : L2
comp(Rn) →
H2
loc(Rn) to λ ∈C for n odd and to λ ∈Λ for n even. The proof of Theorem
4.4 is a generalization of the proofs of Theorems 2.2 and 3.8.
2. Obstacle scattering. Denote by −∆O the Dirichlet realization of −∆
on Rn \ O – see Example 2 in §4.2. Then Theorem 4.4 shows that
(−∆O −λ2)−1 : L2(Rn \ O) →H2(Rn \ O) ∩H1
0(Rn \ O),
continues meromorphically to C when n is odd, and to Λ when n is even.
One can formulate this result in terms of Green’s function of −∆O. For
Im λ > 0 we consider the Schwartz kernel G(λ, x, y) deﬁned by
(−∆O −λ2)−1f(x) =
Z
Ω
G(λ, x, y)f(y)dy,
f ∈C∞
c (Ω),
Ω:= Rn \ O,
where by local elliptic theory (see for instance [TaI, §5.11])
G(λ, x, y) ∈C(Ωx, L1
loc(Ω)),
G(λ, x, y) = G(λ, y, x),
G(λ, x, y) ∈C∞(Ω× Ω\ ∆(Ω)),
∆(Ω) := {(x, x) : x ∈Ω}.
(4.2.17)
Theorem 4.4 shows that for ﬁxed x̸ = y the function λ 7→G(λ, x, y) extends
to a meromorphic function on C or Λ depending on n being odd or even.
There are no poles for Im λ > 0. Since for ﬁxed y, u(x) := G(λ, x, y) −
G(−λ, x, y) solves the equation (−∆O −λ2)u = 0, it follows that u ∈C∞(Ω)
and that the properties (4.2.17) hold for all λ.
In the case of obstactle scattering a direct approach to meromorphic
continuation can be given using boundary layer potentials –see [TaII, §9.7].
3. Scattering on ﬁnite volume surfaces.
Let (X, g) be a Riemann-
ian surface with ﬁnitely many cusps – see Example 3 in §4.1 and (4.1.22).
Theorem 4.4 shows that the resolvent of the Laplacian
(−∆g −1
4 −λ2)−1 : L2(X) →H2(X),
Im λ > 0,
continues meromorphically to C as an operator L2
comp(X) →H2
loc(X). (Strictly
speaking we should use for R0(λ) the resolvent for, say, Dirichlet realization
of −∂2
s on [a −1, ∞) – the straightforward modiﬁcations are left to the
reader.)
Since −∆g ≥0, Theorem 4.5 show that there are only ﬁnitely
many eigenvalues of −∆g in [0, 1
4] and hence
Speccont(−∆g) = [1
4, ∞),
Specpp(−∆g) = {Ej}N
j=0 ∪{zj}M
j=1,
238
4. BLACK BOX SCATTERING IN Rn
0 = E0 < E1 ≤· · · ≤EN ≤1
4,
1
4 < z1 ≤z2 ≤· · · ,
and M can take the value +∞(inﬁnitely many eigenvalues embedded in the
continuous spectrum) or 0 (no embedded eigenvalues). A famous example
for which M = +∞is given by the modular surface X = SL2(Z)\SL2(R) –
see [LP76]. As we will see for a generic metric g, M = 0.
The signiﬁcance of the poles of the continuation of (−∆g −1
4 −λ2)−1 :
L2
comp(X) →H2
loc(X) will be discussed in §4.4 when we deﬁne distorted
plane waves and the scattering matrix.
DEFINITION 4.6 (Resonances for black box Hamiltonians). Let
P be a black box Hamiltonian (P = P(h) or is independent of h). Then
λ ∈C for n odd and λ ∈Λ (the logarithmic plane (4.2.1)) for n even is a
resonance of P if λ is a poles of the meromophic extension of (P −λ2)−1
given in Theorem 4.4. The multiplicity of a pole at λ is deﬁned as
(4.2.18)
mR(λ) := rank
I
λ
R(ζ)dζ,
where the integral is over a circle containing no other pole of R(ζ) than λ.
The set of resonances will be denoted by Res(P).
REMARKS. 1. The convention of meromorphically extending (P −λ2)−1,
that is taking λ2 as a spectral parameter, is useful when global extensions
are considered and is motivated by the wave equation – see 2.1. Sometimes,
especially when considering problems motivated by quantum mechanics and
the Schr¨odinger equation, it is more convenient to use z = λ2 as spectral
parameter. Away from 0 the two conventions are clearly equivalent. When
confusion is unlikely we will sometimes write Res(P) for the image of the
set of resonances under the map λ 7→z = λ2. As we will see in Theorem 4.7
λ̸ = 0 =⇒mR(λ) = rank
I
λ
R(ζ)2ζdζ,
so the multiplicities agree when consider R as a function of λ or λ2.
We remark that the diﬀerent conventions are unavoidable in a subject
touching diﬀerent disciplines – see §1.1.
2. Self-adjointness of PV shows that for Im λ = −Im ¯λ > 0, (PV −λ2)−1 =
(PV −(−¯λ)2)−1. Hence by meromorphic continuation,
(4.2.19)
R(λ) = R(−¯λ)∗,
mR(λ) = mR(−¯λ).
The next result describes the structure of the singular part of the resol-
vent.
4.2. MEROMORPHIC CONTINUATION
239
THEOREM 4.7 (Singular part of RV (λ) for black box Hamiltoni-
ans). In the notation of the deﬁnition above suppose that mR(λ) > 0, λ̸ = 0.
Then there exists Mλ ≤mR(λ) such that
(4.2.20)
R(ζ) = −
Mλ
X
k=1
(P −λ2)k−1
(ζ2 −λ2)k Πλ + A(ζ, λ) ,
where ζ 7→A(ζ, λ) is holomorphic near λ,
(4.2.21)
Πλ := −1
2πi
I
λ
R(ζ) 2ζdζ ,
(P −λ2)MλΠλ = 0,
and
(4.2.22)
mR(λ) = rank Πλ := dim Πλ(Hcomp).
In addition for any χ ∈C∞
c (Rn), χ ≡1 in a neighbourhood of B(0, R0),
we have
(4.2.23)
mR(λ) = rank
I
λ
R(ζ)χ 2ζdζ,
where the integral is over a circle containing no other pole of R(ζ) than λ.
Proof. 1. The ﬁrst two statements (4.2.20) and (4.2.21) follow from steps 1
and 2 of the proof of Theorem 2.5. These can be read without referring to
the material of Chapter 2 so we do not reproduce them here.
2. We now prove (4.2.22). The operator Πλ has ﬁnite rank and hence, for
any k ∈N,
(4.2.24)
Πλ(Hcomp) = Πλ(Dk
comp).
(See the comment after (4.1.11).) If the rank of Πλ is Nλ then there exist
Vλ ⊂DNλ
comp,
Wλ ⊂DNλ,
dim Vλ = dim Wλ = Nλ,
Wλ = Πλ(Hcomp) = Πλ(Vλ),
(P −λ2) : Wλ →Wλ.
We then put
Bλ := (Πλ|Vλ)−1(P −λ2)Πλ,
Bλ : Hcomp →Vλ,
and note that in the notation of (4.2.21)
BMλ
λ
= 0.
The residue theorem and (4.2.20) give
1
2πi
I
λ
R(ζ)dζ = Πλ
 Mλ
X
k=1
(−1)k−1 (2k −2)!
(k −1)! (2λ)−2k+1Bk−1
λ
!
= 1
2λΠλ(IVλ + Nλ),
(4.2.25)
240
4. BLACK BOX SCATTERING IN Rn
Nλ : Hcomp →Vλ,
NMλ
λ
= 0.
Since IVλ + Nλ : Vλ →Vλ is invertible (for instance by a ﬁnite Neumann
series) it follows that
dim
 1
2πi
I
λ
R(ζ)dζ

(Hcomp) ≥dim Πλ(Vλ)
= dim Πλ(Hcomp) = rank Πλ.
The opposite inequality is clear from (4.2.25). The two give (4.2.22).
3. To obtain (4.2.23) we will use the proof of Theorem 4.4. In the notation
of (4.2.10) we put Q(ζ) := Q(ζ, λ0) and K(ζ) := K(ζ, λ0) (since λ0 is ﬁxed
in (4.2.11)). That gives
R(ζ) = Q(ζ) −R(ζ)K(ζ).
For χ ∈C∞
c (Rn, [0, 1]), χ ≡1 in a neighbourhood of B(0, R0), we can choose
χj, j = 0, 1, 2 in the deﬁnition of K – see (4.2.8), (4.2.9) and (4.2.10) – so
that χK(ζ) = K(ζ). Hence
R(ζ) = Q(ζ) −R(ζ)χK(ζ).
We now use the holomorphy of ζ 7→Q(ζ) to write
1
2πi
I
λ
R(ζ)2ζdζ = −1
2πi
I
λ
R(ζ)χK(ζ)2ζdζ
= Πλχ
 
1
2πi
Mλ
X
k=1
I
λ
(P −λ2)k−1K(ζ)2ζ
(ζ2 −λ2)k
dζ
!
= ΠλχK2(λ) =
 1
2πi
I
λ
R(ζ)χ 2ζdζ

K2(λ),
where
K2(λ) := −1
2πi
Mλ
X
k=1
I
λ
(P −λ2)k−1K(ζ)2ζ
(ζ2 −λ2)k
dζ.
Since ∂ℓ
λK(λ) : Hcomp →Hcomp, the residue calculus implies that
K2(λ) : Hcomp →Hcomp.
Using (4.2.22) it follows that
mR(λ) ≤dim
I
λ
R(ζ)χ 2ζdζ

(Hcomp)
≤dim
I
λ
R(ζ) 2ζdζ

(Hcomp) = mR(λ),
completing the proof of (4.2.23).
□
4.2. MEROMORPHIC CONTINUATION
241
DEFINITION 4.8 (Resonant states). Let λ̸ = 0 be a resonance of P and
let Πλ be given by (4.2.21). Then, in the notation of (4.2.20), an element
of Dloc
u ∈Πλ(Hcomp),
(P −λ2)u = 0,
is called a resonant state. Also,
v ∈Πλ(Hcomp)
is call a generalized resonant state.
We note that in the notation of (4.2.20) (P −λ2)Mλv = 0.
THEOREM 4.9 (Characterization of resonant states). A vector u ∈
Dloc is a resonant state corresponding to λ ∈C\{0} if and only if (P−λ2)u =
0 and there exist g ∈L2
comp(Rn) and R > 0 such that
(4.2.26)
u|Rn\B(0,R) = R0(λ)g|Rn\B(0,R).
INTERPRETATION. The theorem provides a stationary characteriza-
tion of resonant states as outgoing functions. A dynamical interpretation of
the outgoing property (4.2.26) in the spirit of Lax–Phillips [LP68] is given
as follows. Suppose that
(4.2.27)
u0 := R0(λ)f, f ∈D′(R3),
supp f ∈B(0, R),
λ ∈C,
and that u(t, x) ∈C(R; D′(Rn), n ≥3, odd satisﬁes
(4.2.28)
□u(x, t) = 0,
(t, x) ∈R × Rn,
u(0, x) = u0(x),
∂tu(0, x) = −iλ0u0(x),
x ∈Rn \ B(0, R),
Then
(4.2.29)
supp u ⊂{(t, x) : t < |x| + R}.
This means that outgoing initial data in the sense of (4.2.26) gives outgoing
solutions of the free wave equation in the sense of (4.2.29) – see Exercise 4.3
for an outline of the proof.
Proof of Theorem 4.9. 1.
Suppose that χ1 ∈C∞
c (Rn) is equal to 1 in
B(0, R0) and χ ∈C∞
c (Rn) is equal to 1 on supp χ1. Then for Im ζ > 0,
(−∆−ζ2)(1 −χ)R(ζ)χ1 = (P −ζ2)(1 −χ)R(ζ)χ1
= (1 −χ)χ1 −[P, χ]R(ζ)χ1
= −[P, χ]R(ζ)χ1.
This implies that for Im ζ > 0
(4.2.30)
R0(ζ)[P, χ]R(ζ)χ1 = −(1 −χ)R(ζ)χ1.
By analytic continuation (4.2.30) holds for ζ ∈C.
242
4. BLACK BOX SCATTERING IN Rn
2. Using (4.2.21) we have from (4.2.30)
(1 −χ)Πλχ1 =
1
2πi
I
λ
R0(ζ)[P, χ]R(ζ)χ12ζdζ
=
1
2πi
I
λ
Mλ
X
j=1
R0(ζ)
(ζ2 −λ2)j 2ζdζ [P, χ](P −λ2)j−1Πλχ1
=
Mλ
X
j=1
Tj(λ) [P, χ](P −λ2)j−1Πλχ1,
(4.2.31)
where
Tj(λ) :=
1
(j −1)!((2ζ)−1∂ζ)j−1R0(ζ)|ζ=λ,
T1(λ) = R0(λ).
3. Now suppose that u = Πλv, v ∈Hcomp, is a resonant state. Choose χ
and χ1 in Step 1 so that χ1v = v. Since (P −λ2)j−1u = 0 for j > 1, (4.2.31)
gives
(1 −χ)u = (1 −χ)Πλv = (1 −χ)Πλχ1v = T1(λ)[P, χ]Πλχ1v.
Since T1(λ) = R0(λ) we obtain (4.2.26) with g := [P, χ]Πλv.
4. We now assume that
u|Rn\B(0,R) = (R0(λ)g)|Rn\B(0,R) for some g ∈L2
comp,
and that (P −λ2)u = 0. By applying −∆−λ2 to both sides we see that
supp g ⊂B(0, R).
We have R(ζ)(P −ζ2)χ = χ, again by meromorphic continuation. Hence,
using (P −λ2)u = 0,
χu = R(ζ)(P −λ2 + λ2 −ζ2)χu
= R(ζ)[−∆, χ]u + (λ2 −ζ2)R(ζ)χu.
(4.2.32)
To analyse (1 −χ)u we note that by reversing the roles of P and −∆in the
derivation of (4.2.30) we obtain
R(ζ)[∆, χ]R0(ζ)χ1 = (1 −χ)R0(ζ)χ1.
In particular by choosing χ1 = 1 on a neighbourhood of B(0, R) we see that
R(ζ)[∆, χ]R0(ζ)g = (1 −χ)R0(ζ)g.
Hence,
(1 −χ)R0(ζ)g = R(ζ)[∆, χ]R0(ζ)g
= R(ζ)[∆, χ] (R0(λ)g + R0(ζ)g −R0(λ)g)
= R(ζ)[∆, χ]u + R(ζ)[∆, χ] (R0(ζ)g −R0(λ)) g.
(4.2.33)
