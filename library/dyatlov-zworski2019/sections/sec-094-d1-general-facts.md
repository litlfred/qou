---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-094-d1-general-facts
section_title: "D.1. General facts"
section_number: null
pages: 535-539
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
For a function f of two variables, (x, y), z = x + iy, we write
∂zf = ∂f
∂z := 1
2
∂f
∂x −i∂f
∂y

,
¯∂zf = ∂¯zf = ∂f
∂¯z := 1
2
∂f
∂x + i∂f
∂y

.
A function is holomorphic in an open set Ω⊂C if and only if ∂¯zf ≡0,
where the derivatives are taken in the sense of distributions.
If U has a C1 boundary ∂U, positively oriented in the sense U is always
to the left of the direction on γ, we have the following consequence of Green’s
formula: for f ∈C1(U),
Z
∂U
f(w)dw = 2i
Z
U
∂f
∂¯w(w)dm(w),
w = x + iy,
dm(w) := dxdy
f(z) =
1
2πi
Z
∂U
f(w)
w −z dw −1
π
Z
U
1
w −z
∂f
∂¯w(w)dm(w),
(D.1.1)
see for instance [H¨oI, (3.1.9),(3.1.11)]. This is sometimes referred to as the
Cauchy–Green formula.
535
536
D. GENERAL FACTS
D.1.1. Maximum principle. The following quantitative application of
the maximum principle is useful in the study of resonances.
LEMMA D.1 (Three line theorem in a rectangle). Suppose that f(z)
is holomorphic in a neighbourhood of Ω:= [−2R, 2R] + i[−δ−, δ+]. Suppose
also that for M, M+, M−> 0, and 0 ≤δ+ < δ−< 1,
(D.1.2)
|f(z)| ≤M±,
Im z = ±δ±,
| Re z| ≤2R,
|f(z)| ≤M,
z ∈Ω.
and that
(D.1.3)
R2δ−2
−≥log

M
min± M±

.
Then for Im z = 0 and | Re z| ≤R,
(D.1.4)
|f(z)| ≤eMθ
+M1−θ
−
,
θ :=
δ−
δ+ + δ−
.
Proof. 1. If we replace Ωby Ω′ := [−R, R] + i[−δ−, δ+] then it is enough
to prove that |f(0)| ≤eMθ
+M1−θ
−
under the assumption (D.1.2) with 2R
replaced by R and Ωby Ω′.
2. Putting m := log M, m± := log M± and z = x + iy, we consider the
following subharmonic function deﬁned in a neighbourhood of Ω′:
u(z) := log |f(x + iy)| −(δ−+ y)m+ + (δ+ −y)m−
δ+ + δ−
−δ−2
−(x2 −y2).
We now use (D.1.2) for Im z = ±δ±, | Re z| ≤R:
u(z) ≤m± −m± −δ−2
−(x2 −δ2
±) ≤δ−2
−δ2
± ≤1.
Also, (D.1.3) gives for | Re z| = R, −δ−≤Im z ≤δ+,
u(z) ≤m −min m± −δ−2
−(R2 −δ2
−) ≤1.
The maximum principle for subharmonic functions now shows that
(D.1.5)
log |f(iy)| ≤1 + δ−+ y
δ−+ δ+
m+ + δ+ −y
δ−+ δ+
m−+ δ−2
−y2,
and in particular,
|f(0)| ≤eMθ
+M1−θ
−
,
θ =
δ−
δ+ + δ−
.
That concludes the proof.
□
D.1. GENERAL FACTS
537
We also use the Borel–Carath´eodory theorem: for f holomorphic in the
closed disc D(0, R) and 0 < r < R we have
(D.1.6)
max
|z|≤r |f(z)| ≤
2r
R −r max
|z|≤R Re f(z) + R + r
R −r|f(0)| ,
see [Ti39, §5.5].
A more general version of (D.1.6) can be given as follows: suppose that
for two open sets Ωj, j = 1, 2,
(D.1.7)
Ω0 ⋐Ω1 ⋐C,
Ω1 is simply connected,
f is holomorphic in a neighbourhood of Ω1, z0 ∈Ω1.
Then there exists C0 = C0(Ω0, Ω1, z0) such that
(D.1.8)
sup
z∈Ω0
|f(z)| ≤C0( sup
z∈Ω1
Re f(z) + |f(z0)|).
This follows applying the Riemman mapping theorem to obtain a biholo-
morphic mapping, F, of Ω1 onto D(0, 1) such that F(z0) = 0. We then ﬁnd
r < 1 such that F(Ω0) ⊂D(0, r) and apply (D.1.6) with R = 1. (We can
easily do away with the simple connectedness assumption.)
D.1.2. Estimates on the number of zeros. The basic result relating
the growth of a holomorphic function f to the growth of the number of its
zeros is the Jensen formula:
Suppose that f(0)̸ = 0. Then
(D.1.9)
Z r
0
n(t)
t dt + log |f(0)| = 1
2π
Z 2π
0
log |f(eiθr)|dθ ,
where n(t) is the number of zeros of f(z) with |z| < t, see [Ti39, §3.6].
From this we get an estimate on the number of zeros of f in a disc of
radius r:
n(r) ≤
1
log 2
Z 2r
r
n(t)
t dt
≤
1
log 2

