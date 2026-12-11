---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-021-33-resolvent-at-zero-energy
section_title: "Resolvent at zero energy"
section_number: 3.3
pages: 126-135
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
3. RESOLVENT AT ZERO ENERGY
3. Theorem 3.14 shows that for any V there exists W such that the poles
of RV +εW (λ), 0 < ε < ε0 near λ0 are all simple.
In view of (3.2.18) the same holds for the poles of (I + V R0(λ)ρ)−1.
Then (3.2.20) and (3.2.17) show that it is suﬃcient to prove (3.2.19) in the
case of simple poles of RV (λ) and (I + V R0(λ)ρ)−1.
3. Suppose that λ is such a pole. Then (C.4.6) (the ﬁrst part of Theorem
C.11) gives
1
2πi tr
I
λ
(I + V R0(ζ)ρ)−1∂ζ(V R0(ζ)ρ)dζ = 1 = mR(λ),
proving the claim.
□
3.3. RESOLVENT AT ZERO ENERGY
Consider the operator PV , V ∈L∞
comp(Rn; R), where n > 1 is odd. Denote
by H0 the eigenspace of PV at 0:
H0 := {v ∈H2(Rn) : PV v = 0},
and let
Π0 : L2(Rn) →L2(Rn)
be the orthogonal projector onto H0.
We describe the structure of the resolvent RV (λ) at λ = 0, starting with
the following
LEMMA 3.16. We have
(3.3.1)
RV (λ) = −Π0
λ2 + iA1
λ
+ A(λ),
as operators L2
comp →L2
loc, where λ 7→A(λ) is holomorphic near 0 and
A1 : L2
comp →L2
loc is a symmetric operator such that PV A1 = 0.
REMARK. In the Lemma, the symmetry of A1 means that ⟨A1ϕ, ψ⟩=
⟨ϕ, A1ψ⟩, for ϕ, ψ ∈L2
comp(Rn).
Proof. 1. The upper bound on the resolvent in the upper half-plane,
(3.3.2)
∥RV (it)∥L2→L2 ≤1
t2 ,
t ∈(0, ε),
and the fact that λ 7→RV (λ) is a meromorphic family of operators imply
that we have the following decomposition:
RV (λ) = −A2
λ2 + iA1
λ
+ A(λ),
3.3. RESOLVENT AT ZERO ENERGY
127
where Aj : L2
comp →H2
loc are ﬁnite rank operators and A(λ) : L2
comp →H2
loc
is holomorphic near λ = 0. Since RV (it) is self-adjoint for t > 0, we see that
for ϕ, ψ ∈L2
comp(Rn),
(3.3.3)
⟨A2ϕ, ψ⟩= lim
t→0+⟨t2RV (it)ϕ, ψ⟩= lim
t→0+⟨ϕ, t2RV (it)ψ⟩= ⟨ϕ, A2ψ⟩,
and
⟨A1ϕ, ψ⟩= lim
t→0+⟨(tRV (it) + t−1A2)ϕ, ψ⟩
= lim
t→0+⟨ϕ, (tRV (it) + t−1A2)ψ⟩= ⟨ϕ, A1ψ⟩.
Hence Aj are symmetric on L2
comp. Since for ψ ∈L2
comp(Rn),
ψ = (PV −λ2)RV (λ)ψ
= −λ−2PV A2ψ + λ−1PV A1ψ + (A2 −λA1 + (PV −λ2)A(λ))ψ,
we obtain PV Aj = 0.
2. We now observe that (3.3.2) shows that A2 is bounded L2 →L2 and that
(3.3.3) is valid for all ϕ, ψ ∈L2, that is, A2 is selfadjoint. Since PV A2 = 0,
the range of A2 is contained in H0. To show that A2 = Π0, it remains to
verify that for each v ∈H0, we have A2v = v, and this follows by substituting
ϕ = v in (3.3.3):
⟨v, ψ⟩= ⟨t2RV (it)v, ψ⟩→⟨A2v, ψ⟩
as t →0 + .
□
In dimensions 5 or greater, we have A1 = 0:
THEOREM 3.17. Assume that n ≥5 is odd. Then
RV (λ) = −Π0
λ2 + A(λ),
where A(λ) : L2
comp →L2
loc is holomorphic at λ = 0.
Proof. 1. Since R0(λ) is injective on L2
comp ((−∆−λ2) is its left inverse), it
follows from (3.2.1) that, for λ near 0,
(3.3.4)
RV (λ) = R0(λ)(−eA2/λ2 + eA1/λ + eA(λ)),
where eAj, eA(λ) : L2
comp →L2
comp and eA(λ) is holomorphic near 0. For n ≥5,
in the notation of Theorem 3.3, and for ϕ ∈L2
comp(Rn),
R0(0)ϕ(x) = Pn(0)
Z
Rn
ϕ(y)
|x −y|n−2 dy ∈L2(Rn),
∂λR0(0)ϕ(x) = (iPn(0) + P ′
n(0))
Z
Rn
ϕ(y)
|x −y|n−3 dy ∈L2(Rn),
128
3. RESOLVENT AT ZERO ENERGY
and the asymptotics are given by c/|x|n−2 and c′/|x|n−3, respectively. For
n ≥7 this means that R0(0)ϕ, ∂λR0(0)ϕ ∈L2(Rn). This is also true for
n = 5 as using (3.1.16) we check that iP5(0) + P ′
5(0) = 0. Hence
R0(0)ϕ,
∂λR0(0)ϕ ∈L2,
for ϕ ∈L2
comp, n ≥5.
From this we conclude that
A1(L2
comp) =

