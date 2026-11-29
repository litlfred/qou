---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-039-45-complex-scaling
section_title: "Complex scaling"
section_number: 4.5
pages: 275-296
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
275
where T is holomorphic hear λ and
F(ω) = bf(λω),
f(x) := [∆, χ1]u(x),
G(θ) = bg(−¯λθ),
g(x) := [∆, χ2]v(x).
We also note that
(−∆−λ2)(1 −χ1)u = f,
(−∆−¯λ2)(1 −χ2)v = g.
5. To prove that S(ζ) has a pole at ζ = λ we need to show that F̸ = 0 and
G̸ = 0. We note that f ∈C∞
c (Rn) and hence ˆf is an entire function on Cn.
If F ≡0 then
f(eiθη) ≡0 for η ∈Σ ∩Rn,
where
λ = eiθ|λ|,
Σ := {η · η = |λ|2} ⊂Cn,
η · η =
n
X
j=1
η2
j ,
η ∈Cn.
Since Σ∩Rn is a totally real submanifold of the complex variety Σ, f(eiθη) ≡
0 for η ∈Σ. This implies that
W(ξ) =
f(ξ)
ξ · ξ −λ2 = e−2iθf(eiθη)
η · η −|λ|2 ,
ξ = eiθη,
ξ ∈Cn,
is an entire function. Paley-Wiener theorem as applied in [H¨oI, Theorem
7.3.2] shows that W = ˆw, w ∈C∞
c (Rn). By Theorem 4.9
(−∆−λ2)((1 −χ1)u −w) = 0,
((1 −χ1)u −w) |Rn\B(0,R) = (R0(λ)g)|Rn\B(0,R),
where g ∈L2
comp(Rn \ B(0, R0)). Applying the opposite implication in The-
orem 4.9 with P = −∆we conlude that (1 −χ1)u −w would be a resonant
state for −∆. Hence (1 −χ1)u = w ∈C∞
c (Rn) which contradicts the fact
that u is a nontrivial element of 1lRn\B(0,R0) Πλ(Hcomp). We conclude that
F̸ = 0.
A similar argument shows that G̸ = 0 and hence emR(λ) = 1 implies that
Nλ(S−1) = 1, completing the proof.
□
4.5. COMPLEX SCALING
So far resonances for black box perturbations were deﬁned as poles of the
meromorphic continuation of the resolvent. The structure of that continua-
tion near the poles given in Theorem 4.7 shows that it behaves like a resol-
vent of a non-self-adjoint operator. The method of complex scaling allows
an equivalent deﬁnition: instead continuing the resolvent, the Hamiltonian
P is deformed to a non-self-adjoint Hamiltonian Pθ and the resonances λ2
276
4. BLACK BOX SCATTERING IN Rn
with arg λ2 > −2θ are the eigenvalues of Pθ: for −2θ < arg z < 2π −2θ,
Pθ −z is a Fredholm operator on suitable spaces. The advantage of this
method is both practical and theoretical. It allows numerical calculation of
resonances by discretizing Pθ and it provides access to method from spectral
theory of non-self-adjoint operators. That will become particulary apparent
in Part 3.
In the simple but instructive setting of dimension one the method was
described in Section 2.7.
4.5.1. The complex scaled operator. For 0 ≤θ < π, let Γθ ⊂Cn be
the following deformation of Rn ⊂Cn:
Γθ ∩BCn(0, R1) = BRn(0, R1) ,
Γθ ∩Cn \ BCn(0, R2) = eiθRn ∩Cn \ BCn(0, R2) ,
Γθ = fθ(Rn),
fθ : Rn →Cn is injective.
(4.5.1)
Here we take R0 < R1 < R2 where R0 is the same as in (4.1.1). Since no
deformation is performed in B(0, R1) we can consider Γθ \ B(0, R1) as a
deformation of Rn \ B(0, R1).
The next deﬁnition and lemma will allow us to deﬁne the deformation
of P to an operator on C∞(Γθ) in a coordinate free way.
DEFINITION 4.28 (Totally real submanifolds). (i) An n-dimensional
smooth submanifold M of Cn ≃R2n is called (maximally) totally real if for
any m ∈M,
(4.5.2)
TmM ∩iTmM = {0},
where we identify the tangent space TmM with a subspaces of R2n ≃Cn.
(ii) If u ∈C∞(M) then ˜u ∈C∞(Cn) is called an almost analytic extension
of u if
(4.5.3)
¯∂zj ˜u(z) = O(d(z, M)∞),
z ∈Cn.
We ﬁrst see that it is easy to ﬁnd totally real submanifolds of the form
(4.5.1):
LEMMA 4.29 (Totally real deformations of Rn). Suppose that Γθ ⊂
Cn is given by (4.5.1). Then it is totally real if and only if
(4.5.4)
det(∂xfθ)̸ = 0.
In particular, if 0 ≤θ < π/2 and
(4.5.5)
fθ(x) = x + i∂xFθ : Rn →Cn
where Fθ : Rn →R is a convex function then Γθ is totally real.
4.5. COMPLEX SCALING
277
Proof. 1. Since (4.5.4) is a statement about derivatives we can assume that
fθ =: A ∈Mn×n(C) is a linear function and M := Γθ is a (real) linear
subspace of Cn ≃R2n, M = A(Rn).
2.
The condition that M ∩iM̸ = 0 is equivalent to the existence of
an invertible B ∈Mn×n(C) (a complex linear transformation) such that
B(M) = Rn ⊂Cn. Indeed, if M is totally real and e1, . . . , en is a real basis
of M, then it is a complex basis of Cn. We then deﬁne by B as mapping
e1, . . . , en to the canonical basis of Cn. Since B(ix) = iB(x) the converse is
clear.
3. Hence, if det A̸ = 0 we can take B = A−1 and M is totally real. If M
is totally real then B ◦A : Rn →Rn is an invertible (real) matrix, and in
particular det A̸ = 0.
□
For simplicity we will restrict our attention to the case of Γθ given by
(4.5.6)
0 ≤θ < π/2,
fθ given by (4.5.5) where Fθ is convex.
For scaling for angles greater than π/2 (which, as we will see, would recover
all resonances in odd dimension case) see [SZ91].
EXAMPLE. We can construct a convex Fθ so that Γθ = fθ(Rn) with fθ
given by (4.5.5) satisﬁes (4.5.1) as follows. Take g ∈C∞(R; [0, 1]) such that
g(t) = 0 for t ≤R1 ,
g(t) = 1
2t2 for t ≥2R1,
g′′(t) ≥0.
We note that these assumptions imply that g′ is non-decreasing and hence
g′ ≥0. We then put
Fθ(x) = tan θ g(|x|),
0 ≤θ < 1
2π.
It follows that
∂2
xFθ(x) = tan θ
g′(|x|)
|x|3 (|x|2I −x ⊗x) + g′′(|x|)
|x|2
x ⊗x

