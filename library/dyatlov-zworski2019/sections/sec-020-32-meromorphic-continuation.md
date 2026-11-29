---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-020-32-meromorphic-continuation
section_title: "Meromorphic continuation"
section_number: 3.2
pages: 118-126
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
3. MEROMORPHIC CONTINUATION
Using 2⟨x⟩⟨y⟩≥⟨x −y⟩we have for s ≥0,
⟨x⟩−s|x −y|2+k−n⟨y⟩−s ≤C|x −y|2+k−n⟨x −y⟩−s.
Hence, for s ≥0, s /∈N,
Z
R
⟨x⟩−s|R0(λ, x, y)|⟨y⟩−sdx ≤
n−3
2
X
k=0
ck|λ|k
Z ∞
0
(1 + r)−sr1+ke−Im λ rdr
≤
n−3
2
X
k=0
ck|λ|k

C +
Z ∞
1
r1+k−se−Im λ rdr

≤
n−3
2
X
k=0
ck|λ|k(C + C(Im λ)s−k−2)
≤C + C|λ|s−2.
The Schur criterion (A.5.3) then gives (3.1.30).
□
3.2. MEROMORPHIC CONTINUATION
In this chapter we deﬁne scattering resonances for compactly supported
potentials in odd dimension and present some of their basic properties.
3.2.1. Continuation of the resolvent. Once we have established the
properties of the free resolvent in odd dimensions the properties of
RV (λ) := (PV −λ2)−1 ,
PV = −∆+ V,
Im λ ≫0 ,
V ∈L∞(Rn, C) ,
n ≥3, odd,
∆=
n
X
j=1
∂2
xj,
follow exactly as in one dimension. The situation is even simpler as we do
not have a resonance at zero for R0(λ).
In particular the proof of the following theorem is exactly the same as
in the one dimensional case:
THEOREM 3.8 (Meromorphic continuation of the resolvent). Sup-
pose that V ∈L∞
comp(Rn; C) and that n ≥3 is odd. Then the
RV (λ) := (−∆+ V −λ2)−1 : L2 −→L2 ,
Im λ > 0 ,
is a meromorphic family of operators with ﬁnitely many poles. It extends to
a meromorphic family of operators for:
RV (λ) := L2
comp −→L2
loc,
λ ∈C.
3.2. MEROMORPHIC CONTINUATION
119
Just as in the proof of Theorem 2.2 we have a formula for the meromor-
phically continued resolvent. Let ρ ∈L∞
comp(Rn) satisfy ρ ≡1 on supp V .
Then
(3.2.1)
RV (λ) = R0(λ)(I + V R0(λ)ρ)−1(I −V R0(λ)(1 −ρ)) .
We also have
(3.2.2)
RV (λ)ρ = R0(λ)ρ(I + V R0(λ)ρ)−1,
ρRV (λ) = (I + ρR0(λ)V )−1ρR0(λ).
Since the operator ρR0(λ)V is compact, I + ρR0(λ)V is invertible unless
it has a non-trivial kernel – see (C.2.6). Hence, if RV (λ) is singular at λ0
then there exists U such that U = −ρR0(λ0)V U. Since ρ with ρV = V is
arbitrary this means that
(3.2.3)
RV (λ) has a pole at λ0 =⇒∃u ∈H2
loc, u = R0(λ0)V u.
The converse also follows from (3.2.2) and a more precise statement is given
in Theorem 3.15.
REMARK. For future reference we make the following observation about
the Schwartz kernel of RV (λ): if V ∈L∞
comp(Rn; C) then
(3.2.4)
RV (λ, x, y) = RV (λ, y, x).
In fact, since R0(λ, x, y) = R0(λ, y, x) this follows from (3.2.2) as the two
expressions for ρRV (λ)ρ are transposes of each other and ρ can be chosen
to be equal to 1 on arbitrarily large sets.
Scattering resonances are the poles of RV (λ) and their multiplicities,
mR(λ) are deﬁned by
(3.2.5)
mV (λ) = mR(λ) := dim span {A1(L2
comp), · · · AJ(L2
comp)},
where
RV (ζ) =
J
X
j=1
Aj
(ζ −λ)j + A(ζ, λ),
with ζ 7→A(ζ, λ) holomorphic near λ. We refer to the continuation, RV (λ),
as the scattering resolvent. .
As we will see in Theorem 3.9 this deﬁnition coincides with the deﬁnition
(2.2.11) away from 0:
mV (λ) = mR(λ) := dim span A1(L2
comp)
= rank
I
λ
RV (ζ)2ζdζ,
λ̸ = 0.
(3.2.6)
120
3. MEROMORPHIC CONTINUATION
We use notation mV to emphasize the dependence on the potential V .
When there is no ambiguity mR is used to distinguish this multiplicity from
the multiplicity mS(λ) deﬁned in §3.7 using the scattering matrix.
The structure of the singular part of the resolvent at a pole is described
by following the proof of 1) in Theorem 2.5:
THEOREM 3.9 (Singular part of RV (λ) ). Suppose mR(µ) > 0, µ̸ = 0.
Then for some integer K(µ) ≤mR(µ) ,
(3.2.7)
RV (λ) = −
K(µ)
X
k=1
(PV −µ2)k−1
(λ2 −µ2)k
Πµ + A(λ, µ) ,
where λ 7→A(λ, µ) is holomorphic near µ, and
(3.2.8)
Πµ = −1
2πi
I
µ
RV (λ)2λdλ,
(PV −µ2)K(µ)Πµ = 0.
The elements of the range of (PV −µ2)K(µ)−1Πµ satisfy (PV −µ2)u = 0
and are called resonant states. See Deﬁnition 4.8 and Theorem 4.9 for a
treatment in a more general setting.
REMARKS. 1. The expansion (3.2.7) takes a particularly simple form
when mR(µ) = 1, µ̸ = 0:
(3.2.9)
RV (λ) = u ⊗u
λ −µ + A(λ, µ),
u ∈H2
loc(Rn),
where for f ∈L2
comp(Rn), (u ⊗u)f(x) := u(x)
R
Rn u(y)f(y)dy.
In fact,
since K(µ) = 1 and Πµ is of rank one the Schwartz kernel of the residue is
given by u(x)v(y) for some u, v ∈H2
loc(Rn). But the Schwartz kernel of the
resolvent satisﬁes (3.2.4) (see also Exercise 3.4) which means that we can
choose v(x) = u(x).
2. A generalization of Theorem 3.23 to a large class of compactly supported
perturbations of −∆is given in §4.2. A discussion of outgoing solutions is
also provided there.
3.2.2. Resonance expansions of scattered waves. The proofs of The-
orem 2.10 on resonance free regions and of Theorem 2.9 apply without any
modiﬁcations to the case of higher odd dimensions. Thus we obtain
THEOREM 3.10 (Resonance free regions). Suppose that
V ∈L∞
comp(Rn; C) ,
n ≥3 ,
odd.
Then for any ρ ∈C∞
c (R3) there exist constants A, C, T depending on ρ such
that
(3.2.10)
∥ρRV (λ)ρ∥L2→Hj ≤C|λ|j−1 eT(Im λ)−,
j = 0, 1, 2 ,
3.2. MEROMORPHIC CONTINUATION
121
for
Im λ ≥−A −δ log(1 + |λ|) ,
|λ| > C0 ,
δ < 1/diam (suppV ) .
In particular there are only ﬁnitely many resonances in the region
{λ : Im λ ≥−A −δ log(1 + |λ|)} .
for any A > 0.
THEOREM 3.11 (Resonance expansions of scattering waves). Let
V ∈L∞(Rn; R) for n ≥1 odd, and suppose that w(t, x) is the solution of
(3.2.11)





