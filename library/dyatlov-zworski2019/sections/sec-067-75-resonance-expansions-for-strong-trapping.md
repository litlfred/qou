---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-067-75-resonance-expansions-for-strong-trapping
section_title: "Resonance expansions for strong trapping"
section_number: 7.5
pages: 464-475
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
7. RESONANCE EXPANSIONS FOR STRONG TRAPPING
The trace formula (7.4.5) (with the term Ofj(h∞) absorbed into Cjh1−n)
and the bounds (7.4.21) (7.4.22) give
|
X
z∈W
fj(z)| =

1
(2πh)n M−1
j
Tλj(ψu)(tj, τj) + Oj(h1−n) + O(h−n)

≥c1h−nM−1
j
e−εjλj −Cjh1−n −C0h−n
≥c1h−ne(c0−εj)λj −Cjh1−n −C0h−n.
We now ﬁx j large enough so that εj < c0/2 and eλjc0/2 > 2 + C0.
If
h0 := 1/Cj then for 0 < h < h0,
|
X
z∈W
fj(z)| ≥h−n.
But that implies that
max
z∈W |fj(z)|
X
z∈W
mV (z) ≥h−n,
that is the number of resonances in W is bounded from below by h−n/C.
Since for any r we can choose W so that D(E, r) ⊂W the estimates (7.4.17)
follows.
□
7.5. RESONANCE EXPANSIONS FOR STRONG
TRAPPING
In §§2.3 and 3.2.2 we saw that solutions of the wave equation (−∂2
t u −
∆+ V )u = 0, V ∈L∞
comp(Rn; R), n odd, with compactly supported initial
data can be expanded in terms of resonances – see (3.2.12).
The same
arguments combined with Theorem 6.21 show that the same result holds for
non-trapping metrics: if
P := ∆g + V,
gij −δij ∈C∞
c (Rn),
V ∈C∞
c (Rn),
exp tHp(x, ξ) →∞,
t →±∞,
p = |ξ|2
g,
then as t →+∞,
u(x, t) =
X
Im λj>−A
e−iλjtuj(x) + EA(t, x),
∥EA(t)∥HN(K) ≤CKe−At (∥u(x, 0)∥H1 + ∥∂tu(x, 0)∥L2) ,
(7.5.1)
for solutions of the wave equation,
(∂2
t −∆g + V )u = 0,
u|t=0 ∈H1(U),
∂tu|t=0 ∈L2(U),
where U ⋐Rn is a ﬁxed compact set. Here λ2
j ∈Res(P), Im λj < 0. To
make the statement clear we assumed for simplicity that resonances are
7.5. RESONANCE EXPANSIONS FOR STRONG TRAPPING
465
semi-simple (algebraic and geometric multiplicities coincide) – see (3.2.12)
for the general statement.
In this section we will consider the case of semiclassical Hamiltonians
P(h) = −h2∆g + V with trapped sets which imply existence of resonances
close to the real axis – see §7.3 for examples of that. In that case it is natural
to expand u(t) given by the Schr¨odinger evolution u(t) = exp(−itP(h)/h)u0.
See Theorem 7.20 and Exercise 7.4 for applications of the same methods to
the wave equation in odd and even dimensions respectively.
We start with some results in some cases where resonances are not close
to the real axis. The analysis is based on results from §§6.3 and 6.4.
7.5.1. Schr¨odinger propagator in the case of resonance free re-
gions. Suppose that for E > 0,
P(h) := ∆g + V,
gij −δij ∈C∞
c (Rn),
V ∈C∞
c (Rn),
p(x, ξ) := |ξ|2
g + V = E =⇒exp tHp(x, ξ) →∞, t →±∞.
(7.5.2)
Theorem 6.21 shows that there exists δ > 0 such that for any M,
(7.5.3) Res(P(h))∩[E −δ, E +δ]−i[0, Mh log(1/h)] = ∅, 0 < h < h0(M).
Moreover, for any χ ∈C∞
c (Rn) we have the following bound on the mero-
morphically continued resolvent:
∥χR(z, h)χ∥L2→L2 ≤C exp C Im z/h
h
,
z ∈[E −δ, E + δ] −i[0, Mh log(1/h)] = ∅,
0 < h < h0(M).
(7.5.4)
This has the following consequence for the truncated Schr¨odinger propaga-
tor:
THEOREM 7.15 (Schr¨odinger propagator at nontrapping ener-
gies). Suppose that P(h) satisﬁes (7.5.2), χ ∈C∞
c (Rn) and ψ ∈C∞
c ((E −
δ, E + δ)) where δ is the same as in (7.5.3) and E > 0.
Then there exists T0 such that
(7.5.5)
χ exp(−tP(h)/h)ψ(P(h))χ = O
 (t −T0)+
