---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-029-311-scattering-asymptotics
section_title: "Scattering asymptotics"
section_number: 3.11
pages: 197-215
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
197
Combining this with (3.10.20) gives (3.10.19).
6. Returning to (3.10.18) we see that (3.10.19) and (3.10.11) give
1
2πi
Z rj
−rj
bϕ+(λ)∂λ(log det S(λ))dλ =
X
Im µ<0
|µ|<rj
mR(µ)bϕ+(µ) −
X
Im µ>0
|µ|<rj
mR(µ)bϕ+(−µ) + o(1)rj→∞.
This proves (3.10.16) which, as explained in Step 1 gives (3.10.2).
□
REMARK. The proof of Theorem 3.53 relies only on the upper bound
on the counting function for resonances and the factorization of det S(λ) in
Theorem 3.54. We did not use any speciﬁc results about the distribution of
resonances.
3.11. SCATTERING ASYMPTOTICS
Our next result about the scattering matrix concern asymptotics of the
scattering phase, log det S(λ)/2πi.
As explained after Theorem 2.19 the
scattering phase, also known as the scattering winding number, is the ana-
logue of the counting function for eigenvalues of a Schr¨odinger operator on a
bounded domain. It is of intrinsic interest but it will also play an important
role in establishing existence of inﬁnitely many resonances – see §3.12.
The proof consists of a number of steps, each of independent interest
and each useful in other situations. We ﬁrst describe the structure of the
scattering amplitude as λ →∞.
That is done by viewing the resolvent
dynamically and relating it to the Schr¨odinger propagator. We then prove
that the scattering phase has an expansion as λ →∞. Using heat trace
asymptotics we then compute leading coeﬃcients of that expansions.
In this section we for the ﬁrst time in the book use microlocal/semiclassical
methods – we will refer to Appendix E for what is needed but will assume
familiarity with basic notation for classes of pseudodiﬀerential operators and
symbols (see §E.1).
3.11.1. Semiclassical structure of the scattering matrix. The semi-
classical parameter h, in the notation of Appendix E is h := 1/λ.
The
semiclassical Hamiltonian is
P := h2PV = −h2∆+ h2V,
V ∈C∞
c (Rn; R).
The potential term, h2V , is a very weak perturbation of the free Hamiltonian
−h2∆. That is in contrast to the examples considered in §2.8 and to the
theory presented in Part 3 of this book.
198
3. SCATTERING ASYMPTOTICS
THEOREM 3.57 (Scattering amplitude as a pseudodiﬀerential op-
erator). Suppose that V ∈C∞
c (Rn, C). Let A(λ) be as in Theorem 3.41.
Then
Ah(E) := A(
√
E/h) : L2(Sn−1) →L2(Sn−1),
E > 1.
is a family of semiclassical pseudodiﬀerential operators depending smoothly
on E,
∂k
EAh(E) ∈hΨcomp
h
(Sn−1),
k = 0, 1 · · · .
Moreover,
(3.11.1)
σh(h−1Ah(E))(θ, ξ) = 1
2iE−1/2
Z
R
V (−ξ/
√
E + sθ) ds,
where ξ ∈{η ∈Rn : ⟨η, θ⟩= 0} = TθSn−1 ⊂Rn, and T ∗Sn−1 is identiﬁed
with TθSn−1 using the standard metric on the sphere.
The ﬁrst step of the proof is yet another formula for the scattering
matrix, similar to that in Theorem 3.44:
THEOREM 3.58 (Description of the scattering matrix). Let PV , ρ,
and Eρ(λ) be as in Theorem 3.41. Take χ ∈C∞
c (Rn) such that χ = 1 near
supp V and ρ = 1 near supp χ. Then
(3.11.2)
A(λ) = cnλn−2Eρ(λ)[∆, χ]RV (λ)V Eρ(¯λ)∗,
cn = (2π)1−n/2i.
Proof. Recall that the operator A(λ) is given by
A(λ)f(θ) =
Z
Sn−1 b(λ, θ, −ω)f(ω) dω,
with b(λ, θ, ω) deﬁned in (3.7.3). The function u in that deﬁnition is given
by
u(x, λ, −ω) = −RV (λ)(V eiλ⟨•,ω⟩) = −RV (λ)V Eρ(¯λ)∗δω.
We have (−∆−λ2)u = (PV −λ2)u = 0 on supp(1 −χ) and thus
(−∆−λ2)(1 −χ(x))u(x, λ, −ω) = [∆, χ]u(x, λ, −ω).
The function (1 −χ)u is outgoing and Theorem 3.37 shows that
(1 −χ(x))u(x, λ, −ω) = −R0(λ)[∆, χ]RV (λ)V Eρ(¯λ)∗δω(x).
The formula (3.11.2) follows from Theorem 3.5.
□
We now analyse the expression (3.11.2) for λ =
√
E/h, where E > 0
varies in a ﬁxed compact set, say E ∈[1, 2], and h →0. The operators [∆, χ]
and multiplication by V (denoted by V ) are diﬀerential and Eρ(λ), Eρ(λ)∗
have an explicit oscillatory integral form.
3.11. SCATTERING ASYMPTOTICS
199
Therefore the only component of (3.11.2) which needs to be understood
further is the resolvent RV (λ). We rewrite in the semiclassical form:
Rh(E) := h−2RV (
√
E/h),
E ∈[1, 2].
We start with the following microlocalization statement about the free re-
solvent away from the diagonal:
LEMMA 3.59. For ﬁxed E > 0, the free semiclassical resolvent
R0,h(E) := h−2R0(
√
E/h),
satisﬁes
(3.11.3)
WF′
h(R0,h(E)) ∩(T ∗Rn)2 ∩{x̸ = y}
⊂{(x, ξ, x + tξ, ξ) : |ξ|2 = E, t ≥0}.
Proof. 1. Let χδ ∈C∞(R2n) satisfy
χδ(x, y) =
 0