R0(0) eA1 −∂λR0(0) eA2

(L2
comp)
⊂R0(0)(L2
comp) + ∂λR0(0)(L2
comp) ⊂L2.
Since PV A1 = 0, it follows that A1 : L2
comp →H0.
2. We now take ψ ∈L2
comp, v ∈H0, and consider, for t > 0,
0 = t⟨RV (it)v, ψ⟩−t−1⟨v, ψ⟩= ⟨v, tRV (it)ψ −t−1⟨v, ψ⟩
= i⟨v, A1ψ⟩+ t⟨v, A(it)ψ⟩+ t−1⟨v, Π0ψ⟩−t−1⟨v, ψ⟩
= i⟨v, A1ψ⟩+ t⟨v, A(it)ψ⟩+ t−1⟨Π0v, ψ⟩−t−1⟨v, ψ⟩
→i⟨v, A1ψ⟩,
t →0+,
as Π0v = v.
Since A1ψ ∈H0 we can take v = A1ψ to conclude that
A1 ≡0.
□
We now concentrate on the interesting case1 of n = 3.
We start by
analysing the asymptotic behaviour of the elements of H0:
LEMMA 3.18. Assume that n = 3 and v ∈H0. Then:
1. v = R0(0)f, where f = −V v = −∆v ∈L2
comp(R3) and
R
R3 f = 0.
2. Uniformly in θ ∈S2 and locally uniformly in y ∈R3,
(3.3.5)
v(y + rθ) =
1
4πr2
3
X
j=1
bjθj +
3
8πr3
3
X
j,k=1
(Bjk −2bjyk) θjθk
−
1
8πr3
3
X
j=1
(Bjj −2bjyj) + O
 1
r4

,
r →+∞,
where
(3.3.6)
bj(v) =
Z
R3 xjf(x) dx,
Bjk(v) =
Z
R3 xjxkf(x) dx.
3. For y ∈R3 and r > 0,
(3.3.7)
Iv(r, y) :=
Z
S2 v(y + rθ) dθ = O(r−4),
r →+∞
1This detailed analysis will not be needed in the rest of the book but it contains ideas behind
the important study of more general potentials – see references in §3.13.
3.3. RESOLVENT AT ZERO ENERGY
129
locally uniformly in y.
Proof. 1. We have for all λ ∈C, (−∆−λ2)RV (λ) : L2
comp →L2
comp and,
usings (3.2.1),
(3.3.8)
RV (λ) = R0(λ)(−∆−λ2)RV (λ).
From (3.3.1), we see that Π0 = R0(0)(−∆)Π0, and, since PV Π0 = 0, that
(−∆)Π0 = −V Π0 : L2
comp →L2
comp.
By Lemma 3.16, v ∈H0 is in the image of Π0. Therefore, v = R0(0)f, where
f = (−∆)v = −V v ∈L2
comp.
2. Since R0(0)(x, y) =
1
4π|x−y|, we write
v(y + rθ) = 1
4π
Z
R3
f(x)
|x −y −rθ| dx =
1
4πr
Z
R3
f(x)
|θ −r−1(x −y)| dx
=
1
4πr
Z
R3 f(x)(1 −2r−1⟨θ, x −y⟩+ r−2|x −y|2)−1/2 dx.
We now use the Taylor expansion (1 + s)−1/2 = 1 −1
2s + 3
8s2 + O(s3). In
particular, we get
(3.3.9)
v(rθ) =
1
4πr
Z
R3 f + O
 1