h
−∞!
L2→L2
REMARK. When the order of χ and ψ(P(h)) is reversed on the left hand
side of (7.5.5) we obtain an additional terms O(h∞) on the right hand side.
That follows from the pseudodiﬀerential calculus: if χ1 = 1 on supp χ then
(1 −χ1)ψ(P(h))χ = O(h∞)L2→L2 – see for instance [Zw12, §14.3].
466
7. RESONANCE EXPANSIONS FOR STRONG TRAPPING
Proof. 1. Let us write
(7.5.6)
R±(z, h) = (P(h) −z)−1 ,
analytic for ± Im z > 0 ,
using the same notation for the meromorphic continuation (this means that,
in our standard notationt, R(z, h) = R+(z, h)). Using Stone’s formula (The-
orem B.10) we write the spectral measure as
dEλ = (2πi)−1(R−(λ, h) −R+(λ, h))dλ ,
λ ∈R.
Using this, the left hand side of (7.5.5) can be rewritten as
χe−itP(h)/hψ(P(h))χ =
1
2πi
Z
R
e−itλ/hχ(R−(λ, h) −R+(λ, h))χψ(λ)dλ .
(This is were the spectral theory helps in handling ψ(P(h)) left to the χ.)
2. Let ˜ψ ∈C∞
c (C) be an almost analytic extension of ψ – see §B.2. We can
choose it so that
supp ˜ψ ⊂{z : Re z ∈(E −δ, E + δ)}.
Green’s formula (D.1.1) then gives
χe−itP(h)/hψ(P(h))χ = A(h) + B(h),
A(h) :=
1
2πi
Z
Im z=−Mh log 1
h
e−itz/hχ(R−(z, h) −R+(z, h))χ ˜ψ(z)dz
B(h) := 1
π
ZZ
−Mh log 1
h <Im z<0
e−itz/hχ(R−(z, h) −R+(z, h))χ¯∂z ˜ψ(z)dm(z).
Using bound (7.5.4) on the analytic continuation of the resolvent we see that
∥A(h)∥L2→L2 ≤C′h−CMe−tM log(1/h) = C′h−M(C−t)
= O((h/t)M),
t > C + 2,
0 < h < h0.
To estimate B(h) we use the property of almost analytic extensions:
¯∂z ˜ψ(z) = O(| Im z|∞)
which conbined with (7.5.4) gives
∥B(h)∥L2→L2 ≤CNh−1
Z Mh log 1
h
0
e−st/heCs/hsNds
= CNhN
Z M log 1
h
0
e−r(t−C)rNdr
≤CNhNeCM log 1
h min
Z ∞
0
e−rtrNdr, (M log(1/h))N+1