is positive deﬁnite and ∂2
xFθ = tan θI for |x| > 2R1.
We now show that smooth functions on totally real submanifolds have
almost analytic extensions which can use to deﬁne restrictions of holomor-
phic diﬀerential operotors:
LEMMA 4.30 (Totally real submanifolds and almost analytic ex-
tensions). Suppose that M is a totally real submanifold of Cn. Then every
u ∈C∞(M) has an almost analytic extension to Cn in the sense of (4.5.3).
If eP = P
|α|≤m aα(z)∂α
z is a holomorphic diﬀerential operator near M
(aα are holomorphic in Cn near M) then eP deﬁnes a unique diﬀerential
operator PM whose action on C∞(M) is given by
(4.5.7)
PMu = eP(˜u)|M.
278
4. BLACK BOX SCATTERING IN Rn
Proof. 1. We recall that for any v ∈C∞
c (Rn) and an open set eV ⊂Cn,
supp v ⊂V , we can ﬁnd ev ∈C∞
c (Cn) such that
(4.5.8)
ev|Rn = u,
¯∂zjev(z) = O(| Im z|∞),
supp ev ⊂eV ,
∂¯zj := 1
2(∂xj + i∂yj),
z = x + iy,
x, y ∈Rn,
see for instance [DS99, (8.1),(8.2)]. That gives almost analytic extensions
in the case of M = Rn.
2. Using a partition of unity we only need to construct extensions of u ∈
C∞
c (U), where U ⊂M is given by U = f(B(0, r)), B(0, r) = {x ∈Rn : |x| <
r}, f : Rn →Cn. From Lemma 4.29 we see that ∂xf(x) is non-degenerate
for x in a neighbourhood of B(0, r) (we can decrease r). Let ef : Cn →Cn be
an almost analytic extension of f. Then, ∂z ef|B(0,r) = ∂xf is non-degenerate.
Hence for some neighbourhoods eV , eU ⊂Cn of B(0, r) and U respectively,
ef : eV →eU is a diﬀeomorphism. In addition, ef−1 is almost analytic as well.
To see this we write z = x + iy, ζ = ξ + iη, x, y, ξ, η ∈Rn, z = ef(ζ, ¯ζ) and
ζ = eg(z, ¯z), eg := ef−1. Then, since d(z, M) ∼| Im ζ|,
∂zζ
∂¯zζ
∂z ¯ζ
∂¯z ¯ζ

=
∂ζz
∂¯ζz
∂ζ ¯z
∂¯ζ ¯z
−1
=

∂ζz
O(| Im ζ|∞)
O(| Im ζ|∞)
∂ζz
−1
=

(∂ζz)−1
O(| Im ζ|∞)
O(| Im ζ|∞)
(∂ζz)−1

=

∂zζ
O(d(M, z)∞)
O(d(M, z)∞)
∂¯z ¯ζ