r2

;
since v ∈L2, this implies that
R
R3 f = 0. Expanding (1 −2r−1⟨θ, x −y⟩+
r−2|x −y|2)−1/2 up to an O(r−3) remainder, we get (3.3.5).
3. Using the formulas
Z
S2 θj dθ = 0,
Z
S2 θjθk dθ = 4π
3 δjk,
we see that the spherical integrals of the terms on the right-hand side
of (3.3.5) are zero, except for the O(r−4) remainder.
□
We now want to understand the asymptotics, as t →0+, of the function
RV (it)v ∈L2 for v ∈H0. We ﬁrst consider R0(it)v:
LEMMA 3.19. Suppose that n = 3 and assume that v ∈H0. Then we
have the following asymptotic expansion in L2
loc as t →0+:
(3.3.10)
R0(it)v = Kv + tJv + O(t3/2),
where, using the notation of (3.3.7),
Kv(y) = 1
4π
Z ∞
0
rIv(r, y) dr,
Jv(y) = −1
4π
Z ∞
0
r2Iv(r, y) dr.
130
3. RESOLVENT AT ZERO ENERGY
Moreover, Jv(y) is a polynomial of order 1 in y and
(3.3.11)
∂yjJv(y) = −bj(v)
12π ,
1 ≤j ≤3,
where bj(v) are deﬁned in (3.3.6).
Proof. We write
R0(it)v(y) = 1
4π
Z
R3
e−t|x−y|
|x −y| v(x) dx = 1
4π
Z ∞
0
re−trIv(r, y) dr.
We now use the expansion e−s = 1−s+O(s3/2), valid uniformly in s ∈[0, ∞),
with s = tr. By part 3 of Lemma 3.18, we have locally uniformly in y,
Iv(r, y) = O(r−4) as r →+∞. We moreover have Iv(r, y) = O(1) uniformly
in r, y, since v ∈H2(R3) ⊂L∞(R3). Then the integral
Z ∞
0
r1+αIv(r, y) dr
converges absolutely for α = 0, 1, 3/2, which gives (3.3.10).
To show (3.3.11), we use the divergence theorem for the vector ﬁeld
v(x)ej to obtain
(3.3.12)
∂yj
Z R
0
r2Iv(r, y) dr = ∂yj
Z
B(y,R)
v(x) dx =
Z
B(y,R)
∂jv(x) dx
= R2
Z
S2 θjv(y + Rθ) dθ.
By (3.3.5), this converges as R →+∞to bj/3, locally uniformly in y,
proving (3.3.11).
□
The operator v 7→Kv can be characterized in terms of the principal
value integrals:
LEMMA 3.20. Assume that n = 3 and let v ∈H0 and ϕ ∈L2
comp and put
u := R0(0)ϕ ∈L2
loc. Then the limit
(3.3.13)
⟨v, u⟩0 :=
lim
R→+∞
Z
B(y,R)
v(x)u(x) dx
exists, is independent of y, and
(3.3.14)
⟨v, u⟩0 = ⟨Kv, ϕ⟩.
Proof. For y, y′ ∈R3 and large R, we proceed as in (3.3.12) to obtain
(3.3.15)
∂y′
j
Z
B(y′,R)
v(x)
|x −y| dx = R2
Z
S2 θj
v(y′ + Rθ)
|y′ −y + Rθ| dθ.
3.3. RESOLVENT AT ZERO ENERGY
131
Since v(x) = O(|x|−2) by (3.3.5), we see that (3.3.15) is O(R−1), locally
uniformly in y, y′, implying that
Z
B(y,R)
v(x)
|x −y| dx −
Z
B(y′,R)
v(x)
|x −y| dx = O(R−1).
Then for each ﬁxed y′,
⟨Kv, ϕ⟩= 1
4π
lim
R→+∞
Z
R3 ϕ(y)
Z
B(y,R)
v(x)
|x −y| dxdy
= 1
4π
lim
R→+∞
Z
R3 ϕ(y)
Z
B(y′,R)
v(x)
|x −y| dxdy
=
lim
R→+∞
Z
B(y′,R)
u(x)v(x) dx,
yielding (3.3.13).
□
To characterize A1, we consider the following space of resonant states at
zero:
eH0 := {v ∈H2
loc(R3) : PV v = 0, v = R0(0)(−∆v)}.
By part 1 of Lemma 3.18, we see that H0 ⊂eH0. Moreover, by (3.3.9) (which
applies to any function of the form R0(0)f with f ∈L2
comp) and since |x|−2
lies in L2 near inﬁnity, we see that
(3.3.16)
H0 =