≤C′
NhN−MC−1⟨t⟩−N−1.
(7.5.7)
7.5. RESONANCE EXPANSIONS FOR STRONG TRAPPING
467
homoclinic (see [B∗16])
nontrapped (Theorem 7.15)
nontrapped (Theorem 7.15)
normally hyperbolic (Theorem 7.16)
strongly
trapped
(Theorem 7.18)
Figure 7.6.
An example of energy levels to which Theorems 7.15, 7.16
and 7.18 apply. In the case of a homoclinic orbit we can still use The-
orem 7.18 but there is no leading term contribution – see Bony–Fujiie–
Ramond–Zerzeri [B∗16] for a detailed discussion of many interesting
cases and for references.
Since N is arbitrary we conclude that
(7.5.8)
B(h) = O(h∞⟨t⟩−∞).
Since for all times the propagator is bounded this proves the theorem.
□
We now move to the case of normally hyperbolic trapping presented in
§6.3. We assume that P(h) = −h2∆g +V (x) and that at E > 0, the trapped
set KE̸ = ∅and that it satisﬁes the conditions (A1)–(A3) of §6.3. In that
case Theorem 6.16 shows that
(7.5.9)
χR(z)χ = oε(h−2)L2→L2,
z ∈[E −δ, E + δ] −ih[0, νmin−ε
2
, 0],
for some δ and any ε > 0.
THEOREM 7.16 (Schr¨odinger propagator for normally hyperbolic
trapping). Suppose that P(h) is as in (7.5.2) but that at E > 0 the trapping
is normally hyperbolic in the sense of Deﬁnition 6.15.
If χ ∈C∞
c (Rn) and ψ ∈C∞((E −δ, E + δ)) where δ is the same as in
(7.5.9), then for any ν < νmin,
χ exp(−tP(h)/h)ψ(P(h))χ = e−tν/2o(h−2)L2→L2
+ O(h∞⟨t⟩−∞)L2→L2.
(7.5.10)
Proof. 1. We proceed as in the proof of Theorem 7.15 and use the same
notation. For ν < νmin (7.5.9) and Green’s formula now give
χe−itP(h)/hψ(P(h))χ = A(h) + B(h),
468
7. RESONANCE EXPANSIONS FOR STRONG TRAPPING
A(h) :=
1
2πi
Z
Im z=−νh/2
e−itz/hχ(R−(z, h) −R+(z, h))χ ˜ψ(z)dz
B(h) := 1
π
ZZ
−νh/2<Im z<0
e−itz/hχ(R−(z, h) −R+(z, h))χ¯∂z ˜ψ(z)dm(z).
The B(h) term can be estimating in the same way as in (7.5.7) resulting in
(7.5.8).
2. Using (7.5.9) we immediately see that A(h) = e−νt/2o(h−2) which
concludes the proof.
□
INTERPRETATION. The localization in energy using the cut-oﬀfunc-
tion ψ(P(h)) is necessary as diﬀerent estimates are valid in diﬀerent energy
regimes – see Fig.7.6. At non-trapping energies, once time is large enough
the localized propagator (in space and energy) is of size O(h∞t−∞), that is
negligible.
In the case of normally hyperbolic trapping the localized propagator
is semiclasically negligible (that is O(h∞⟨t⟩−∞)) once t ≫log(1/h).
In
the intermediate region the the exponentially decaying estimate provides a
quantitative decay rate for the propagator.
7.5.2. Schr¨odinger propagator in the case of resonances converging
to the real axis. We now consider the general case of
(7.5.11)
P(h) := ∆g + V,
gij −δij ∈C∞
c (Rn),
V ∈C∞
c (Rn),
but the results are non-trivial only in the case of existence of resonances
with Im z = O(h∞).
The diﬃculty in stating a general result is overlap of resonances. Since
the results for the Schr¨odinger equation are semiclassical, Theorems 7.6 (see
also Theorem 7.14) show that resonances appear in dense (∼h−n) clouds
and the possibility of resonances being very close to each other is inevitable.
However, the upper bound (7.2.2) shows that there are always some gaps
between clouds of resonances. That motivates the following
DEFINITION 7.17. A family of rectangles
h 7→W(h) := (a(h), b(h)) −i[0, c(h)),
0 < c0 < a(h) < b(h) < 1/c0,
is called semiclassically admissible if
(7.5.12)
d(∂W(h) \ R, Res(P(h))) > 2 c1hn,
c1hn < c(h) < 1/c0.
for some ﬁxed constants c0, c1 > 0.
REMARK. The power n can be replaced by any larger power. Theorem
7.4 shows that near any ﬁxed a, b and c we can ﬁnd a(h), b(h) and c(h) so
that (7.5.12) holds once c1 is suﬃcently small.
7.5. RESONANCE EXPANSIONS FOR STRONG TRAPPING
469
THEOREM 7.18 (Resonance expansion for strong trapping). Sup-
pose that P(h) is given by (7.5.11), ψ ∈C∞
c ((0, ∞)), supp ψ = [a, b],
χ ∈C∞
c (Rn).
There exist a constant Ln depending only on the dimension such for any
admissible W(h) with [a, b] ⋐W(h) ∩R,
(7.5.13)
t > h−Ln
implies
χ exp(−tP(h)/h)ψ(P(h))χ =
X
z∈W(h)
χ Resw=z

e−itw/hR(w, h)