(D2
t −PV )w(t, x) = 0 ,
w(0, x) = w0(x) ∈H1
comp(Rn) ,
∂tw(0, x) = w1(x) ∈L2
comp(Rn) .
Let {λj} be the set of resonances of PV (including {i√−Ek}N
k=1, where EN <
· · · ≤E2 ≤E1 ≤0 are the eigenvalues of PV ).
Then, for any A > 0,
(3.2.12)
w(t, x) =
X
Im λj>−A
mR(λj)−1
X
ℓ=0
tℓe−iλjtwj,ℓ(x) + EA(t) ,
where the sum is ﬁnite and
mR(λj)−1
X
ℓ=0
λℓ
je−iλjtwj,ℓ(x) = −Resλ=λj

(iRV (λ)w1 + λRV (λ)w0) e−iλt
,
(PV −λj)ℓ+1wj,ℓ= 0 ,
(3.2.13)
and for any K > 0, such that supp wj ⊂[−K, K], there exist constants CK,A
and TK,A
∥EA(t)∥H2([−K,K]) ≤CK,Ae−tA (∥w0∥H1 + ∥w1∥L2) ,
t ≥TK,A .
3.2.3. Finite rank perturbations and multiplicities. To handle agree-
ment of multiplicities it is convenient to work with simple poles. This section
as well as Theorem 3.45 below deal with these thorny issues and can be safely
skipped at ﬁrst reading.
The theory presented above applies without changes to V of the form
V = V0 + V1,
V0 ∈L∞
comp(Rn, C),
V1 =
J
X
j=1
fj ⊗gj,
fj, gj ∈L∞
comp(Rn; C),
122
3. MEROMORPHIC CONTINUATION
that is to potentials replaced by a sum of a potential and a ﬁnite rank
perturbation. The advantage of this approach is the ease with which the
multiplicities can be split. That will allow a simple treatment of the relation
between multiplicities of the scattering matrix and the resolvent.
We have already seen that the structure of the singular part of the
resolvent can be quite complicated and both statements and proofs are easier
when the resonances are simple, that is when multiplicity is equal to 1.
We start with a simple lemma which is a more precise version of Theorem
C.4 in a special case. From (C.2.2) we see that for a compact operator on a
Hilbert space dim ker(I + K) = dim coker (I + K) = dim ker(I + K∗).
LEMMA 3.12 (Grushin problem for Fredholm operators). Suppose
that K : H →H is a compact operator on a Hilbert space H. Let v1, · · · , vm
be an orthonormal basis of ker(I +K) and w1, · · · , wm be an orthormal basis
of ker(I + K∗). Deﬁne
R−: Cm →H,
R−u−:=
m
X
j=1
u−,jwj,
R+ : H →Cm,
R+u := (⟨u, vj⟩H)m
j=1.
Then
(3.2.14)
I + K
R−
R+
0
−1
=
 E