log max
|z|=2r |f(z)| −log |f(0)|

.
(D.1.10)
If f(0) = 0 we apply the formula to f(z)/zp where p is the order of vanishing
of f at 0.
A more general version of the upper bound on the number of zeros,
which follows from the version for discs, can be stated as follows: if (D.1.7)
holds then then there exists a constant C1 = C1(Ω0, Ω1, z0) such that the
number of zero of f in Ω0, nΩ0, satisﬁes
(D.1.11)
nΩ0 ≤C1(max
z∈Ω1 log |f(z)| −log |f(z0)|).
538
D. GENERAL FACTS
An estimate due to Carleman gives information about zeros of functions
bounded in a halfplane [Ti39, §3.71]: suppose that f is holomorphic in
Im z ≥0 and that
|f(z)| ≤C,
Im z ≥0.
If {zj}∞
j=0 are the zeros of f in Im z > 0 (included according to their multi-
plicities) then
(D.1.12)
∞
X
j=0
Im zj
|zj|2 < ∞.
The estimate (D.1.12) is a consequence of Carleman’s Theorem [Ti39, §3.7]
which is a version of Jensen’s formula (D.1.9) for a half-plane.
D.1.3. Lower bounds on moduli. An upper bound in Ω1 and a lower
bound at a point z0 also give lower bounds for the function away from zeros:
suppose zj, j = 1, 2, . . . , are the zeros of f in Ω1. The simplest version
can be stated as follows: there exists C2 = C2(Ω0, Ω1, z0) such that for any
suﬃciently small δ > 0
log |f(z)| ≥−C2 log 1
δ

max
z∈Ω1 log |f(z)| −log |f(z0)|

,
z ∈Ω0 \
[
j
D(zj, δ).
(D.1.13)
To prove (D.1.13) we proceed as follows: choose an open simply connected
set Ωso that Ω0 ⋐Ω⋐Ω1. Then
(D.1.14)
f(z) = eiαeg(z)P(z),
P(z) :=
Y
zj∈Ω
(z −zj),
z ∈Ω,
where g is holomorphic in a neighbourhood of Ω, Im g(z0) = 0, and α ∈R.
We will prove that we can choose g (by changing its value by an imaginary
constant) so that for some constant C4 = C4(Ω0, Ω1, z),
(D.1.15)
|g(z)| ≤C4M,
z ∈Ω0,
M := max
z∈Ω1 log |f(z)| −log |f(z0)|.
Since the bound on the number of zeros (D.1.11) shows that
(D.1.16)
log |P(z)| ≥−log 1
δ C1M,
z ∈C \
[
j
D(zj, δ)
the estimate (D.1.13) follows from (D.1.15). (That estimate is stronger than
what is needed for (D.1.13) but we use it in an essential way in §7.4.)
Proof of (D.1.15). 1. The key component of the following estimate due to
Cartan: given arbitrary numbers zn ∈C, n = 1, ..., N and any η > 0 there