χψ(P(h)) + O(h∞)L2→L2.
(7.5.14)
REMARKS. 1. The result states that for suﬃciently large times the lo-
calized propagator can be expanded in terms of resonances close to the real
axis with a semiclassical negligible error. From Theorem 6.26 (and its gen-
eralizations – see [CV02],[Da14] and references given there) we know the
resonances in W(h) satisfy Im z > e−C/h. This means that the expansion is
relevant for h−2n−2 < t < eC/h.
2. The need for admissible rectangles comes from the diﬃculties in esti-
mating individual terms in the sum over resonances. Unless some, possibly
very weak, separation between resonances is imposed we do not know how
to estimate the residues.
3. If (7.5.12) c1hn is replaced by hM for some N then (7.5.14) still holds
once Ln in (7.5.13) is changed into an M-dependent constant.
4. The constant Ln in (7.5.13) comes from the proof and is given by 5
2n + ε,
ε > 0. However, it is not clear what is the optimal general lower bound on t
guaranteeing validity of an expansion. In the case of a barrier (see Theorem
7.8) we only need t ≥T0 for some ﬁxed T0 [NSZ14, Main Theorem].
5. The order of χ and ψ(P(h)) on the left hand side of (7.5.14) does not
matter – see the remark following Theorem 7.15.
Proof. 1. Let W(h) be an admissible rectangle in the sense of Deﬁnition
7.17. Since [a, b] ⋐W(h) ∩R we have
a(h) < a < b < b(h).
We choose ψh ∈C∞
c (R) with satisfying
supp ψh ⊂(a(h) −c1hn, b(h) + c1hn),
ψh(s) = 1 for s ∈[a(h), b(h)].
470
7. RESONANCE EXPANSIONS FOR STRONG TRAPPING
In particular, ψh ≡1 on the support of ψ. Functional calculus (see the
remark following Theorem 7.15) then shows that
χ exp(−tP(h)/h)ψ(P(h))χ = χ exp(−tP(h)/h)ψh(P(h))ψ(P(h))χ
= χ exp(−tP(h)/h)ψh(P(h))χψ(P(h)) + O(h∞)L2→L2.
This means that we can replace the left hand side of (7.5.14) by the ﬁrst
term in the last line.
3. To apply the same procedure as in Step 2 of the proof of Theorems 7.15 we
consider an almost analytic extension of ψh. By taking an almost extensions
of s 7→ψh(hn(s−α(h)), α(h) = a(h), b(h), we obtain ˜ψh ∈C∞(C) satisfying
(7.5.15)
supp ˜ψh ⊂(a(h) −c1hn, b(h) + c1hn) + iR,
∂x,y ˜ψh = O(h−n),
¯∂z ˜ψh(z) =



O(| Im z|/hn)∞,
0 if | Re z −a(h)| > c1hn,
0 if | Re z + b(h)| > c1hn.
Applying Green’s formula (D.1.1) and using the notation (7.5.6) we obtain
χe−itP(h)/hψh(P(h))χ = A(h) + B(h) + C(h),
A(h) :=
1
2πi
Z
Im z=c(h)
e−itz/hχ(R−(z, h) −R+(z, h))χ ˜ψ(z)dz
B(h) := 1
π
ZZ
W(h)
e−itz/hχ(R−(z, h) −R+(z, h))χ¯∂z ˜ψ(z)dm(z),
C(h) :=
X
w∈W(h)
χ Resz=w

e−itz/hR(z, h)

χ.
(7.5.16)
We note that (7.5.15) shows that ˜ψh(w) = 1 for w ∈W(h) ∩Res(P(h)) and
hence there is no ˜ψh in the formula for C(h).
4. To estimate A(h) we note that (7.5.12)
d({Im z = c(h)} ∩supp ˜ψh, Res(P(h))) > c1hn.
The estimate (7.2.12) in Theorem 7.5 then shows that
(7.5.17)
∥χR+(z, h)χ∥L2→L2 ≤AeAh−n log 1
h ,
for z ∈{Im z = c(h)} ∩supp ˜ψh.
Since (7.5.6) shows that the norm of
R−(z, h) is bounded by 1/c(h) = O(h−n) on for Im z = c(h), we obtain
∥A(h)∥L2→L2 ≤Ce−tc(h)/2heAh−n log 1
h
= O(h∞),
for t ≥h−n+1−ε, ε > 0.
(7.5.18)
5. To estimate B(h) we split it into two terms:
B(h) = B1(h) + B2(h)
7.5. RESONANCE EXPANSIONS FOR STRONG TRAPPING
471
where the integration is over Im z > −hM and Im z < −hM respectively,
where M = Mn > n depending only on dimension n will be chosen later.
We start with B2 and we use the estimate (7.5.17) for both R± (since we
are now near the real axis and get no beneﬁt from the sign of Im z) and the
properties of ¯∂z ˜ψh (see (7.5.15)):
∥B2(h)∥L2→L2 ≤Ch−n
Z 2c0
s=hM e−ts/heAh−n log 1
h ds
≤Ch−ne−thM−1+Ah−n log 1
h
= O(h∞),
for t ≥h−n+1−ε, ε > 0.
(7.5.19)
6. To analyse B1(h) we apply the maximum principle in the form presented
in Lemma 7.7 using the estimates (7.5.17) and ∥R±(z, h)∥L2→L2 ≤1/| Im z|,
± Im z > 0. We take R = c1hn and L = n+ε (see (7.5.17): ε > 0 is arbitrary
and will change from line to line). Hence we need h2n > Ch−3n−εδ(h)2,
which means that δ(h) < h
5
2 n+ε. Then the estimate (7.3.11) in the remark
after the proof of Lemma 7.7 gives
(7.5.20)
∥χR±(z, h)χ∥L2→L2 ≤Ch−5
2 n−ε,
| Im z| ≤h
5
2 n+ε,
for any ε > 0. We now take M := 5
2n + ε in the splitting of B into B1 + B2.
The bound (7.5.20) and (7.5.15) give the following estimate
∥B2(h)∥L2→L2 ≤CN
Z hM
0
e−st/hh−Q(s/hn)Nds
= CNhn−Q
Z hM−n
0
e−rthn−1rNdr
≤CNhn−Q+N(M−n).
(7.5.21)
Combining (7.5.18), (7.5.19) and (7.5.21) with (7.5.16) gives (7.5.14).
□
7.5.3. Expansions of scattered waves for strong trapping. We now
adapt the results of this chapter to study the wave equation. The results
are valid for black box Hamiltonians of §4.1 and in particular for obstacle
problems or manifolds which have Euclidean ends – see [BZ01]. To keep
the presentation simple we restrict ourselves to the case of P = −∆g ≥0
where g is a Riemannian metric on Rn satisfying gij −δij ∈C∞
c (Rn).
We obtain a resonance expansion of scattered waves in the case of res-
onances converging to the real axis. It is much weaker than the expansion
(7.5.1) valid in the non-trapping case but it addresses a more realistic situ-
ation.
472
7. RESONANCE EXPANSIONS FOR STRONG TRAPPING
a(h)
b(h)
ψh
hM
2c1hn
n
c1hn
supp ¯∂eψh
c(h)
W(h)
Figure 7.7.
The almost analytic continuation and the contour defor-
mation for the semiclassical expansion.
In the case of the wave equation we replace admissible rectangles of
Deﬁnition 7.17 by admissible contours:
DEFINITION 7.19. An admissible contour is the posively oriented con-
tour given by
Γ := {z = x −iγ(x), x ∈R}
where γ(x) > 0 and for some M, N and c > 0,
c⟨x⟩−M < γ(x) < 1/c,
|γ′(x)| ≤1/c,
d((x + iγ(x))2, Res(P)) > c⟨x⟩−N.
(7.5.22)
REMARK. The global bound on the number of resonances in Theorem
4.13 (or rescaling of the local semiclassical bound (7.2.2)) show that we can
ﬁnd admissible contours for any M and for N ≥n.
THEOREM 7.20 (Resonance expansions of scattered waves). Sup-
pose that n is odd and P = −∆g, gij −δij ∈C∞
c (Rn, R) and put
U(t) := sin t
√
P/
√
P,
R(λ) := (P −λ2)−1,
with R(λ) ﬁrst deﬁned for Im λ > 0 and the continued meromorphically. Let
χ ∈C∞
c (Rn) and let Γ be an admissible contour in the sense of Deﬁnition
7.19. Then for any M > M0 there exists ε > 0 and a function t 7→c(t),
|c(t) −tε| ≤C such that
(7.5.23)
χU(t)χ =
X
Im λ>−γ(Re λ)
1<| Re λ|<c(t)
χi Resζ=λ

e−iζtR(ζ)

χ + Eχ(t),
where
(7.5.24)
∥Eχ(t)∥HL→L2 =≤Ct−ε(L−K0)
7.5. RESONANCE EXPANSIONS FOR STRONG TRAPPING
473
with L ≥0 arbitrary and K0 a ﬁxed constant.
INTERPRETATION. As in Theorems 2.9 and 3.11 the residues give
expansions of solutions to (∂2
t −∆g)w = 0 with compact initial data: for
f ∈C∞
c (Rn),
(7.5.25)
Resζ=λj

e−iζtR(ζ)

f(x) =
mj
X
ℓ=0
tℓe−iλjtfℓ,j(x).
The error term Eχ(t)f is then O(t∞) but each term in (7.5.25) eventually
decays much faster. However, we include more terms as t →+∞(| Re λj| ≤
c(t) ∼tε). Hence resonances with Im λj = O(⟨λj⟩−∞) provide non-trivial
contributions to the expansion.
Proof. 1. Theorem 4.19 shows that there is no eigenvalue or resonance at
0. We start as in the proof of Theorem 2.9 and obtain the analogue of the
formula displayed after (2.3.11):
(7.5.26)
χU(t)χ = 1
2π
Z
R
e−iλtχ(R(ζ) −R(−ζ))χdζ.
2. Let c(t) ∼tε be a function of t yet to be chosen and let Γ be an admissible
contour. We deﬁne
Γ1 := Γ ∩{| Re λ| ≤c(t)},
Γ3 := R \ (−c(t), c(t)),
Γ2 := {−c(t) −iτ : τ ∈(0, γ(c(t)))} ∪{c(t) −iτ : τ ∈(0, γ(c(t)))},
with the natural orientation agreeing with the positive orientation of R.
By deforming the contour in (7.5.26) to Γ1 + Γ2 + Γ3 (with the natural
orientations)
χU(t)χ =
X
Im λ>−γ(Re λ)
1<| Re λ|<c(t)
χi Resζ=λ

e−iζtR(ζ)

χ + V1(t) + V2(t) + V3(t),
Vj(t) := 1
2π
Z
Γj
e−iζtχ(R(ζ) −R(−ζ))χdζ.
We need to show that we can choose ε > 0 and c(t) ∼tε so that
(7.5.27)
Vj(t) = O(t−ε(L−K0))HL→L2.
3. We start with V1. The separation of Γ1 from the set of resonances given
in (7.5.22) and the estimate (7.2.13) show that
χ(R(ζ) −R(−ζ)χ = O(eA|ζ|n log |ζ|),
ζ ∈Γ1.
474
7. RESONANCE EXPANSIONS FOR STRONG TRAPPING
Hence
∥V1(t)∥L2→L2 ≤Ce−at + C
Z c(t)
1
e−tγ(x)eAxn log x(1 + |γ′(x)|)dx
≤Ce−at + C′
Z tε
1
e−tx−M+xn log xdx
≤Ce−at + C′tεe−t1−Mε+tεn log t
= O(t∞),
if ε <
1
M+n.
(7.5.28)
Hence for ε small enough depending on M (that is, on the admissible con-
tour) we have (7.5.27) for j = 1.
4. To estimate V3(t) we note that Stone’s formula (Theorem B.10) shows
that
(R(λ) −R(−λ))(I −∆g)L/2 = (R(λ) −R(−λ))⟨λ⟩L,
|λ| > 1.
Hence for f ∈HL
V3(t)f =
Z
R\[−c(t),c(t)]
e−iζtχ(R(ζ) −R(−ζ))⟨ζ⟩−L(I −∆g)L/2χfdζ
Another application of Stone’s formula (see (2.3.11)) gives for an odd func-
tion ϕ
1
πi
Z ∞
c(t)
(R(ζ) −R(−ζ))ϕ(ζ)dζ =
Z ∞
c(t)
ϕ(λ)
λ
dEλ
= ϕ(
p
−∆g)
p
−∆g
1l[c(t),∞)(
p
−∆g)
= O(sup |ϕ(ζ)/ζ|)L2→L2.
Applied with
ϕ(ζ) := ⟨ζ⟩−L 1l[c(t),∞)(ζ)e−iζt,
we obtain
∥V3(t)f∥L2 ≤⟨c(t)⟩−L−1 ≤Ct−εL−ε,
which gives (7.5.27) for j = 3.
5. We now come to estimating V2(t) and this is where a choice of c(t) is
essential. We choose c(t) so that for some ﬁxed N
(7.5.29)
|c(t) −tε| ≤1,
D((±c(t) + i[0, 1/c])2, Res(P)) > t−N.
This can always be accomplished for N > n because of the upper bound on
the number of resonances. As in Step 5 of the proof of Theorem 7.18, the
bound (7.2.13) and Lemma 7.7 imply that there exist M and Q such that
∥χR(±c(t) + iy)χ∥L2→L2 ≤Cc(t)M,
|y| ≤c(t)−Q.