v ∈eH0

Z
R3 ∆v(x) dx = 0

.
Since ∆v = V v it follows immediately that H0 has codimension at most one
in eH0:
(3.3.17)
emR(0) := dim( eH0/H0) ≤1.
LEMMA 3.21. 1. The image of A1 lies inside eH0.
2. If v ∈eH0, then
(3.3.18)
v −A1(V )
4π
Z
R3 ∆v(x)dx ∈H0.
Proof. 1. It follows from (3.3.8) that
iA1 = R0(0)(−∆)iA1 + ∂λR0(0)∆Π0.
Since
∂λR0(0)(x, y) = i
4π
and
Z
R3 ∆v = 0,
v ∈H0,
we have
∂λR0(0)∆Π0 = 0.
132
3. RESOLVENT AT ZERO ENERGY
Therefore, A1 = R0(0)(−∆)A1. Together with PV A1 = 0 this shows that
the image of A1 lies in eH0.
2. From by the resolvent identity, RV (λ) = R0(λ) −RV (λ)V R0(λ), we see
that for ρ ∈C∞
c (R3) equal to one near supp V
(3.3.19)
R0(λ)V = RV (λ)ρ(PV −λ2)R0(λ)V : L2 →L2
loc.
We now apply (3.3.19) to −v, recalling from Lemma 3.18 that v = −R0(0)V v:
−R0(λ)V v = −

−Π0
λ2 + iA1
λ
+ A(λ)

ρ(PV −λ2)R0(λ)V v
= Π0ρv + 1
2Π0ρPV ∂2
λR0(0)V v −iA1ρPV ∂λR0(0)V v + λg(λ),
where g(λ) ∈L2
loc(R3) is holomorphic. (The singular terms have to cancel
out as the left hand side is holomorphic in λ). Putting λ = 0 we obtain
v = Π0
 ρv + 1
2ρPV ∂2
λR0(0)V v

−iA1ρPV ∂λR0(0)V v.
3. It follows that for g = −iρPV ∂λR0(0)V v, we have v −A1g ∈H0. We now
calculate
g(x) = V (x)
4π
Z
R3 V (y)v(y)dy = V (x)
4π
Z
R3 ∆v(y)dy
completing the proof.
□
We ﬁnally split A1 into two parts, one produced by functions from H0
and one orthogonal to it in a certain sense:
LEMMA 3.22. Deﬁne the operator
(3.3.20)
T : L2
comp(R3) →L2
loc(R3),
Tf(x) =
1
12π
Z
R3⟨x, y⟩f(y) dy.
In the notation of (3.3.17) we have:
1. If emR(0) = 0, then A1 = Π0V TV Π0.
2. If emR(0) = 1, then
(3.3.21)
A1 = Π0V TV Π0 + 4π(u0 ⊗¯u0),
where u0 is the unique element of eH0 satisfying
(3.3.22) u0(x) =
1
4π|x| + O
 1
|x|2