E+
E−
0

: H ⊕Cm →H ⊕Cm,
where
E+ : Cm →H,
E+z =
m
X
j=1
zjvj,
z ∈Cm,
E−: H →Cm,
E−u = (⟨u, wj⟩H)m
j=1.
The next lemma deals with simplicity of zeros of determinants:
LEMMA 3.13 (Simplicity of zeros). Suppose that M(λ) is a holomor-
phic family of m × m matrices and for some holomorphic function g,
det M(λ) = λpg(λ),
g(0)̸ = 0,
M(0) = 0.
There exists a matrix A such that for any holomorphic family of m × m
matrices, λ 7→M(λ, ε) satisfying
M(λ, ε) = M(λ) + εA + f(λ, ε),
∥f(λ, ε)∥= O(ε2 + |λ|ε),
there exists ε0 and r0 such that for 0 < ε < ε0, det M(λ, ε) has exactly p
simple zeros in D(0, r0).
3.2. MEROMORPHIC CONTINUATION
123
Proof. 1. We note that for 0 < |λ| ≤r0 with r0 small enough, det M(λ)̸ = 0
and hence M(λ) is invertible. It follows that for |λ| = r0
∥M(λ)−1(M(λ, ε) −M(λ))∥≤Cr0ε < 1,
if ε < ε0 for some ε0 chosen small enough depending on r0 and A. The
matrix valued version of Rouch´e’s Theorem C.12 now shows that the number
of zeros of det M(λ, ε) in |λ| < r0 is equal to p, the multiplicity of the only
zero of det M(λ) there.
2. We can apply Lemma C.13 to M(λ), so that
M(λ) = E(λ)M0(λ)F(λ),
M0(λ) = λk1P1 + λk2P2 + · · · λkrPr,
kj > 0,
PkPj = PjPk = δjkPk,
r
X
j=1
Pj = ICm,
m
X
j=1
kj rank Pj = p,
and E(λ), F(λ) are holomorphic and invertible near λ = 0. We can make
identiﬁcations Im Pj ≃Cmj, mj = rank Pj.
3. Let 0 < θ ≪1 and put Dm = diag(1, eiθ, · · · , ei(m−1)θ). We then put
A0 = Dm1P1 + Dm2P2 + · · · + DmrPr,
where we identiﬁed Im Pj with Cmj and Cm with Cm1 ⊕· · · ⊕Cmr. If θ is
small enough, the zeros of det(M0(λ) −εA0) are simple and are given by
λkj,q,ℓ= ε1/kje2πiℓ/kj+iθq/kj,
ℓ= 0, · · · , kj,
q = 0, · · · , mj −1,
j = 1, · · · , r.
One can check that there exists c0 > 0 such that for (k, q, ℓ)̸ = (k′, q′, ℓ′),
(3.2.15)
|λk,q,ℓ−λk′,q′,ℓ′| > c0 max(ε
1
k , ε
1
k′ ),
provided ε and θ are smaller than some ﬁxed constant (depending on kj’s
and mj’s).
4. Putting A = E(0)−1A0F(0)−1 we have
(3.2.16)
E(λ)−1M(λ, ε)F(λ)−1 = M0(λ) −εA0 + e(λ, ε),
∥e(λ, ε)∥= O(ε2 + |λ|ε)
and we are looking for zeros of the determinant of the right hand side. Con-
sider U = D(λkj,q,ℓ, ε1/kjρ). In view of (3.2.15) diﬀerent U’s are disjoint from
the set where ρ < c0. Then for λ ∈∂U, and ρ small enough (independently
of ε),
∥(M0(λ) −εA0)−1∥=