.
3. Using (4.5.8) we now deﬁne
(4.5.9)
eu = ev ◦ef−1,
v := u ◦f ∈C∞
c (B(0, r)),
supp ev ⊂eV .
Using almost analyticity of ev and ef−1 we obtain
¯∂zj eu = ∂ζ
∂¯zj
· ∂ev
∂ζ + ∂¯ζ
∂¯zj
· ∂ev
∂¯ζ = O(d(M, z)∞),
which shows that eu is an almost analytic continuation of u.
4. Arguing as in Steps 2 and 3, we can assume that M = Rn and that the
coeﬃcients of eP satisfy ∂¯zaα(z) = O(| Im z|∞). To deﬁne PRn, we then to
show that if eu is almost analytic and u|Rn = 0 then eP eu|Rn = 0. But this
follows by induction from showing that ∂zeu|Rn = 0, which is obvious since
∂zeu = ∂xeu + O(| Im z|∞).
□
We can now deﬁne the complex scaled operator, Pθ:
4.5. COMPLEX SCALING
279
DEFINITION 4.31 (The complex scaled operator). Suppose that Γθ
is given by (4.5.1) with fθ satisfying (4.5.6). Suppose that P is a black box
Hamiltonian in the sense of Deﬁnition 4.1. With χ ∈C∞
c (B(0, R1)) equal
to 1 on B(0, R0), (so that 1 −χ is a smooth function on Rn and Γθ), deﬁne
Hθ = HR0 ⊕L2(Γθ \ B(0, R0)),
Dθ = {u ∈Hθ : χu ∈D,
(1 −χ)u ∈H2(Γθ),
Pθu = P(χu) + (−∆θ)((1 −χ)u),
(4.5.10)
where
(4.5.11)
∆θ := ∆Γθ
is deﬁned using (4.5.7).
Using Fθ in (4.5.6) we calculate −∆θ. First we note that for z = x +
i∂xFθ(x) we have
(4.5.12)
∂
∂z =
∂x
∂z
T ∂
∂x = (I + iF ′′
θ (x))−1 ∂
∂x,
where F ′′
θ (x) := ∂2
xFθ : Rn →Rn is a symmetric matrix.
Since −∆θ = ∂z · ∂z (see (4.5.7)) we obtain, in the coordinates x ∈Rn
on Γθ,
(4.5.13) −∆θu =
 (I + iF ′′
θ (x))−1∂x

·
 (I + iF ′′
θ (x))−1∂xu

, u ∈C∞(Γθ).
The symbol of this operator is given by
(4.5.14)
σ(∆θ)(x, ξ) = ((I + iF ′′
θ (x))−1ξ) · ((I + iF ′′
θ (x))−1ξ).
Here we used (x, ξ) as coordinates on T ∗Γθ ≃T ∗Rn.
We now have
THEOREM 4.32 (Ellipticity of ∆θ). The operator ∆θ deﬁned in (4.5.11)
is an elliptic diﬀerential operator of order two:
(4.5.15)
|ξ|2/C ≤|σ(∆θ)(x, ξ)| ≤C|ξ|2
Proof. By homogeneity in ξ we need to show that for ξ̸ = 0,
((I + iF ′′
θ (x))−1ξ) · ((I + iF ′′
θ (x))−1ξ)̸ = 0.
Noting that I + (F ′′
θ (x))2 is invertible (F ′′
θ (x) is real and symmetric) it is
enough to show that for η̸ = 0,
((I −iF ′′
θ (x))η) · ((I −iF ′′
θ (x))η)̸ = 0,
η := (I + (F ′′
θ (x))2)−1ξ̸ = 0.
The left hand side is equal to
(4.5.16)
|η|2 −|F ′′
θ (x)η|2 −2i⟨F ′′
θ (x)η, η⟩.
280
4. BLACK BOX SCATTERING IN Rn
Since F ′′
θ (x) is positive semideﬁnite (our convexity assumption),
⟨F ′′
θ (x)η, η⟩= 0 =⇒F ′′
θ (x)η = 0.
This concludes the proof as then the real part is equal to |η|2.
□
Using invertibility of
−e−2iθ∆−λ2 = e−2iθ(−∆−(eiθλ)2) : H2(Rn) →L2(Rn),
for Im(eiθλ) > 0 and the ellipticity of ∆θ it is easy to show that
−∆θ −λ2 : H2(Γθ) →L2(Γθ) is a Fredholm operator for Im(eiθλ) > 0,
see Exercise 4.8. Instead we will show that −∆θ −λ2 is invertible for this
range of λ’s and describe the inverse using the kernel of R0(λ).
4.5.2. The resolvent of −∆θ. We will construct explicitly the inverse of
−∆θ −λ2 where ∆θ is given by (4.5.11):
Rθ(λ) := (−∆θ −λ2)−1 : L2(Γθ) →H2(Γθ),
Im(eiθλ) > 0.
The operators Rθ(λ) will then form a holomorphic family of operators in
the half plane −θ < arg λ < π −θ.
The idea is to extend |x −y| = ((x −y) · (x −y))
1
2 holomorphically from
Rn × Rn to a complex neighbourhood of
[
0≤θ≤θ0
Γθ × Γθ ⊂Cn × Cn.
Hence we start with:
LEMMA 4.33 (Well deﬁned square root). Suppose that Γθ is given by
(4.5.1) with fθ given by (4.5.6), 0 ≤θ < π/2. Then for z, w ∈Γθ,
(4.5.17)
Im(z −w) · (z −w) ≥0,
where for v, v′ ∈Cn, v · v′ := v1v′
1 + · · · + vnv′
n. Moreover,
(4.5.18)
(z −w) · (z −w) = 0 =⇒z = w.
In particular, the branch of the square root
(4.5.19)
((z −w) · (z −w))
1
2 ,
z, w ∈Γθ,
which is positive for positive arguments is well deﬁned and
(4.5.20)
 Im
Re

((z −w) · (z −w))
1
2 ≥0,
z, w ∈Γθ.
4.5. COMPLEX SCALING
281
Proof. 1. For z = x + i∂xFθ(x) and w = y + i∂xF(y)
Im(z −w) · (z −w) = 2⟨F ′
θ(x) −F ′
θ(y), x −y⟩.
(4.5.21)
2. Deﬁne
A(x, y) :=
Z t
0
F ′′
θ (tx + (1 −t)y)dt,
which, by the convexity assumption on Fθ is a positive semideﬁnite matrix.
Since F ′
θ(x) −F ′
θ(y) = A(x, y)(x −y),
⟨F ′
θ(x) −F ′
θ(y), x −y⟩= ⟨A(x, y)(x −y), x −y⟩≥0,
proving (4.5.17).
3. To see (4.5.18) we note that ⟨A(x, y)(x−y), x−y⟩= 0 implies A(x, y)(x−
y) = 0, that is F ′
θ(x)−F ′
θ(y) = 0. Hence 0 = (z−w)·(z−w) = ⟨x−y, x−y⟩,
implies x = y.
□
We can now proceed with the following deﬁnition:
DEFINITION 4.34 (Complex scaling of the free resolvent). For
Im(λeiθ) > 0, 0 ≤θ < π/2, we deﬁne the following operator C∞
c (Γθ) →
C∞(Γθ):
Rθ(λ)ϕ(z) =
Z
Γθ
R0(λ, z −w)ϕ(w)dw,
ϕ ∈C∞
c (Γθ),
(4.5.22)
where, in the notation of (3.1.16) and (4.5.19),
(4.5.23)
R0(λ, w) =
eiλ(w·w)
1
2
((w · w))
1
2 )n−2 Pn(λ (w · w)
1
2 ),
dw := det(I + iF ′′
θ (y))dy.
INTERPRETATION. The element of integration, dw, is given by
dw = dw1 ∧· · · dwn = det(I + iF ′′
θ (y))dy,
w = y + i∂yFθ(y) ∈Γθ.
(4.5.24)
The integral in (4.5.22) should then be considered as a contour integral
– see [Zw12, §13.2] for a down-to-earth review.
For u, v ∈C∞
c (Γθ), let
eu, ev ∈C∞
c (Cn) be their almost analytic extensions. We have
∂wj eu(w) dw1 ∧· · · dwn = (−1)j−1d(eu(w) dw1 · · · dwj−1 ∧dwj+1 · · · dzn)
−
n
X
k=1
¯∂wkeu d ¯wk ∧dw1 · · · dwj−1 ∧dwj+1 · · · dwn,
282
4. BLACK BOX SCATTERING IN Rn
and the second term on the right vanishes on Γθ. Hence by Stokes’s theorem
(4.5.25)
Z
Γθ
∂wj eu(w)v(w)dw = −
Z
Γθ
u(w)∂wjev(w)dw.
The next result shows that Rθ(λ) is in fact the inverse of −∆θ −λ2:
THEOREM 4.35 (Resolvent of ∆θ). For Im(eiθλ) > 0, 0 ≤θ < π/2,
Rθ(λ) : C∞
c (Γθ) →C∞(Γθ) given by (4.5.22) extends to an operator
(4.5.26)
Rθ(λ) : L2(Γθ) →H2(Γθ),
which is the two sided inverse of −∆θ −λ2. Moreover, for δ > 0
(4.5.27)
Im λ > δ Re λ ≥0 =⇒
Rθ(λ) = Oδ((Im λ)−2) : L2(Γθ) →L2(Γθ).
Proof. 1. We ﬁrst refer to Theorem 3.3 for the properties of Pn appearing
in (4.5.23). They give
(4.5.28)
|R0(λ, w)| ≤CeRe(iλ(w·w)
1
2 (|(w · w)
1
2 |2−n + λ
n−3
2 |(w · w)
1
2 |−n−1
2 ).
In fact,
|ζ2−nPn(λζ)| ≤an|ζ|2−n(1 + |λζ| + · · · + |λζ|
n−3
2 )
≤an n−1
2 |ζ|2−n(1 + |λζ|
n−3
2 ) ≤bn(|ζ|2−n + |λ|
n−3
2 |ζ|−n−1
2 ).
2. Let δ := Im(eiθλ)/|λ|. Since Γθ ∩Cn \ B(0, R2) = eiθRn \ B(0, R2),
Re

iλ ((z −w) · (z −w))
1
2

= Re

iλ(eiθ + O((1 + |z| + |w|)−1))

|z −w|
= −Im(eiθλ)|z −w| + O((1 + |z| + |w|)−1)|λ|)|z −w|
= −Im(eiθλ)
 1 + O(δ−1(1 + |z| + |w|)−1)

|z −w|,
z, w ∈Γθ.
From (4.5.18) and again from the fact that Γθ agrees with eiθR outside of a
ball in Cn, we deduce that
(4.5.29)
|((z −w) · (z −w)
1
2 | ≥|z −w|/C,
z, w ∈Γθ.
We also trivially have
Re

iλ ((z −w) · (z −w))
1
2

≤|λ||z −w|.
4.5. COMPLEX SCALING
283
Using these three inequalities in (4.5.23) and (4.5.28) gives, with Cj’s de-
pending on λ and δ,
Z
Γθ
|R0(λ, z −w)||dw| ≤C0
Z
Γθ∩{|z−w|≥C0}
e−|z−w|/C0
|z −w|
n−1
2
|dw|
+ C0
Z
Γθ∩{|z−w|≤C0}
|z −w|2−n|dw|
≤C1
Z ∞
0
e−r/C0r
n−1
2 dr + C1 ≤C2,
where |dw| = | det(I + iF ′′
θ (y))|dy. The same estimate holds when we in-
tegrated with respect to |dz|.
Hence the boundedness on L2(Γθ) follows
from Schur’s criterion (A.5.3). Since Theorem 4.32 gave us ellipticity of ∆θ,
(4.5.26) follows.
3. Now suppose that for 0 < δ ≤1, Im λ > δ Re λ ≥0. Then for ζ ∈C
satisfying Re ζ, Im ζ ≥0,
Re(iλζ) = −Im λ Re ζ −Re λ Im ζ
≤−Im λ(Re ζ + δ Im ζ) ≤−δ Im λ|ζ|.
In view of (4.5.20) we can apply this inequality with ζ := ((z −w)·(z −w))
1
2
to obtain
Re(iλ((z −w) · (z −w))
1
2 ) ≤−δ Im λ|((z −w) · (z −w)
1
2 |,
z, w ∈Γθ.
Hence, under our assumption on λ, this and (4.5.29) give
exp(iλ((z −w) · (z −w))
1
2 ) ≤exp(−δ Im λ|z −w|/C),
z, w ∈Γθ.
We now proceed as in Step 2 and use (4.5.28). However we keep track of
the dependence on λ with the constants depending on δ and changing from
line to line:
Z
Γθ
|R0(λ, z −w)||dw| ≤C| Im λ|
n−3
2
Z
Γθ
e−Im λ|z−w|/C
|z −w|
n−1
2
|dw|
+ C
Z
Γθ
e−Im λ|z−w|/C
|z −w|2−n |dw|
≤C| Im λ|
n−3
2
Z ∞
0
e−Im λrr
n−1
2 dr + C
Z ∞
0
e−Im λrrdr
= C(Im λ)−2.
This proves (4.5.27).
4. Suppose that ϕ, ψ ∈C∞
c (Γθ), with eϕ and eψ being the corresponding
almost analytic extensions.
284
4. BLACK BOX SCATTERING IN Rn
Since
∆θψ =
 n
X
j=1
∂2
zj eψ

|Γθ,
integration by parts using (4.5.25) shows that
(4.5.30)
Z
Γθ
∆θϕ(w)ψ(w)dw :=
Z
Γθ
ϕ(w)∆θψ(w)dw.
Hence to show that Rθ(λ) given by (4.5.22) is the left and right inverse
of −∆θ −λ2 it is enough to show that for ϕ ∈C∞
c (Γθ) we have
Z
Γθ
((−∆θ)z −λ2)R0(λ, z −w)ϕ(w)dw = ϕ(z),
Z
Γθ
((−∆θ)w −λ2)R0(λ, z −w)ϕ(w)dw = ϕ(z).
(4.5.31)
Since (∆θ)zR0(λ, z −w) = (∆θ)wR0(λ, z −w), we only need to prove the
ﬁrst identity.
5. We ﬁrst show that
(4.5.32)
((−∆θ)z −λ2)R0(λ, z −w) = 0 z̸ = w,
z, w ∈Γθ.
In fact, let Ω, be an open set such that
[
0≤θ′≤θ
Γθ′ × Γθ′ \ ∆(Cn) ⊂Ω⊂Cn × Cn \ ∆(Cn),
where ∆(Cn) := {(z, z) : z ∈Cn}. By taking Ωsmall enough we can assume
that its connected components intersect Rn ×Rn \∆(Rn) ⊂Cn ×Cn \∆(Cn)
and that R0(λ, z −w) for (z, w) ∈Ω.
We note that Rn × Rn \ ∆(Rn) ⊂Ωθ \ ∆(Cn) is (maximally) totally real
and
(−
n
X
j=1
∂2
zj −λ2)R0(λ, z −w)|Rn×Rn\∆(Rn) = 0.
This implies that the Taylor series vanishes on that submanifold and we
have
(−
n
X
j=1
∂2
zj −λ2)R0(λ, z −w)|Ω= 0,
Since ((−∆θ)z −λ2)R0(λ, z, w) = (−Pn
j=1 ∂2
zj −λ2)R0(λ, z −w)|z,w∈Γθ, the
equations (4.5.32) follows.
6. For a ﬁxed z ∈Γθ, (4.5.23) shows that R0(λ, z −w) ∈H−n/2+2−
loc
((Γθ)w).
On the other hand (4.5.32) shows that the support of
((−∆θ)z −λ2)R0(λ, z −w) = ((−∆θ)w −λ2)R0(λ, z −w) ∈H−n/2−
loc
((Γθ)w),
4.5. COMPLEX SCALING
285
is contained in {z}. Since as a function of z ∈Γθ, R0(λ, z −w) is a smooth
family of distributions in w, Schwartz’s Lemma [H¨oI, Theorem 2.3.4] shows
that
((−∆θ)z −λ2)R0(λ, z, w) = cθ(z)δz(w),
cθ ∈L∞(Γθ),
δz ∈S ′(Γθ),
Z
Γθ
ϕ(w)δz(w)dw = ϕ(z),
ϕ ∈S (Γθ).
We need to show that cθ(z) ≡1. For that put
ϕ(z) := exp(−e−i2θz · z),
z ∈Cn,
ϕθ′ := ϕ|Γθ′,
0 ≤θ′ < π/2.
Then ϕθ′ ∈S (Γθ′) for |θ′ −θ| < π/4, 0 ≤θ′ < π/2.
A contour deformation and the decay and holomorphy of ϕ show that
Z
Γθ
R0(λ, z −w)ϕ(w)dw =
Z
−z+Γθ
R0(λ, w)ϕ(z + w)dw
=
Z
Γθ
R0(λ, w)ϕ(z + w)dw.
(We use Stokes’s theorem – see for instance [Zw12, §13.2.1] – and note that
Γθ can be deformed to Γθ −z using totally real submanifolds all passing
through w = 0 on which R0(λ, w) is holomorphic for w̸ = 0.) Hence
z 7→
Z
Γθ
R0(λ, z −w)ϕ(w)dw,
and
z 7→G(z) := (−
n
X
j=1
∂2
zj −λ2)
Z
Γθ
R0(λ, z −w)ϕ(w)dw,
are holomorphic in a neighbourhood V of S
0≤θ′<π/2−ε Γθ′.
On the other hand G(z) = cθ′(z)ϕ(z) for z ∈Γθ′. It follows that cθ′ =
c|Γθ′ where c is a holomorphic function in V . Since c|Γ0 = cRn = 1 it follows
that c ≡1 proving (4.5.31).
7. We have shown that Rθ(λ) : L2(Γθ) →L2(Γθ) and that (−∆θ−λ2)Rθ(λ) =
I. Theorem 4.32 and the fact that
−∆θ = −e−2iθ∆x,
z = x + iF ′
θ(x) ∈Γθ,
show that Rθ : L2(Γθ) →H2(Γθ) completing the proof.
□
4.5.3. Fredholm properties of Pθ. Using the invertibility of −∆θ −λ2,
for Im(eiθλ) > 0 established in Theorem 4.35 we now show that for the same
range of λ’s, Pθ −λ2 is a Fredholm operator:
286
4. BLACK BOX SCATTERING IN Rn
THEOREM 4.36 (Fredholm property of the scaled operator). Let
Pθ, Dθ and Hθ, 0 ≤θ < π/2, be given in Deﬁnition 4.31.
If Im(eiθλ) > 0 then
Pθ −λ2 : Dθ →Hθ,
is a Fredholm operator of index 0. In particular the spectrum of Pθ in C \
e−2iθ[0, ∞) is discrete.
REMARK. The condition for the Fredholm property is formulated in terms
of λ though of course in terms of λ2 it means that λ2 ∈C \ e−2iθ[0, ∞).
Proof. The strategy of the proof is to construct Qθ(λ) and Sθ(λ) such that
for λ2 /∈e−2iθ[0, ∞),
(Pθ −λ2)Qθ = I + Kθ(λ),
Sθ(λ)(Pθ −λ2) = I + Lθ(λ),
where Kθ(λ) : Hθ →Hθ, Lθ(λ) : Dθ →Dθ are compact operators. That
will show the Fredholm property (see Remark 1 at the end of §C.3). To see
that the index is 0 we will show that for some λ0, I +Kθ(λ0) and I +Lθ(λ0)
are invertible. That means that P −λ2
0 : Dθ →Hθ is invertible. Hence, for
all λ /∈e−2iθ[0, ∞) the index is 0 – see Theorem C.5.
1. To ﬁnd Qθ We follow the proof of Theorem 4.4. Let Rj, j = 0, 1 be as in
(4.5.1) and let χj ∈C∞
c (B(0, R1)) satisfy χ0 ≡1 on B(0, R0 + ε)), ε > 0,
χj(x) ≡1 for x ∈supp χj−1, j = 1, 2.
For λ and λ0 satisfying Im(eiθλ0) > 0, Im λ0 > 0 and Im(eiθλ) > 0 (λ0 will
be chosen later) we put
(4.5.33)
Qθ(λ, λ0) := (1 −χ0)Rθ(λ)(1 −χ1) + χ2(P −λ2
0)−1χ1.
Then
(Pθ −λ2)Qθ(λ, λ) = I + Kθ(λ, λ0),
Kθ(λ, λ0) := [∆, χ0]Rθ(λ)(1 −χ1) −[∆, χ2](P −λ2
0)−1χ1
+ (λ2
0 −λ2)χ2(P −λ2
0)−1χ1.
(4.5.34)
2.
We now show that Kθ(λ, λ0) : Hθ →Hθ forms a family of compact
operators and we do this by analysing individual terms.
First, compactness of the terms involving (P −λ2
0)−1 follows from Lemma
4.14: the singular values of these operators go to 0. Theorem 4.35 shows
that
[∆, χ0]Rθ(λ)(1 −χ1) : Hθ →H1(B(0, R1) \ B(0, R0)).
Since H1(B(0, R1)\B(0, R0)) embeds compactly in L2(B(0, R1)\B(0, R0)) ⊂
Hθ (see Theorem B.4) the term involving Rθ is also compact.
4.5. COMPLEX SCALING
287
3. It remains to show that we can ﬁnd λ0 satisfying Im λ0 > 0 and Im(eiθλ0) >
0 for which I +Kθ(λ0, λ0) is invertible. For that we note that if λ0 = eπi/4µ,
µ ≫1, then the conditions are satisﬁed and in addition Re λ > 0. Hence
the argument in Step 2 of the proof of Theorem 4.4 applies using (4.5.27)
in Theorem 4.35. That completes the analysis of Qθ.
4. The construction of Sθ is similar and we use the same notation:
(4.5.35)
Sθ(λ, λ0) := (1 −χ1)Rθ(λ)(1 −χ0) + χ1(P −λ2
0)−1χ2,
so that
Sθ(λ, λ)(Pθ −λ2) = I + Lθ(λ, λ0),
Lθ(λ, λ0) := (1 −χ1)Rθ(λ)[∆, χ0] −χ1(P −λ2
0)−1[∆, χ2]
+ (λ2
0 −λ2)χ1(P −λ2
0)−1χ2.
(4.5.36)
Since Sθ(λ, λ0) : Hθ →Dθ, we see that Lθ(λ, λ0) : Dθ →Dθ.
5.
Same argument as in Step 2 shows that Lθ(λ, λ0) is compact as an
operator from Hθ to Hθ. This implies that it is enough to show that
(Pθ −λ2
0)Lθ(λ, λ0) : Dθ →Hθ
is compact.
We expand the operator on the left (using the support properties of χj’s
given in Step 1):
(4.5.37)
(Pθ −λ2
0)Lθ(λ, λ0) = eLθ(λ, λ0) + (λ2
0 −λ2)χ1,
eLθ(λ, λ0) := [∆, χ1]Rθ(λ)[∆, χ0] + [∆, χ1](P −λ2
0)−1[∆, χ2]
−(λ2
0 −λ2)[∆, χ1](P −λ2
0)−1χ2.
Arguing as in Step 2 shows that
eLθ(λ, λ0) : Dθ ,→Hθ →Hθ,
is compact. It remains to show that multiplication by χ1 from Dθ →Hθ is
compact. But Deﬁnition 4.31 gives
χ1Dθ = χ1D = χ1(P + i)−1H ,→χ1H = χ1Hθ,
and the second inclusion is compact by (4.1.12).
6. It remains to show that for λ0 chosen in Step 3, (I + Lθ(λ0, λ0))−1 :
Dθ →Dθ exits. Same argument as in Step 3 shows that the inverse exists
as a maps Hθ →Hθ. Then in the notation of (4.5.37),
(Pθ −λ2
0)(I + Lθ(λ0, λ0))−1 = Pθ −λ2
0
+ (Pθ −λ2
0)Lθ(λ0, λ0)(I + Lθ(λ0, λ0))−1
= Pθ −λ2
0 + eLθ(λ0, λ0)(I + Lθ(λ0, λ0))−1
= O(1)Dθ→Hθ + O(1)Hθ→Hθ = O(1)Dθ→Hθ,
288
4. BLACK BOX SCATTERING IN Rn
which concludes the proof: we have found left and right inverses of Pθ −λ2
0 :
Dθ →Hθ, and approximate inverses at any λ.
□
4.5.4. Resonances as eigenvalues of Pθ. We established the fact that
the spectrum of Pθ in C \ e−iθ[0, ∞) is discrete. It is remarkable that the
spectrum does not depend on θ and coincides, with agreement of multi-
plicities, with the squares of resonances with −θ < arg λ < π −θ (that is
satisfying Im(eiθλ) > 0). In an equivalent convention we would simply say
that the spectrum coincides with the resonances – see §2.1.
For Im(eiθλ) > 0, Theorems 4.36 and C.9 show that
Πθ
λ2 :=
1
2πi
I
λ
(ζ2 −Pθ)−1 2ζ dζ,
is a ﬁnite rank projection. The multiplicity of the eigenvalue of Pθ at λ2 is
given by the trace of this projection:
(4.5.38)
mθ(λ) := tr Πθ
λ2,
Im(eiθλ) > 0.
The agreement with resonances follows from the agreement of resolvents
in the interaction region:
THEOREM 4.37 (Agreement of the resolvents away from scaling).
Let R0 < R1 be as in the deﬁnition of the black box Hamiltonian (§4.1) and
Γθ (4.5.1).
If χ ∈C∞
c (B(0, R1)) is equal to one near B(0, R0) then
(4.5.39)
χ(P −λ2)−1χ = χ(Pθ −λ2)−1χ
for Im(eiθλ) > 0.
Proof. 1. From the proof of Theorem 4.36 we see that, if we choose χ3 (in
the notation of (4.5.33)) so that χ3 = 1 on supp χj, j = 0, 1, 2 then,
(1 −χ3)Kθ(λ) = 0,
Kθ(λ)χ3 = K0(λ)χ3,
Kθ(λ) := Kθ(λ, λ0),
where we used Deﬁnition 4.34. Then as in Step 3 of the proof of Theorem
4.4,
(Pθ −λ2)−1 = Qθ(λ)(I + Kθ(λ))−1
= Qθ(λ)((I + Kθ(λ)(1 −χ3))(I + Kθ(λ)χ3))−1
= Qθ(λ)(I + Kθ(λ)χ3)−1(I + Kθ(λ)(1 −χ3))
= Qθ(λ)(I + K0(λ)χ3)−1(I + Kθ(λ)(1 −χ3)).
(4.5.40)
We also recall from (4.2.14) in the proof of Theorem 4.4 that
(4.5.41)
(P −λ2)−1 = Q0(λ)(I + K0(λ)χ3)−1(I + K0(λ)(1 −χ3)).
4.5. COMPLEX SCALING
289
z = λ2
2θ
Figure 4.3.
The resonances as eigenvalues the scaled operator Pθ,
pictured on the z-plane. (On the λ-plane the angle would be θ rather
than 2θ.)
2. For χ in the statement of the theorem we choose χ0 ∈C∞
c (B(0, R1)) in
the deﬁnition of Qθ and Kθ so that χ0 = 1 (and hence χj = 1, j = 1, 2, 3)
on supp χ.
For |λ −λ0| ≪|λ0|−2 the Neumann series argument shows that
χ3(I + K0(λ))−1χ = (I + K0(λ))−1χ,
and hence this holds for all λ. Also,
χQθ(λ)χ3 = χQ0(λ)χ3,
(1 −χ3)χ = 0.
Applying χ on both sides of (4.5.40) and (4.5.41) and using these two for-
mulas proves (4.5.39).
□
It is now easy to prove
THEOREM 4.38. The spectrum of Pθ in C \ e−2iθ[0, ∞) agrees with res-
onances satisfying Im(eiθλ) > 0. More precisely,
(4.5.42)
mR(λ) = mθ(λ),
Im(eiθλ) > 0,
where mR(λ) is the multiplicity of the resonance at λ given in (4.2.18) and
mθ(λ) is the multiplicity of the eigenvalue of Pθ at λ2 – see (4.5.38).
Proof. 1. Since Πθ
λ2 is a projection we see that
mθ(λ) = tr Πθ
λ2 = rank Πθ
λ2.
Arguing as in the proof of (4.2.23) we see that
mθ(λ) = rank Πθ
λ2χ.
where χ ∈C∞
c (B(0, R1)) is equal to 1 near B(0, R0).
2. We now claim that
(4.5.43)
mθ(λ) = rank χΠθ
λ2χ.
290
4. BLACK BOX SCATTERING IN Rn
Otherwise there would exist solutions v ∈Dθ to (Pθ −λ2)kv = 0, u :=
(Pθ −λ2)k−1v̸ = 0, satisfying χv = 0. But that would mean that u can be
indetiﬁed with an element of H2(Γθ) satisfying
(−∆θ −λ2)u = 0,
u|B(0,R0) ≡0.
Since −∆θ −λ2 : H2(Γθ) →L2(Γθ) is invertible (Theorem 4.35), u ≡0.
3. Combining (4.5.43) with (4.5.39) we see that
mθ(λ) = rank
I
λ
χ(P −ζ2)−1χ2ζdζ.
We need to show that this is the same as
mR(λ) = rank
I
(P −ζ2)−1χ2ζdζ.
We now argue as in Step 2, to see that otherwise we would have solutions
to (−∆−λ2)u = 0 equal to 0 in B(0, R0). But unique continuation results
for second order elliptic diﬀerential equations show that u ≡0.
□
4.5.5. Applications. As the ﬁrst application we provide
Proof of Lemma 4.21. 1. Since λ ∈R \ {0} we can take any θ > 0 and use
(4.5.38) and Theorem 4.38 to see that
Π(0) :=
1
2πi tr
Z
γ
(ζ2 −Pθ(0))−1 2ζ dζ,
1 = m0(λ) := tr Π(0),
γ : t →λ + εe2πit,
t ∈[0, 1),
where we write Pθ(s) := (P(s))θ, for the complex scaled operators in our
family.
2. We now pose a Grushin problem for the operator Pθ(0) – see §C.1. For
that let we write the rank one projection Π(0) as
(4.5.44)
Π(0)f = w⟨f, ew⟩Hθ,
w, ew ∈Dθ,
⟨w, ew⟩Hθ = 1,
(Pθ(0) −λ2)w = 0,
(Pθ(0)∗−¯λ2) ew = 0.
The equation for ew follows from the fact that Π(0) commutes with Pθ(0)
and hence for all f ∈Dθ,
0 = (Pθ(0) −λ2)Π(0)f = Π(0)(Pθ(0) −λ2)f = w⟨(Pθ(0) −λ2)f, ew⟩
= w⟨f, (Pθ(0)∗−¯λ2) ew⟩.
We then deﬁne
Pθ(s, ζ) :=
Pθ(s) −ζ2
R−
R+
0

: Dθ × C →Hθ × C,
R−:= u−w,
R+u := ⟨u, ew⟩.
4.5. COMPLEX SCALING
291
Writing
(Pθ(0) −ζ2)−1 =
Π(0)
λ2 −ζ2 + Q(ζ),
where Q(ζ) is holomorphic near ζ = λ, we check that
Eθ(0, ζ) :=
Q(ζ)
E+
E−
ζ2 −λ2

,
E+v+ := v+w,
E−v := ⟨v, ew⟩,
satisﬁes
Pθ(0, ζ)E (0, ζ) = IHθ×C,
E (0, ζ)Pθ(0, ζ) = IDθ×C.
The only computation that requires some reﬂection is checking that R+Q(ζ) =
0Dθ→C. But using (4.5.44),
R+Q(ζ)v = ⟨Q(ζ)v, ew⟩= ⟨(Pθ(0) −ζ2)−1v, ew⟩−(λ2 −ζ2)−1⟩Π(0)v, ew⟩
= ⟨v, (Pθ(0)∗−¯ζ2)−1 ew⟩−(λ2 −ζ2)−1⟨v, ew⟩= 0.
3. The assumption (4.4.14) shows that for |s| ≤σ0 ≪1
∥(Pθ(s) −Pθ(0))Q(ζ)∥Hθ→Hθ ≤∥P(s) −P(0)∥D→HR0∥Q(ζ)∥Hθ→Dθ < 1,
∥Q(ζ)(Pθ(s) −Pθ(0))∥Dθ→Dθ ≤∥P(s) −P(0)∥D→HR0∥Q(ζ)∥Hθ→Dθ < 1,
that is, the assumptions of Lemma C.3 are satisﬁed. We conclude that we
have an inverse depending smoothly on s (and holomorphic in ζ near λ):
Eθ(s, ζ) =
 Q(s, ζ)
E+(s, ζ)
E−(s, ζ)
E−+(s, ζ)

,
E+(s, ζ)v+ := v+w(s, ζ),
E−v := ⟨v, ew(s, ¯ζ)⟩,
E−+(0, ζ) = ζ2 −λ2.
4. Since ∂ζE−+(0, ζ)̸ = 0, we see that for small s, E−+(s, ζ) = 0 has a unique
smooth solution ζ = λ(s), λ(0) = 0. The Schur complement formula (C.1.1)
then shows that λ(s) is the unique simple eigenvalue of Pθ(s) near λ. The
eigenfunction is then given by w(s) := w(s, λ(s)) and it depends smoothly
on s. In the notation of (4.5.1) the resonant state of P(s), u(s) satisﬁes
1lB(0,R1) u(s) = 1lB(0,R1) w(s, λ(s)). Since we can choose R1 arbitrarily large,
the smoothness of s 7→u(s) ∈Dloc follows. This completes the proof of
Lemma 4.21.
□
The next application is the higher dimensional version of Theorem 2.25.
By a generic set we again mean an intersection of open dense sets. The
space of perturbations we will consider is
˙C∞(B(0, R1) \ B(0, R0); R) :=
n
u ∈C∞(Rn) : supp u ⊂B(0, R1) \ B(0, R0)
o
.
292
4. BLACK BOX SCATTERING IN Rn
(This deﬁnition is self explanatory but we mention that the general notation
comes from [H¨oIII, §B.2].)
THEOREM 4.39. Suppose that P is a black box Hamiltonian in the sense
of Deﬁnition 4.1. Then for any R1 > R0 there exists a generic set V ⊂
˙C∞(B(0, R1) \ B(0, R0); R) such that all resonances of P + V , V ∈V, with
(4.5.45)
−π
2 < arg λ < 0 are simple.
REMARKS. 1. The condition arg λ > −π/2 can be eliminated in odd
dimensions using large angle complex scaling of [SZ91] (and to arg λ >
−2π + ε in odd dimensions.) One can replace complex scaling by Agmon’s
theory of resonance perturbation [Ag98] as in Borthwick–Perry [BP02].
2. The reason for demanding that arg λ < 0 is the fact that compactly sup-
ported embedded eigenvalues cannot be split using perturbations supported
away from the black box. The positive eigenvalues are typically unstable
and can be perturbed to become resonances – see Theorem 4.22 and the
example after its proof.
3. It is not clear how to prove this theorem following the same strategy as
that in the proof of Theorem 2.25 as the situation in Step 4 of the proof is
more complicated in higher dimensions.
Before proving Theorem 4.39 we state the following lemma.
LEMMA 4.40. For 0 < θ < π/2 let Pθ be the complex scaled operator of
a black box Hamiltonian (see Deﬁnition 4.31). If z0, arg z0 > −2θ is an
eigenvalue of Pθ (that is z0 = λ2 where λ is a resonance of P), then for
some K and ε suﬃciently small,
(4.5.46)
(Pθ −z)−1 =
K
X
k=1
(Pθ −z0)k−1Π
(z0 −z)k
+ G(z),
Π :=
1
2πi
Z
γ
(z −P)−1dz,
γ(t) = z0 + iεeit, t ∈[0, 2π),
where G(z) : Hθ →Dθ is a holomorphic family of operators for z near z0.
In addition there exist wj, ewj ∈D∞
θ , j = 1, · · · , N = tr Π, such that
(4.5.47)
Πv =
N
X
j=1
wj⟨v, ewj⟩,
⟨wk, ewj⟩= δkj,
(Pθ −z)Kwj = 0,
(P ∗
θ −¯z)K ewj = 0.
Proof. 1. The expansion (4.5.46) follows as in the proof of Theorem 4.7:
everything is easier now as we deal with a genuine resolvent, (Pθ −z)−1.
4.5. COMPLEX SCALING
293
2. We only need to check (4.5.47). Since Π is an operator of rank N, there
exist a basis {wj}j=1N of ΠHθ. Also, there exist ewj ∈Hθ such that the ﬁrst
formula in (4.5.47) holds. The projection property, Πwk = wk, then shows
that ⟨wk, ewj⟩= δjk.
3. Since Pθ commutes with Π it follows that wj ∈D∞
θ . Since P ∗
θ commutes
with Π∗it also follows that ewj are in the domain of (P ∗
θ )k which is the same
as the domain of P k
θ , for any k. Since (Pθ −z)KΠ = 0 the last part of
(4.5.47) follows.
□
Proof of Theorem 4.39. 1. We identify resonances λ with 0 > arg λ > −θ
with eigenvalues of z ∈Spec(Pθ), 0 > arg z > −2θ, z = λ2. We recall (and
rename) the deﬁnition of multiplicity:
mV (z) :=
1
2πi tr
I
z
(ζ −(Pθ + V ))−1dζ,
where the integral is over a suﬃciently small positively oriented circle around
z. We then deﬁne
(4.5.48)
Er
θ := {W ∈CR0,R1 : mW (z) ≤1, z ∈Γr},
CR0,R1 := ˙C∞(B(0, R1) \ B(0, R0); R).
Γr := {z : −θ + 1/r ≤arg z ≤−1/r, 1/r ≤|z| ≤r}.
We want to show that for r > 0, Er
θ is open and dense. That will show that
the set
Eθ := {W ∈CR0,R1 : mW (z) ≤1 for arg z > −θ} =
\
n∈N
En
θ
is generic (and in particular, by the Baire category theorem, it has a nowhere
dense complement). By taking
V :=
\
n∈N
Eπ/2−1/n,
we obtain the generic set in the statement of the theorem.
2. Suppose that Pθ + W has exactly one resonance z0 in D(z0, 2r). For
Ω:= D(z0, r) we then deﬁne
(4.5.49)
ΠW (Ω) :=
1
2πi
Z
∂Ω
(ζ −(Pθ + W))−1dζ,
mW (Ω) := tr ΠW (Ω).
If V ∈CB0,B1 and ∥V ∥∞is suﬃciently small then for ζ ∈∂Ω,
(Pθ + W + V −ζ)−1 = (Pθ + W −ζ)−1(I + V (Pθ + W −ζ)−1)−1,
exists and we can deﬁne ΠW+V .
This also shows that if ∥V ∥∞< ε for
suﬃciently small ε then for ζ ∈∂Ω,
(Pθ + W −ζ)−1 −(Pθ + W + V −ζ)−1 = Oε(∥V ∥∞)Hθ→Hθ.
294
4. BLACK BOX SCATTERING IN Rn
Hence,
∥ΠW (Ω) −ΠW+V (Ω)∥Hθ→Hθ ≤Cε∥V ∥∞.
If we take ∥V ∥∞< min(ε, 1/Cε) then ΠW (Ω) and ΠW+V (Ω) have the same
rank. (If for two ﬁnite rank projections P1 and P2, ∥P1 −P2∥< 1 then the
ranks are the same. Indeed, we have ∥P1 −P1P2P1∥< 1 and hence P1P2P1
is invertible on the range of P1 and rank P1 ≤rank P2.)
We restate this as follows:
(4.5.50)
mW+V (Ω) is constant for ∥V ∥∞suﬃciently small.
3.
The statement (4.5.50) immediately implies that Er
θ is open: if z is
a simple resonance then mW (Ω) = 1 and it stays constant under small
changes in the potential. (We could have also used the argument in the
proof of Lemma (4.21) to see that but (4.5.50) will be needed later.)
4. Now we want to show that Er
θ is dense. This follows from the following
statement
(4.5.51)
∀W ∈CB0,B1, ε > 0 ∃V ∈CB0,B1
W + V ∈Er
θ,
∥V ∥∞< ε.
Since the number of eigenvalues of Pθ + W in Γr (see (4.5.48)) is ﬁnite it is
enough to prove a local statement as it can be applied successively to obtain
(4.5.51) (once an eigenvalue is simple it stays simple for suﬃciently small
perturbations by Step 3).
Hence to obtain (4.5.51) it suﬃces to prove, in the notation of Step 2,
(4.5.52)
∀W ∈CB0,B1, ε > 0 ∃V ∈CB0,B1 ∀z ∈Ω
mW+V (z) ≤1,
∥V ∥∞< ε.
5. To establish (4.5.52) we proceed by induction. One of the following cases
has to occur:
(4.5.53)
∀ε > 0 ∃V ∈CR0R1, z ∈Ω
1 ≤mW+V (z) < mW+V (Ω),
∥V ∥∞< ε,
or
(4.5.54)
∃ε > 0 ∀V ∈CR0R1, ∥V ∥∞< ε ∃z = z(V ) ∈Ω
mW+V (z) = mW+V (Ω).
The ﬁrst possibility means that by adding an arbitrarily small V to W we
can obtain at least two distinct eigenvalues of Pθ + V + W. The second
possibility means that for any small perturbation the maximal multiplicity
persists.
4.5. COMPLEX SCALING
295
6. We will show that (4.5.54) cannot occur. Assuming (4.5.53) we prove
(4.5.52) by induction on mW (z0) (where z0 is the unique eigenvalues of
Pθ + W in D(z0, 2r), Ω:= D(z0, r) – see Step 2). If mW (z0) = 1 there
is nothing to prove. Assuming that we proved (4.5.52) for mW (z0) < M
assume that mW (z0) = M.
Using (4.5.53) we see that we can ﬁnd V0,
∥V0∥∞< ε/2 such that mW+V0(Ω) = mW (Ω) (using (4.5.50)) and such that
all eigenvalues in Ω, z1, · · · , zk, satisfy mW+V0(zj) < M. We now ﬁnd rj
such that,
D(zj, 2rj) ⊂Ω,
D(zj, 2rj) ∩D(zk, 2rk) = ∅,
j̸ = k,
{zj} = D(zj, 2rj) ∩Spec(Pθ + W + V0).
We put Ωj := D(zj, rj) and apply (4.5.52) successively to W +V0 +· · · Vj−1,
j = 1, · · · , k, in Ωj with ∥Vj∥∞< ε/2j+1.
That gives the desired V =
Pk
j=0 Vj.
6.
It remains to show that (4.5.54) is impossible.
Hence, assume that
mW (z) = M and that (4.5.54) holds. For V ∈CR0R1, ∥V ∥∞< ε, put
k(V ) := min{k : (Pθ + W + V −z(V ))kΠW+V (Ω) = 0}.
Then 1 ≤k(V ) ≤M and BCM (0, ε) ∋V 7→k(V ) is a lower semi-continuous
function. In fact, if ∥Vj −V ∥CM →0 and then, from (4.5.49), we see that
(Pθ+W +Vj−z(Vj))kΠW+Vj(Ω) = 0, then (Pθ+W +V −z(V ))kΠW+V (Ω) =
0.
Deﬁning
k0 := max{k(V ) : V ∈VR0R1, ∥V ∥∞< ε/2},
we see that if k(V ′) = k0, k(V +V ′) = k0 for ∥V ∥CM < δ, with a suﬃciently
small δ. Hence we can replace W by W + V ′, decrease ε and assume that
(4.5.55)
(Pθ + W + V −z(V ))k0ΠV +W (Ω) = 0,
(Pθ + W + V −z(V ))k0−1ΠV +W (Ω)̸ = 0,
mW+V (z(V )) = tr ΠV +W = M > 1,
∀V,
∥V ∥CM < ε.
7. To see that (4.5.55) is impossible we ﬁrst assume that k0 > 1. Take
V = V (t) = W + tV , ∥V ∥CM < ε, t ∈[−1, 1]. For h, g ∈Dθ we deﬁne
(dropping Ωin Π•(Ω))
w(t) := (Pθ + W + tV −z(t))k0−1ΠW+tV h,
ew(t) := (P ∗
θ + W + tV −z(t))k0−1Π∗
W+tV g.
By our assumption (4.5.55) we can choose g and h so that
(4.5.56)
w := w(0)̸ = 0,
ew := ew(0)̸ = 0.
296
4. BLACK BOX SCATTERING IN Rn
From Step 2 (or arguments presented in the proof of Lemma 4.40) we
see that t 7→z(tV ), ΠW+tV , w(t) are are smooth functions of t. We then
diﬀerentiate
0 = d
dt(Pθ + W + tV −z(t))k0ΠW+tV h
= V (Pθ + W + tV −z(t))k0−1ΠW+tV h + (Pθ + W + tV −z(t))H(t)
where H(t) ∈D∞
θ . We now put t = 0 and take the Hθ inner product with
ew: the term with H(0) disappears as (P ∗
θ +W +tV )k0Π∗
W ≡0 and we obtain
∀V ∈CR0,R1 ⟨V w, ew⟩= 0.
This shows that
w|B(0,R0)\B(0,R1) ew|B(0,R0)\B(0,R1) ≡0.
Since w and ew solve (−∆θ −z)w = 0 and (−∆∗
θ −¯z) ew = 0 in B(0, R0) \
B(0, R1), the unique continuation property of the equations shows that w =
ew = 0 in Γθ \ B(0, R0). But then z has to be an eigenvalue of P + W (there
is no scaling near B(0, R0)) and arg z = 0, a contradiction.
8. It remains to consider the case of k0 = 1 in (4.5.55). We then use the
notation of Lemma 4.40 and have
0 = d
dt(Pθ + W + tV −z(tV ))ΠW+tV wk
= V ΠW+tV wk −d
dtz(tV )ΠW+tV wk + (Pθ + W + tV −z(tV )) d
dtΠW+tV wk.
We then put t = 0 and take an inner product with ewj. That gives:
d
dtz(tV )(0)δkj = ⟨V wk, ewj⟩,
k, j = 1, · · · , M.
Taking k̸ = j and arguing as at the end of Step 7 we again obtain a contra-
diction.
□