,
|x| →∞,
⟨u0, v⟩0 = 0 for v ∈H0,
where ⟨•, •⟩0 is deﬁned by (3.3.13).
REMARK. Since Lemma 3.18 (part 1) shows that Π0(V ) = 0 we could
replace the operator T in (3.3.21) by the operator
(3.3.23)
G3f(x) := −1
24π
Z
R3 |x −y|2f(y) dy.
3.3. RESOLVENT AT ZERO ENERGY
133
Indeed, |x −y|2 = |x|2 −2⟨x, y⟩+ |y|2 and if T1f(x) :=
R
R f(y)|y|2dy/12π (a
constant function) then
Π0V TV Π0 = Π0V G3V Π0 −Π0V T1V Π0 −Π0V T ∗
1 V Π0.
But Π0V T1f = (T1f)Π0(V ) = 0.
Proof. 1. Suppose that v ∈H0 and ψ ∈L2
comp and take ρ ∈C∞
c (R3) such
that ρV = V and ρψ = ψ. Since (P + t2)v = t2v, we have v = t2R0(it)v for
t > 0. Hence,
⟨v, ψ⟩= t2⟨RV (it)v, ψ⟩= t2⟨v, RV (it)ψ⟩
= t2⟨v, R0(it)(−∆+ t2)RV (it)ψ⟩
= t2⟨R0(it)v, ρ(−∆+ t2)RV (it)ψ⟩,
(3.3.24)
where in the last equality we used that
(−∆+ t2)RV (it)ψ = (I −V RV (it))ψ = ρ(I −V RV (it))ψ
= ρ(−∆+ t2)RV (it)ψ.
2. We next write the following expansion in L2
comp as t →+0 (note that
(−∆)Π0 = −V Π0 and (−∆)A1 = −V A1):
(3.3.25)
ρ(−∆+ t2)RV (it)ψ = (−∆)Π0ψ
t2
+ (−∆)A1ψ
t
+ O(1).
3. Combining (3.3.10) (Lemma 3.19) with (3.3.24) and (3.3.25) gives
⟨v, ψ⟩= ⟨Kv, (−∆)Π0ψ⟩+ t⟨Jv, (−∆)Π0ψ⟩+ t⟨Kv, (−∆)A1ψ⟩+ O(t3/2).
The terms next to the ﬁrst power of t give in the limit t →0+,
(3.3.26)
⟨Jv, (−∆)Π0ψ⟩+ ⟨Kv, (−∆)A1ψ⟩= 0.
4. We evaluate the ﬁrst term in (3.3.26). By part 1 of Lemma 3.18, we have
R
R3(−∆)Π0ψ = 0. By part 3 of the same lemma, we then have
⟨Jv, (−∆)Π0ψ⟩= −1
12π
3
X
j=1
bj(v)
Z
R3 xj(−∆Π0ψ)(x) dx
= −1
12π
3
X
j=1
bj(v)bj(Π0ψ).
Since bj(v) is equal to the integral of −xjV v, we have
⟨Jv, (−∆)Π0ψ⟩= −1
12π
Z
R3
Z
R3⟨x, y⟩V (x)V (y)v(x)Π0ψ(y) dxdy
= −⟨v, Π0V TV Π0ψ⟩.
134
3. UPPER BOUNDS ON THE NUMBER OF RESONANCES
5. Returning to (3.3.26), by Lemma 3.20
⟨Kv, (−∆)A1ψ⟩= ⟨v, A1ψ⟩0,
which inserted into (3.3.26) gives
⟨v, (A1 −Π0V TV Π0)ψ⟩0 = 0.
Thus the image of eA1 := A1 −Π0V TV Π0 lies inside eH0 and is orthogonal
to H0 with respect to the generalization ⟨·, ·⟩0 of the L2 inner product on
H0. In the case emR(0) = 0, we then have eA1 = 0.
6. We now consider the case emR(0) = 1. Let u0 ∈eH0 be deﬁned by (3.3.22):
from (3.3.16) we see that such u0 exists and is unique. The discussion in
Step 5 shows that the image of eA1 is contained in the span of u0. Since eA1
is symmetric, we have for some c ∈C,
eA1 = c(u0 ⊗¯u0).
To ﬁnd c, we apply (3.3.18) to u0. Since V is L2 orthogonal to the space
H0 by part 1 of Lemma 3.3.5, we have Π0(V ) = 0. Moreover, using the
expansion in (3.3.22) and the fact that u0 = R0(0)(−∆u0) we obtain (see
(3.3.9))
(3.3.27)
Z
R3(−∆u0)(x)dx =
Z
R3(−V (x)u0(x))dx = 1.
From (3.3.18) we obtain
u0 +
eA1(V )
4π
∈H0.
However, eA1(V ) = −cu0 and thus c = 4π, ﬁnishing the proof.
□
We summarize the ﬁndings of this section in
THEOREM 3.23 (RV (λ) near 0 for n ≥3 odd). 1.
Suppose that
V ∈L∞
comp(R; R) and that mR(0) > 0. Then
(3.3.28)
RV (λ) = −Π0
λ2 + iA1
λ
+ A(λ) ,
where λ 7→A(λ) is holomorphic near 0, Π0 is the orthogonal projection onto
the space of L2 solutions to PV u = 0 and A1 is described by Lemma 3.22.
2. For n ≥5, (3.3.28) holds with A1 = 0.
We can now reinterpret emR(0) deﬁned in (3.3.17) as the multiplicity of
the “genuine” resonance at zero, corresponding to a resonant state which is
not an eigenstate:
(3.3.29)
emR(0) = mR(0) −tr Π0.