min
j=1,···r,
min
0≤q≤mj−1 |λkj −eiθqε|
−1
≤Cε−1ρ−1.
124
3. MEROMORPHIC CONTINUATION
Hence, for λ ∈∂U and using (3.2.16),
∥(M0(λ) −εA0)−1e(λ, ε)∥≤C(|λ| + ε)ρ−1 ≤Cε
1
kj ρ−1 < 1,
if Cε
1
kj < ρ. An application of Theorem C.12 shows that the determinant of
M(λ, ε) has exactly one zero in U. In view of (3.2.15) there exists p disjoint
discs with such properties for the corresponding λkj,q,ℓ’s. It follows that all
the zeros of this determinant in D(0, r0) are simple.
□
We can now prove
THEOREM 3.14 (Multiplicity splitting). Suppose that V ∈L∞
comp(Rn; C),
n ≥3, odd, and that for some λ0 ∈C, mV (λ0) > 1. Then there exists a
ﬁnite rank perturbation
W =
m
X
i,j=1
fi ⊗gj,
fi, gj ∈C∞
c (Rn; C),
and constants ε0 and r0 such that for 0 < ε < ε0,
X
|λ−λ0|<r0
mV +εW (λ) = mV (λ0),
mV +εW (λ) ≤1,
|λ −λ0| < r0.
(3.2.17)
REMARK. In Theorem 4.39 we will prove a higher dimensional version of
Theorem 2.25 and show that resonances are generically simple. In this book
that is only done for resonances in a conic neighbourhood of the real axis
(see (4.5.45)) but as remarked there large angle complex scaling of [SZ91]
gives the result for all resonances.
Proof. 1. Since
(3.2.18)
RV (λ) = R0(λ)(I + V R0(λ)ρ)−1(I −V R0(λ)(1 −ρ)) ,
(I + V R0(λ)ρ)−1 = I −V RV (λ)ρ ,
we see that simplicity of a pole of RV is equivalent to the simplicity of a
pole of (I + V R0(λ)ρ)−1 and we will consider that operator.
2. We apply Lemma 3.12 with K = V R0(λ0)ρ. From (3.1.12) we have
∥(V + εW)R0(λ)ρ −V R0(λ0)ρ∥L2→L2
≤∥V ∥L∞∥ρ(R0(λ) −R0(λ0))ρ∥L2→L2 + ε∥WR0(λ)ρ∥L2→L2
≤C1(|λ −λ0| + ε)eC0|λ|,
where C1 depends on V and W. Hence, for λ suﬃciently close to λ0 and
ε small enough we can use the same R± as for V R0(λ0)ρ to obtain a well
3.2. MEROMORPHIC CONTINUATION
125
posed Grushin problem:
I + (V + εW)R0(λ)ρ
R−
R+
0
−1
=
Eε(λ)
Eε
+(λ)
Eε
−(λ)
Eε
−+(λ)