|x −y| < δ,
1
|x −y| > 2δ.
If R0,h(E, x, y) is the Schwartz kernel of R0,h(E) it is enough to show that
(3.11.4)
WFh(χδR0,h) ⊂{(x, x + tξ, ξ, −ξ) : |ξ|2 = E, t ≥0, x ∈Rn}.
(See §E.2 for a review of wave front sets.)
2. Theorem 3.3 shows that the smooth function (χδR0,h(E))(x, y) can
be written as
h−n+1
2 e
i
hϕ(x,y)aδ(x, y, h),
where ϕ(x, y) =
√
E|x −y| and ∂α
x,yaδ = Oα,δ(1). Its wave front set is then
given by the standard formula (see for instance [Zw12, Example (iii), §8.4]):
{(x, y, ∂xϕ(x, y), ∂yϕ(x, y), (x, y) ∈supp aδ}.
But that gives (3.11.4) and hence (3.11.3).
□
We now write Rh(E) using the semiclassical Schr¨odinger propagator,
exp(−itP/h),
P = h2PV .
This is motivated by the following formula valid for Im E > 0
(3.11.5)
Rh(E) = i
h
Z ∞
0
eitE/he−itP/h dt.
The integral (3.11.5) converges as an operator L2 →L2 since e−itP/h is
unitary and eitE/h is exponentially decaying for Im E > 0 as t →+∞.
Hence (3.11.5) follows from the spectral theorem.
200
3. SCATTERING ASYMPTOTICS
This is no longer true when E ∈R, however we have a microlocal ap-
proximation statement given in the next theorem. It relies strongly on a
translation of the estimate (2.3.5) to the semiclassical setting: for k = 0, 1, 2,
(3.11.6)
∥ρRh(E)ρ∥L2→Hk
h ≤Ck/h,
E ∈[1, 2].
We call this a non-trapping resolvent estimate – more general versions for
more complicated operators will be studied in Chapter 6, see Theorems 6.10,
6.16 and 6.22.
LEMMA 3.60 (Parametrix for Rh(E)). Assume that B ∈Ψcomp(Rn), χ ∈
C∞
c (Rn), and V are all supported in {|x| < R} and that
WFh(B) ⊂{1/2 ≤|ξ| ≤2}.
Then for T ≥8R,
(3.11.7)
χRh(E)B = i
h
Z T
0
χeitE/he−itP/hB dt + O(h∞)D′→C∞
c .
Proof. 1. Consider an h-tempered family f = f(h) ∈D′(Rn) (see §E.2.3)
and deﬁne a family v = v(h) by
v :=

Rh(E)B −i
h
Z T
0
χ1eitE/he−itP/hB dt

f ∈D′(Rn).
Here χ1 ∈C∞
c (Rn) is a cutoﬀsuch that χ1 = 1 on B(0, R+10T). Note that
by the nontrapping estimate (3.11.6), v is also h-tempered. We calculate
g := (P −E)v
= Bf + χ1
Z T
0
∂t(eitE/he−itP/h)Bf dt −i
h
Z T
0
eitE/h[P, χ1]e−itP/hBf dt
= χ1eiTE/he−iTP/hBf −i
h
Z T
0
eitE/h[P, χ1]e−itP/hBf dt ∈C∞
c (Rn).
From [Zw12, Theorem 12.5] we have
(3.11.8)
WFh(e−itP/hBf) ⊂{(x + 2tξ, ξ) : |x| ≤R, |ξ| ∈[1/2, 2]}.
Then WFh(e−itP/hBf) ∩supp(1 −χ1) = ∅for t ∈[0, T]. Therefore,
[P, χ1]e−itP/hBf = O(h∞)C∞
c .
Putting t = T ≥8R in (3.11.8) we see that (x, ξ) ∈WFh(g) implies that
x = y + 2Rξ, |y| ≤R and hence
⟨x, ξ⟩= T|ξ|2 + ⟨y, ξ⟩≥T/4 −2R ≥0.
In other words,
(3.11.9)
WFh(g) ⊂{(x, ξ) : |x| ≥R, ⟨x, ξ⟩≥0, |ξ| ∈[1/2, 2]}.
3.11. SCATTERING ASYMPTOTICS
201
2. We next claim that
(3.11.10)
v = R0,h(E)g + O(h∞)C∞.
Indeed, both v and R0,h(E)g are outgoing, therefore by Theorem 3.37
v −R0,h(E)g = Rh(E)(P −E)(v −R0,h(E)g)
= −Rh(E)(h2V R0,h(E)g).
From (3.11.3) and (3.11.9), we obtain that
(3.11.11)
WFh(R0,h(E)g) ∩{|x| < R} = ∅.
Thus V R0,h(E)g = O(h∞)C∞
c
and (3.11.10) follows from (3.11.6).
3. Finally, by (3.11.11), we have χR0,h(E)g = O(h∞)C∞
c , therefore χv =
O(h∞)C∞
c . Since this is true for any h-tempered family f(h), (3.11.7) fol-
lows.
□
To write an oscillatory integral expression for Rh(E) and thus for Ah(E),
we need to write such an expression for e−itP/h:
THEOREM 3.61 (Parametrix for the Schr¨odinger propagator).
Suppose that V ∈C∞
c (Rn; C) and B ∈Ψcomp
h
(Rn). Then for |t| ≤T,
(3.11.12)
exp(−itP/h)B = exp(−ithPV )B = UB(t) + OT (h∞)S ′→C∞,
where for f ∈C∞
c (Rn),
UB(t)f(x) :=
1
(2πh)n
Z
R2n e
i
h⟨x−y,ξ⟩−i
ht|ξ|2b(t, x, ξ, h)f(y)dydξ,
b(t, x, ξ, h) ∼
∞
X
j=0
hjbj(t, x, ξ),
b0(t, x, ξ) = σh(B)(x −2tξ, ξ).
(3.11.13)
Proof. The proof follows the WKB construction – see [Zw12, §10.2] – much
simpliﬁed due to the fact that the ﬂow is explicit and linear.
1. We are looking for b(t, x, ξ, h) solving the following equation asymptoti-
cally in h:
(hDt −h2∆+ h2V )

e
i
h⟨x,ξ⟩−i
ht|ξ|2b(t, x, ξ, h)

= 0,
b(0, x, ξ, h) = b(x, ξ),
B = b(x, hD).
(3.11.14)
We will solve for b as an asymptotic expansion,
b(t, x, ξ, h) ∼
X
j=0
hjbj(t, x, ξ),
b0(0, x, ξ) = b(x, ξ),
bj(0, x, ξ) = 0.
Since
e−i
h⟨x,ξ⟩+ i
ht|ξ|2(hDt −h2∆)e
i
h⟨x,ξ⟩−i
ht|ξ|2 = h
i (∂t + 2⟨ξ, ∂x⟩) −h2∆,
202
3. SCATTERING ASYMPTOTICS
we have the following set of equations for the terms in the expansion (b−1 ≡
0):
(∂t + 2⟨ξ, ∂x⟩)bj(t, x, ξ) = −i(−∆x + V (x))bj−1(t, x, ξ).
These are solved by
b0(t, x, ξ) = b(x −2tξ, ξ)
bj(t, x, ξ) = 1
i
Z t
0
(−∆x + V (x −2sξ))bj−1(s, x −2sξ, ξ)ds,
j ≥1.
.
Since b is compactly supported in (x, ξ) so are bj’s (with the size of the
support depending on t) which shows that UB(t) : S ′(Rn) →S (Rn) – see
[Zw12, Theorem 4.1].
2.
It remains to justify the estimate on the remainder in (3.11.13) and
for that we will use Duhamel’s formula and the mapping properties of
exp(−itP/h) – see [Zw12, §10.1]. We have shown so far that
(ih∂t −P)UB(t) = r(t) ∈OT (h∞)S ′→S ,
UB(0) = B.
Hence, by Duhamel’s formula,
e−itP/hB −UB(t) = −i
h
Z t
0
e−i(t−s)P/hr(s)ds.
Using [Zw12, (10.1.10)] with m(x, ξ) = 1 + |ξ|2 we see that e−i(t−s)P/h :
Hk
h →Hk
h for all k which implies that e−i(t−s)P/hr(s) = O(h∞)S ′→HN
for all N.
Inserting this into (4.6.15) shows that e−itP/hB −UB(t) =
OT (h∞)S ′→C∞as claimed.
□
Proof of Theorem 3.57. 1. To simplify notation we assume that E = 1 and
drop E from all the formulas. Since Ah(E) = Ah/
√
E(1) that is justiﬁed if
E ∈K ⋐(0, ∞).
By (3.11.2), we write
Ah := Ah(1) = 1
2i(2π)1−nh4−nEh[∆, χ]RhV E ∗
h ,
Rh := Rh(1).
where (with dω denoting the measure on Sn−1 induced from Rn)
E ∗
h f(x) :=
Z
Sn−1 e
i
h⟨x,ω⟩f(ω) dω.
As in the proof of (3.11.3) we see that
WF′
h(E ∗
h ) ⊂{(x, ω; ω, x −⟨x, ω⟩ω)} ⊂T ∗Rn × T ∗Sn−1,
where we identiﬁed T ∗
θ Sn−1 with TθSn−1 ⊂TθRn, θ ∈Sn−1 ⊂Rn.
3.11. SCATTERING ASYMPTOTICS
203
Take B ∈Ψcomp
h
(Rn) such that
(3.11.15)
B = 1
microlocally on {x ∈supp V, |ξ| ∈[2/3, 3/2]};
WFh(B) ⊂{|x| < R, |ξ| ∈[1/2, 2]}.
This and the estimate of the wave front set of E ∗
h imply that
V E ∗
h = BV E ∗
h + O(h∞)D′(Sn−1)→C∞
c (Rn).
Therefore, by Lemma 3.60, for ﬁxed large T > 0,
(3.11.16)
Ah(E) = πh3−n
(2π)n Eh[∆, χ]
Z T
0
eit/he−itP/hBV E ∗
h dt
+ O(h∞)D′(Sn−1)→C∞(Sn−1).
2. We may replace e−itP/hB in (3.11.16) by UB(t) from Theorem 3.61. Also,
we may replace the integral from 0 to T in (3.11.16) by the integral against
a function ψ(t) ∈C∞
c (0, T) such that ψ = 1 on [δ, T −δ] for δ small enough.
(The supports of [∆, χ] and V are disjoint and we can use propagation
result [Zw12, Theorem 12.5].) Applying the diﬀerential operator [∆, χ] to
the formula (3.11.13) we ﬁnd
[∆, χ]UB(t)f(x) = 2i
h (2πh)−n
Z
R2n e
i
h(⟨x−y,ξ⟩−t|ξ|2)˜b(t, x, ξ, h)f(y) dydξ,
˜b(t, x, ξ, h) ∼
∞
X
j=0
hj˜bj(t, x, ξ),
˜b0(t, x, ξ) = ⟨ξ, dχ(x)⟩b0(t, x, ξ).
We thus obtain the following integral formula, valid modulo an O(h∞)D′→C∞
remainder:
Ahg(θ) ≡
ih
(2πh)2n−1
Z
R3n+1×Sn−1
e
i
hΦ˜ag(ω) dt dx dy dξ dω,
Φ(t, x, y, ξ, ω, θ) = ⟨x −y, ξ⟩+ t(1 −|ξ|2) + (⟨y, ω⟩−⟨x, θ⟩),
˜a ∼
∞
X
j=0
hj˜aj,
˜a0(t, x, y, ξ) = ψ(t)V (y)⟨ξ, dχ(x)⟩σh(B)(x −2tξ, ξ).
(3.11.17)
The support of the symbol ˜a(t, x, y, ξ, h) is contained in
{t ∈(0, T), y ∈supp V, x ∈supp χ, |ξ| ∈[1/2, 2]}.
Moreover, we note for future reference that for |ξ|2 = 1 ∈[1, 2], it follows
from (3.11.15) that
(3.11.18)
˜a0(t, x, x −2tξ, ξ) = 1lR+(t)V (x −2tξ)⟨ξ, dχ(x)⟩.
204
3. SCATTERING ASYMPTOTICS
3.
We now use the integral formula for Ah(E) to show that it is an h-
pseudodiﬀerential operator. We refer to §E.1.7 for the deﬁnition of a pseu-
dodiﬀerential operator on a manifold (Sn−1 in our case).
First we note that if θ̸ = ω then |ξ −θ|2 + |ξ −ω|2 ≥1
2|θ −ω|2 > 0 and
−h2(|ξ −θ|2 + |ξ −ω|2)−1(∆x + ∆y)e
i
hΦ = e
i
hΦ.
Hence, repeated integration by parts in x, y in the integral in (3.11.17) show
that for χ′, χ′′ ∈C∞(Sn−1) and supp χ′ ∩supp χ′′ = ∅, we have χ′Aχ′′ =
O(h∞)D′→C∞.
It then remains to show that for χ′ supported in a small coordinate
neighbourhood, χ′Ahχ′ is a classical pseudodiﬀerential operator. Without
loss of generality, we consider the coordinate neighbourhood {θn > 0} with
the coordinate θ′, where θ = (θ′,
p
1 −|θ′|2). For χ′ supported in this neigh-
bourhood, the symbol of χ′Ahχ′ is given by oscillatory testing:
aχ′(θ′, η) := e−i
h⟨θ′,η⟩χ′(θ′)(Ahχ′)(e
i
h⟨•,η⟩)(θ′),
θ′, η ∈Rn−1.
We need to calculate a(θ′, η) and show that it is indeed a classical symbol.
Then χ′Ahχ′ = aχ′(θ′, hD′
θ, h) (note that we are using here the standard
quantization (E.1.18) and not the Weyl quantization).
4. Using the oscillatory integral expression for Ah, we write
aχ′(θ′, η) = (2π)1−2nih2−2n
Z
R4n e
i
h(Φ(t,x,y,ξ,ω,θ)+⟨ω′−θ′,η⟩)
χ′(ω′)χ′(θ′)˜a(t, x, y, ξ)
p
1 −|ω′|2
dt dx dy dξ dω′.
The phase in the integral is
⟨x −y, ξ⟩+ ⟨ω′ −θ′, η⟩+ t(1 −|ξ|2) + (⟨y, ω⟩−⟨x, θ⟩).
The critical points in (y, ξ) are given by ξ = ω, y = x −2tξ and the critical
Hessian has determinant 1 and signature 0. Hence, the stationary phase
method (see Proposition E.7) in the (y, ξ) variables gives (with x = (x′, xn),
x′ ∈Rn−1)
aχ′(θ′, η) = (2π)1−nih2−n
Z
R2n e
i
hΦ♯a♯dtdxdω′,
Φ♯(t, x, ω′, θ′) = ⟨ω′ −θ′, η⟩+ ⟨x′, ω′ −θ′⟩+ xn
p
1 −|ω′|2 −
p
1 −|θ′|2

,
a♯(t, x, ω′, θ′) ∼
∞
X
j=0
hja♯
j(t, x, ω′, θ′),
a♯
0(t, x, ω′, θ′) = χ′(ω′)χ′(θ′)˜a0(t, x, x −2tω, ω)
p
1 −|ω′|2
.
3.11. SCATTERING ASYMPTOTICS
205
We next apply the stationary phase method in the (x′, ω′) variables: the
critical points are given by ω′ = θ′ and x′ = −η and the Hessian has deter-
minant 1 and signature 0. Hence,
aχ′(θ′, η) = ih
Z
R2 a♭dtdxn,
a♭∼
∞
X
j=0
hja♭
j,
where a♭
0(t, xn, θ′, η) =
θ−1
n χ′(θ′)2˜a0
 t, −η + xnθ′/θn, xn, −η + xnθ′/θn −2tθ′, xn −2tθn, θ

,
with ˜a0 given in (3.11.17). Note that a♭is compactly supported, as follows
from the support condition on ˜a. Integrating in t, xn, we see that h−1aχ′ is
a compactly supported classical symbol and thus Ah ∈hΨcomp(Sn).
5. It remains to calculate the principal symbol of h−1Ah. For that recall
that χ has properties listed in Theorem 3.58 and that note that
Z ∞
0
⟨θ, dχ (−(η, 0) + (s + 2t)θ)⟩dt = 1
2
Z ∞
0
∂t [χ (−(η, 0) + (s + 2t)θ)] dt
= −1
2χ((−(η, 0) + sθ) ,
which is equal to −1
2 for −(η, 0)+sθ ∈supp V . Hence, a change of variables
xn = θn(s + 2t) gives
σh(h−1Ah)(θ′, η)
= i
Z ∞
0
dt
Z
R
dsV (−(η, 0) + sθ) ⟨θ, dχ (−(η, 0) + (s + 2t)θ)⟩
= 1
2i
Z
R
V (−(η, 0) + sθ) ds,
which proves (3.11.1) with E = 1.
6. We now consider the derivatives of Ah(E) with respect to E. The relation
Ah(E) = Ah/
√
E(1) (or the construction of the expansions) shows that the
terms in the expansion depend smoothly on E. On the other hand, in the
notation of Step 3, χ′∂k
EAh(E)χ′′ = OD′→C∞(h∞), and χ′∂k
EAh(E)χ′ =
aχ′,k(θ′, hDθ′, h), where
∂α
θ′∂β
η aχ′,k = O(h−N(k,|α|+|β|))
(that follows from (3.11.2) and (3.11.6)). Also aχ′(θ′, η) = ˜aχ′(θ′, η)+O(h∞),
and ˜aχ′ has diﬀerentiable expansions in h.
The interpolation inequality (A.5.4) (applied with m = 0, ℓ= M + k
and p = M + k + 1) now gives
sup
|α|+|β|=M
∥∂α∂β(aχ′,k −∂k
E˜aχ′)∥L∞≤
206
3. SCATTERING ASYMPTOTICS
CM,k∥aχ′ −˜aχ′∥
1
M+k+1
L∞
 
sup
|α|+|β|=M+1
(∥∂α∂βaχ′,k+1∥L∞+ C′
M,k)
!
M+k
M+k+1
≤O(h∞)O(h−NM+1,k+1) = O(h∞).
It follows that aχ′,k is a symbol with a full asymptotic expansion.
□
An important consequence of Theorem 3.57 is the existence of the ex-
pansion for the scattering phase:
THEOREM 3.62 (Existence of an asymptotic expansion). Deﬁne
the derivative of the scattering phase, σ′(λ), by
(3.11.19)
σ′(λ) :=
1
2πi tr S(−λ)∂λS(λ) .
Then there exists a sequence b1, b2, . . . such that
(3.11.20)
σ′(λ) ∼
∞
X
j=1
bjλn−2−j,
λ →+∞,
and
(3.11.21)
b1 = −(n −2) Vol(Sn−1)
2(2π)n
Z
Rn V (x) dx.
REMARK. In Theorem 3.67 we will show that only even terms appear
in the expansion and will provide a method for computing the coeﬃcients.
That will show that the integrated expansion is also valid – see (3.11.40).
Proof. 1. Since S(λ) = I + A(λ) and Ah(E) = A(
√
E/h),
∂λS(λ) = 2h∂EAh(1),
λ = 1/h,
and
(3.11.22)
σ′(λ) =
1
2πi tr(S(λ)∗∂λS(λ)) = h
πi tr((I + Ah(1)∗)∂EAh(1))
Theorem 3.57 shows that Ah(1), ∂EAh(1) ∈hΨcomp
h
(Sn−1). Its proof, and
the composition formula for pseudodiﬀerential operators (see Proposition
E.8), also gives asymptotic expansions of full symbols of operators localized
to coordinate patches:
(3.11.23)
bχ′(y, hDy, h) = χ′(I + Ah(1))∂EAh(1)χ′,
bχ′(y, η, h) ∼
∞
X
k=1
hkbχ′,k(y, η),
bχ′,k ∈C∞
c (B(0, 1)y × (B(0, 2) \ B(0, 1
2))η),
3.11. SCATTERING ASYMPTOTICS
207
y = θ′ ∈Rn−1 , (θ′, (1 −|θ′|2)
1
2 ) ∈Sn−1 – see Step 3 of that proof for
the notation. Choosing a partition of unity PJ
j=1 χ2
j = 1, χj ∈C∞(Sn−1),
(3.11.23) gives
trL2(Sn−1)(I + Ah(1))∂EAh(1) =
J
X
j=1
trL2(Rn−1) bχj(y, hDy, h)
=
1
(2πh)n−1
J
X
j=1
Z
T ∗Rn−1 bχj(y, η, h)dydη
∼
∞
X
k=1
akh−n−1+k,
ak :=
J
X
j=1
Z
T ∗Rn−1 bχj,k(y, η)dydη.
Returning to (3.11.22) we obtain (3.11.20).
2. The ﬁrst coeﬃcient is given by the integral of the principal symbol of
h−1∂EAh(1) which we compute using (3.11.1) (note that ξ ∈{η : ⟨η, θ⟩=
0} = TθSn−1 ⊂Rn and dξdθ = ωn/n! is the volume form obtained from the
symplectic form ω):
b1 =
2
(2π)ni
Z
T ∗Sn−1 ∂E|E=1σh(h−1Ah(E))(θ, ξ)dξdθ
= −
1
(2π)n ∂E|E=1

E−1/2
Z
R
ds
Z
T ∗Sn−1 dξdθ V (−ξ/
√
E + sθ)

= −
1
2(2π)n
Z
R
ds
Z
T ∗Sn−1 dξdθ (ξ · ∇V (−ξ + sθ) −V (−ξ + sθ)) .
We can integrate parts in ξ by assuming, without loss of generality that
θ = (0, 1) = en and ξ = (ξ′, 0), ξ′ ∈Rn−1:
Z
Rn−1(ξ′, 1) · ∇V (−(ξ′, 0) + sen)dξ′ =
Z
Rn−1(n −1)V (ξ + sθ)dξ′.
Hence,
b1 = −n −2
2(2π)n
Z
R
ds
Z
T ∗Sn−1 dθdξ V (ξ + sθ)
= −n −2
2(2π)n
Z
Rn×Sn−1 V (x) dθdx = −(n −2) Vol(Sn−1)
2(2π)n
Z
Rn V (x)dx,
concluding the proof of (3.11.21).
□
It would be tempting to compute the coeﬃcients of the expansions in
Theorem 3.57 directly using symbolic calculus and the structure of the
208
3. SCATTERING ASYMPTOTICS
parametrix for the propagator and we did this for the ﬁrst term in the
expansion (3.11.21) However, it is more convenient to compute the terms
appearing in the expansion by using the Birman–Kre˘ın in formula (3.9.10)
and heat trace asymptotics of Theorem 3.64 below.
3.11.2. Heat trace asymptotics. We start with a representation of the
resolvent useful for Im λ > 0:
LEMMA 3.63 (Another expansion for the resolvent). Suppose V ∈
C∞
c (Rn; C). Then for any M ∈N,
(3.11.24)
RV (λ) =
M
X
m=0
XmR0(λ)m+1 + RV (λ)XM+1R0(λ)M+1,
where the operators Xm are deﬁned by induction as follows:
(3.11.25)
X0 := I,
Xm+1 = −V Xm + [Xm, P0],
where V (as elsewhere) means the multiplication operator f 7→V f. For
m > 0, Xm have order ≤m −1 and compactly supported coeﬃcients.
Proof. 1. For M = 0 (3.11.24) states that
RV (λ) −R0(λ) = RV (λ)X1R0(λ) = −RV (λ)V R0(λ),
which is the resolvent identity.
2. Assuming that (3.11.24) holds for M replaced with M −1, the inductive
step means proving that
(3.11.26)
RV (λ)XMR0(λ)M −XMR0(λ)M+1 = RV (λ)XM+1R0(λ)M+1.
To see this we use the deﬁnition of XM+1 to write (we suppress the λ de-
pendence)
RV XM −RV XM+1R0 = RV (XM + V XMR0 + P0XMR0 −XMP0R0)
= RV (XM + (PV −λ2)XMR0 −XM(P0 −λ2)R0)
= RV XM + XMR0 −RV XM
= XMR0.
Multiplying this on the right by RM
0
gives (3.11.26).
□
We can now study heat trace asymptotics.
THEOREM 3.64. Suppose that V ∈C∞
c (Rn; R). Then,
e−tPV −e−tP0 ∈L1(L2(Rn)),
t > 0,
3.11. SCATTERING ASYMPTOTICS
209
c
Figure 3.6.
Contours in the z-plane (z = λ2) used to express e−tPV −
e−tP0 in terms of the resolvent. The solid contour provides the usual
expression of e−tPV and e−tP0. The dashed contour s 7→c+|s|ei sgn(s) π
4 ,
s ∈R, provides an expression for e−tPV −e−tP0.
and for any K ∈N,
(3.11.27)
tr
 e−tPV −e−tP0
=
1
(4πt)n/2
K
X
k=1
ak(V )tk + O(tK+1−n/2),
where
(3.11.28)
a1(V ) = −
Z
V (x)dx,
a2(V ) = 1
2
Z
V (x)2dx.
Proof. 1. Functional calculus for self-adjoint operators shows that
e−tPV −e−tP0 =
1
2πi
Z
Γc
e−tz((PV −z)−1 −(P0 −z)−1)dz,
Γc : s 7→z(s) := c + i|s|ei sgn(s)π/4,
s ∈R,
c < EK.
(3.11.29)
That follows from a deformation of a contour involving (PV −z)−1 and
(P0 −z)−1 separately (where t > 0 is needed) – see Fig. 3.6. The integral
on the right hand side converges in operator norm on L2 as Re z(s) ∼|s|,
s →±∞, and
∥(PV −z)−1 −(P0 −z)−1)∥= ∥(PV −z)−1V (P0 −z)−1∥
≤C|z|−2,
z ∈Γc.
Theorem 3.50 or a direct argument based on (3.11.29) also show that e−tPV −
e−tP0 is of trace class. The trace can then be computed by integrating the
Schwartz kernel over the diagonal.
210
3. SCATTERING ASYMPTOTICS
2. The formula
1
2πi
Z
Γc
e−tz(P0 −z)−m−1dz = tm
m!e−tP0
and Lemma 3.63 show
(3.11.30)
tr(e−tPV −e−tP0) =
M
X
m=1
tm
m! tr
 Xme−tP0
+ tr eM(t),
where
(3.11.31)
eM(t) :=
1
2πi
Z
Γc
e−tz(PV −z)−1XM+1(P0 −z)−M−1dz.
3. We ﬁrst analyze the terms in the sum on the right hand side of (3.11.30).
The Schwartz kernel of e−tP0 is given by
K(t, x, y) =
1
(4πt)
n
2 e−|x−y|2/4t,
see for instance [Ev98, Chapter 1] or [H¨oI, Theorem 3.3.3].
Since for m ≥1, Xm is a diﬀerential operator of order m −1, with
compactly supported coeﬃcients,
tm
m! tr
 Xme−tP0
=
tm
m!(4πt)
n
2
Z
Rn

Xme−|x−y|2/4t 

x=ydx
=
1
(4πt)
n
2 tm−[ m−1
2 ]
[ m−1
2 ]
X
k=0
am,ktk = O(t[ m
2 ]+1−n
2 ),
(3.11.32)
which means that the expansion makes formal sense. Grouping the coeﬃ-
cients according to the powers of t gives the coeﬃcients in the expansion
and a calculation based on (3.11.25) gives (3.11.28). In fact,
X1 = V,
X2 = V 2 −2∇V · ∇−∆V,
X3 = −2
X
j,k
∂xj∂xkV ∂xj∂xk + e
X3,
where e
X3 is an operator of order 1. Hence,
a1(V ) = (4πt)
n
2 tr(X1e−tP0) = −
Z
Rn(V (x)e−|x−y|2/4t)|x=ydx = −
Z
R3 V (x)dx.
Also,
(4πt)
n
2 tr(X2e−tP0) =
Z
Rn

X2e−|x−y|2/4t 

x=ydx =
Z
Rn V (x)2dx,
3.11. SCATTERING ASYMPTOTICS
211
and
(4πt)
n
2 tr(X3e−tP0) = −2
Z
Rn

X
j,k
Vxjxk∂xj∂xke−|x−y|2/t



x=ydx + O(t−1)
= 4
Z
Rn ∆V dx + O(t−1) = O(t−1).
Using this in (3.11.30) gives a2(V ) = 1
2
R
Rn V (x)2dx.
4. To estimate the trace class norm of the remainder eM(t) in (3.11.31) we
start with estimates on the integrand. Uniformly for Re z ≤−1 we have
∥(−∆−z)−1∥L2→L2 ≤1/|z| and
∥(−∆−z)−1∥L2→H2 ≃∥∆(−∆−z)−1∥L2→L2 + ∥(−∆−z)−1∥L2→L2
≤C.
For 0 ≤s ≤2, we can use H¨older’s inequality with p = 2/s and q = 2/2 −s
to obtain
∥u∥2
Hs =
Z
Rn⟨ξ⟩2s|bu(ξ)|2dξ =
Z
Rn |bu(ξ)|2−s  ⟨ξ⟩2|bu(ξ)|
s dξ
≤∥bu∥
2−s
2
L2 ∥⟨ξ⟩2bu∥
s
2
L2 = ∥u∥
2−s
2
L2 ∥u∥
s
2
H2.
Commuting ∆through the resolvent, it follows that
∥(−∆−z)−1∥Hr→Hs+r ≤C|z|−1+ s
2 ,
0 ≤s ≤2,
on the contour, uniformly with respect to Re z < −1. Consequently as long
M ≥n =⇒s := n + 1
M + 1 ≤2,
we can iterate the estimate to obtain
∥(−∆−z)−M−1∥L2→Hn+1 ≤CM|z|−(1−
n+1
2(M+1))(M+1) = CM|z|−M+ n−1
2 .
Since XM+1 is a diﬀerential operator with coeﬃcients supported in |x| ≤R
we obtain
∥XM+1(−∆−z)−M−1∥L1 ≤C∥XM+1(−∆−z)−M−1∥L2(Rn)→Hn+1(B(0,R))
≤C′′|z|−M+ n−1
2 .
5.
Returning to (3.11.31) we deform the contour of integration to s 7→
−1/t + is, s ∈R. Then, using the uniformity of the above estimates for
212
3. SCATTERING ASYMPTOTICS
Re z < EK −1, and the bound ∥(PV −z)−1∥L2→L2 ≤C/|z|, we obtain
∥eM(t)∥L1 ≤C
Z −1/t+i∞
−1/t−i∞
et Re z∥XM+1(−∆−z)−M−1∥L1
|dz|
|z|
≤C′
Z −1/t+i∞
−1/t−i∞
|z|−M+ n−1
2 |dz|
|z|
≤C′tM+ 1−n
2
Z −1+i∞
−1−i∞
|w|−M+ n−1
2 |dw|
|w|
= O(tM−n−1
2 ),
where the integral converges if M ≥n. Combined with (3.11.32) that gives
an estimate of the remainder in (3.11.27).
□
3.11.3. Asymptotic expansion. To relate the asymptotic expansion of
σ′ in Theorem 3.62 with the heat trace asymptotics in Theorem 3.64 we will
use the following elementary fact:
LEMMA 3.65. For m ∈Z and t > 0 deﬁne
um(t) :=
Z ∞
1
λme−tλ2dλ ∈C∞((0, ∞)t).
Then
(3.11.33)
um(t) −1
2Γ
  m+1
2

t−m+1
2
∈C∞([0, ∞)t),
m ≥0 or m ∈−2N,
um(t) −(−1)k+1
2 k!
tk log t ∈C∞([0, ∞)t),
m = −2k −1,
k ∈N,
where C∞([0, ∞)t) denotes functions which are smooth up to 0 in t, N =
{0, 1, · · · }.
Proof. 1. We ﬁrst consider the case of m ≥0. Then
um(t) −
Z ∞
0
λme−tλ2dλ ∈C∞([0, ∞)t),
and
Z ∞
0
λme−tλ2dλ = t−m+1
2
Z ∞
0
xme−x2dx = 1
2Γ
  m+1
2

t−m+1
2 ,
proving the claim.
2. When m = −2k, k ∈N then,
(−∂t)kum(t) = u0(t) = 1
2Γ(1
2)t−1
2 + w0(t),
w0 ∈C∞([0, ∞)t).
Integrating k times from 1 to t (t →0+) gives the desired expression up to
a smooth additive term.
3.11. SCATTERING ASYMPTOTICS
213
3. When m = −2k −1, k ∈N then,
(−∂t)k+1um(t) = u1(t) = 1
2t−1 + w1(t),
w1 ∈C∞([0, ∞)t).
We again integrate k + 1 times from 1 to t (t →0+) which gives the second
case of (3.11.33).
□
THEOREM 3.66 (Asymptotics of σ′(λ)). Let σ′(λ) be given by (3.11.19).
Then, only even powers appear in the expansion (3.11.20):
(3.11.34)
σ′(λ) ∼
∞
X
k=1
c′
k(V )λn−2k−1,
c′
k(V ) :=
2ak(V )
Γ(n
2 −k)(4π)
n
2 ,
where ak(V ) are given by (3.11.27). Moreover,
(3.11.35)
Z ∞
0

σ′(λ) −
n−1
2
X
k=1
c′
k(V )λn−2k−1

dλ = −K −1
2 emR(0),
where K is the number of eigenvalues of PV and emR(0) is the multiplicity
of the zero resonance (3.3.29).
Proof. 1. To obtain (3.11.34) we apply Theorem 3.51 to the function f(λ) =
e−tλ2 (see Remark after the statement of Theorem 3.51):
(3.11.36)
Z ∞
0
e−tλ2σ′(λ)dλ = tr
 e−tPV −e−tP0
−
K
X
k=1
e−tEk −1
2 emR(0).
The right hand side has an expansion
(3.11.37)
1
(4πt)n/2
∞
X
k=1
aktk +
∞
X
k=1
bktk −(K + 1
2 emR(0)),
t →0+
where the second (smooth) sum comes from the Taylor expansion of the
eigenvalue contributions.
2. The asymptotic expansion (3.11.20) means that for λ > 1 and any J,
σ′(λ) =
J
X
j=1
bjλn−j−2 + O(λn−J−3).
In the notation of Lemma 3.65 we then see that for J ≥n −2,
(3.11.38)
Z ∞
0
σ′(λ)e−tλ2dλ −
J
X
j=1
bjun−j−2(t) ∈C[ J+3−n
2
]([0, ∞)t).
Comparison of (3.11.33) with (3.11.36) shows that bj = 0 for j = 2k, and
b2k−1 = c′
k(V ) where c′
k(V ) are given in (3.11.34).
214
3. SCATTERING ASYMPTOTICS
3. It remains to show that (3.11.35) holds. Applying (3.11.38) with J = n−2
(which corresponds to k = (n −1)/2) shows that
G(t) :=
Z ∞
0

σ′(λ) −
n−1
2
X
k=1
c′
k(V )λn−2k−1

e−tλ2dλ
is a continuous function on [0, ∞). The integrand in the deﬁnition of G(t)
is uniformly bounded by C⟨λ⟩−2 as t ≥0 and hence G(0+) is equal to
the left hand side of (3.11.35). Comparison with (3.11.37) gives G(0+) =
K + 1
2 emR(0), completing the proof.
□
For completeness we include a result about the asymptotic behaviour of
the actual scattering phase:
THEOREM 3.67 (Asymptotics of the scattering phase). Suppose
that V ∈C∞
c (Rn, C) where n ≥1 is odd. Deﬁne the scattering phase
(3.11.39)
σ(λ) :=
1
2πi log det S(λ),
by demanding that σ′(λ) is given by (3.11.19) and that σ(0) = emR(0)/2
where emR(0) is given in (3.3.29).
Then there exists a sequence ck(V ) such that, as λ →+∞,
(3.11.40)
σ(λ) ∼
n−1
2
X
k=1
ck(V )λn−2k −K +
∞
X
k= n+1
2
ck(V )λn−2k,
where K is the number of eigenvalues of PV and
ck(V ) =
ak(V )
Γ(n
2 −k + 1)(4π)
n
2 ,
with ak(V ) are given in (3.11.36). In particular,
c1(V ) = −
1
Γ(n
2 )(4π)
n
2
Z
Rn V (x)dx ,
c2(V ) =
1
2Γ(n
2 −1)(4π)
n
2
Z
Rn V (x)2dx .
(3.11.41)
Proof. 1. We know from (3.7.28) that det S(0) = (−1) emR(0) (see also (3.10.4)).
Hence our choice of the value of σ(0) determines a branch of the logarithm.
2. We know that σ′(λ) is an even function and hence σ(λ) −1
2 emR(0) is odd.
In view of (3.11.35), we have for λ > 0,
σ(λ) =
n−1
2
X
k=1
λn−2k −K −
Z ∞
λ

σ′(τ) −
n−1
2
X
k=1
c′
k(V )τ n−2k−1

dτ.