,
3. The expansion (C.1.7) gives
Eε
−+(λ) = E−+(λ) −εA + O(ε|λ| + ε2),
where
A = E−WE+ = BT C,
Bij :=
Z
Rn fi(x)wj(x),
Cij :=
Z
Rn gi(x)vj(x)dx.
Since the sets {wj}m
j=1 and {vj}m
j=1 are linearly independent we can ﬁnd fj’s
and gj’s so that B and C are arbitrary matrices. This means that we can
choose A as in Lemma 3.13. The poles of I + (V + εW)R0(λ)ρ are the zeros
of det Eε
−+(λ) and hence the conclusion follows.
□
As the ﬁrst application we record the following fact:
THEOREM 3.15 (Multiplicity as a trace). Suppose that n ≥3 is odd.
Let mR(λ) be deﬁned by (3.2.5) and suppose ρ ∈C∞
c (Rn) satisﬁes ρV = V .
Then
(3.2.19)
mR(λ) =
1
2πi tr
I
λ
(I + V R0(ζ)ρ)−1∂ζ(V R0(ζ)ρ)dζ,
where the integral is over a positively oriented circle containing λ and no
other possible pole of RV . The same result holds with V R0(λ)ρ replaced by
ρR0(λ)V .
Proof. 1. As explained in the beginning of this section we can replace V by
more general operators of the form V = V0 + V1 where V0 is a potential V1
is a ﬁnite rank perturbation,
V0 ∈L∞(Rn; C),
V1 =
J
X
j=1
ϕj ⊗ψj,
ϕj, ψj ∈L∞
comp(Rn; C).
Let us denote by nV (λ) the right hand side of (3.2.19).
2. Suppose that that W = PJ
j=1 fj ⊗gj, for some fj, gj ∈L∞
comp(Rn; C).
Then for ρ = 1 on a suﬃciently large compact set and for 1/C0 ≤|µ| < C0,
∥V R0(µ)ρ −(V + ε)R0(µ)ρ∥L1(Rn) ≤ε∥ρR0(µ)ρ∥∥W∥L1(Rn) ≤C1ε.
Hence for ε > 0 small enough we can apply Theorem C.12 (with A(λ) =
I + V R0(λ)ρ and B(λ) = I + (V + εW)R0(λ)ρ) to see that exist ε0, r0 > 0
such that
(3.2.20)
X
µ∈D(λ,r0)
nV +εW (µ) = nV (λ),
ε < ε0.
