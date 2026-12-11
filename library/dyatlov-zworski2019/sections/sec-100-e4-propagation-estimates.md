---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-100-e4-propagation-estimates
section_title: "E.4. Propagation estimates"
section_number: null
pages: 577-594
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
577
Proof. 1.
It is enough to handle the case of real-valued a.
Take A ∈
Ψcomp
h
(M) such that σh(A) = a and A∗= A. We compute
(E.3.12)
Im⟨fj, Auj⟩
hj
= ⟨APuj, uj⟩−⟨P ∗Auj, uj⟩
2ihj
= ⟨[A, P]uj, uj⟩
2ihj
+ ⟨(Im P)Auj, uj⟩
hj
.
We have [A, P], (Im P)A ∈hΨcomp
h
(M) and
σh(h−1[A, P]) = iHpa,
σh(h−1(Im P)A) = ba,
therefore by (E.3.1), the right-hand side of (E.3.12) converges as j →∞to
Z
T ∗M
Hpa
2
+ ba

dµ.
2. Similarly to (E.3.4), if supp a ⊂K then by (E.3.2) and (E.3.9)
lim sup
j→∞

h−1
j
Im⟨fj, Auj⟩

 ≤CK sup |a|
and (E.3.10) follows. If instead ∥χfj∥H−N
hj
= o(hj), then the left-hand side
of (E.3.12) converges to zero and (E.3.11) follows.
□
E.4. PROPAGATION ESTIMATES
In this section, we consider general equations of the form
(E.4.1)
Pu = f,
u ∈Hs
loc(M).
Here P ∈Ψk
h(M) is a properly supported semiclassical pseudodiﬀerential
operator on a manifold M. We use the boldface notation for P because the
corresponding principal symbol can be complex valued:
(E.4.2)
p := σh(P) = p −iq,
p, q ∈Sk(T ∗M; R).
Our goal is to prove estimates of the form
(E.4.3)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ O(h∞)∥χu∥H−N
h
where A, B, B1 ∈Ψ0
h(M) are compactly supported and satisfy certain dy-
namical conditions, χ ∈C∞
c (M) is some function depending on the supports
of A, B, B1, P, and N can be any number. More precisely we will prove
• propagation of singularities, Theorem E.47;
• high regularity radial estimate, Theorem E.52; and
• low regularity radial estimate, Theorem E.54.
578
E. PROPAGATION ESTIMATES
The estimate (E.4.3) should be compared with the elliptic estimate (E.2.8),
which is stronger in the sense that the term ∥Bu∥is absent and a weaker
norm ∥B1f∥Hs−k
h
is used.
However, (E.2.8) only holds when WFh(A) ⊂
ellh(P), while the propagation estimates of this section are valid on the
characteristic set {⟨ξ⟩−kσh(P) = 0} as well.
E.4.1. Approximation by smooth functions. In the non-elliptic case,
the appearance of the norm ∥B1f∥Hs−k+1
h
on the right-hand side of (E.4.3)
shows that a stronger regularity assumption on f is needed to obtain a
propagation estimate.
Equation (E.4.1) with u ∈Hs
loc implies only f ∈
Hs−k
loc . In other words ∥B1f∥Hs−k+1
h
might be inﬁnite.
The following lemma shows that if f = Pu ∈Hs−k+1
loc
then it is enough
to verify (E.4.3) for the case of u ∈C∞:
LEMMA E.45 (Approximation lemma). Let P ∈Ψk
h(M) be properly
supported. Assume that
(E.4.4)
u ∈Hs
loc(M),
Pu ∈Hs−k+1
loc
(M).
Fix h > 0. Then there exists a sequence uj ∈C∞(M) such that for all
χ ∈C∞
c (M)
(E.4.5)
∥χ(uj −u)∥Hs
h →0,
∥χ(Puj −Pu)∥Hs−k+1
h
→0.
Proof. Let Oph = OpM
h be a quantization procedure from Proposition E.15.
Take ψ ∈C∞
c (R) which is equal to 1 near the origin and deﬁne for u satis-
fying (E.4.4),
uj := Oph(aj)u,
aj(x, ξ) := ψ(|ξ|/j).
We have aj ∈S−N(T ∗M) for all N, thus uj ∈C∞(M).
Since Oph(1) = I we compute
(E.4.6)
uj −u = Aju,
Puj −Pu = AjPu + Bju,
where
Aj := Oph(aj −1),
Bj := [P, Aj].
Fix χ ∈C∞
c (M) and take arbitrary m ∈R. By Proposition E.22, for each
ℓ≥0 the norms ∥χAj∥Hm+ℓ
h
→Hm
h and ∥χBj∥Hm+ℓ
h
→Hm−k+1
h
are bounded by
some Sℓ
1,0(T ∗M)-seminorm of aj −1. A direct calculation shows that the
symbols aj −1 are bounded uniformly in j in the class S0
1,0(T ∗M) and
converge to 0 in the class S1
1,0(T ∗M). Therefore, as j →∞we have
∥χAj∥Hm
h →Hm
h ≤C,
∥χAj∥Hm+1
h
→Hm
h →0.
E.4. PROPAGATION ESTIMATES
579
In particular, ∥χAjv∥Hm
h →0 for all v ∈Hm+1
loc
(M). Since Hm+1
loc
(M) is
dense in Hm
loc(M), we see that
(E.4.7)
∥χAjv∥Hm
h →0
for all
v ∈Hm
loc(M).
Similarly we have
(E.4.8)
∥χBjv∥Hm−k+1
h
→0
for all
v ∈Hm
loc(M).
Applying (E.4.7),(E.4.8) with v := u ∈Hs
loc(M) and v := Pu ∈Hs−k+1
loc
(M)
and recalling (E.4.6), we get (E.4.5).
□
As an immediate corollary of Lemma E.45, we obtain
LEMMA E.46. Let P ∈Ψk
h(M) be properly supported and assume that
u ∈Hs
loc(M), v ∈H−s+k−1
comp
(M) satisfy
(E.4.9)
Pu ∈Hs−k+1
loc
(M),
P∗v ∈H−s
comp(M).
Then
(E.4.10)
⟨Pu, v⟩L2 = ⟨u, P∗v⟩L2.
Proof. Let χ ∈C∞
c (M) be equal to 1 near supp v and near supp(P∗v). By
Lemma E.45, there exist a sequence uj ∈C∞(M) such that
∥χ(uj −u)∥Hs
h →0,
∥χ(Puj −Pu)∥Hs−k+1
h
→0.
Since uj is smooth and v is compactly supported, we have
⟨Puj, v⟩L2 = ⟨uj, P∗v⟩L2,
and (E.4.10) follows by taking the limit j →∞.
□
E.4.2. Propagation of singularities. The most standard situation when
the bound (E.4.3) holds is when the wavefront set of A (see Deﬁnition E.27)
is controlled by the elliptic set of B (see Deﬁnition E.31) via the Hamiltonian
ﬂow of p = Re σh(P), provided that q = −Im σh(P) has the correct sign:
THEOREM E.47 (Propagation of singularities). Let P ∈Ψk
h(M) be
properly supported, p, q ∈Sk(T ∗M) be deﬁned in (E.4.2), and
(E.4.11)
ϕt := exp(t⟨ξ⟩1−kHp) : T
∗M →T
∗M
be the ﬂow of the vector ﬁeld deﬁned in Proposition E.5. Let A, B, B1 ∈
Ψ0
h(M) be compactly supported and the following sign condition hold:
(E.4.12)
⟨ξ⟩−kq ≥0
on WFh(B1).
Assume ﬁnally the following control condition: for each (x, ξ) ∈WFh(A),
there exists T ≥0 such that (see Figure E.1)
(E.4.13)
ϕ−T (x, ξ) ∈ellh(B);
ϕt(x, ξ) ∈ellh(B1) for all t ∈[−T, 0].
580
E. PROPAGATION ESTIMATES
WFh(A)
ellh(B)
ellh(B1)
WFh(A)
ellh(B)
ellh(B1)
Im σh(P) ≤0
Im σh(P) ≥0
Figure E.1. Propagation of singularities (Theorem E.47), with the ﬂow
lines of ⟨ξ⟩1−kHp. The dashed rectangle on the left is the wavefront set
of the operator B2 used in the last step of the proof.
Then there exists χ ∈C∞
c (M) such that for all s, N and all u ∈Hs
loc(M)
such that f := Pu ∈Hs−k+1
loc
(M),
(E.4.14)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ ChN∥χu∥H−N
h
.
REMARKS. 1. The operators A, B, B1 do not need to be of order 0. For
instance, we could instead take B ∈Ψℓ
h(M) in which case the ﬁrst term
on the right-hand side of (E.4.14) is replaced by C∥Bu∥Hs−ℓ
h
.
This can
be deduced from the original (E.4.14) by introducing the operator B′ :=
Oph(⟨ξ⟩−ℓ)B where Oph is deﬁned in Proposition E.15.
2. The normalization (E.4.11) of the Hamiltonian ﬂow is convenient since
it extends to the ﬁber-radial compactiﬁcation T
∗M and thus lets us handle
singularities at ﬁber inﬁnity as well. When M is noncompact, the ﬂow ϕt
might not be deﬁned for all t; it is then implied in (E.4.13) that ϕt(x, ξ)
exists for t ∈[−T, 0].
3. Applying Theorem E.47 to the operator −P, we can reverse the direction
of propagation in (E.4.13) provided that we also reverse the sign condi-
tion (E.4.12). (See Figure E.1 and Exercise E.27.) In particular, if q = 0,
then propagation of singularities applies in both directions. To make the
presentation shorter, we state the results for one direction of propagation,
but use them in both directions.
4. Propagation of singularities holds under weaker regularity assumptions:
if u is merely a distribution and we know that Bu ∈Hs
comp, B1f ∈Hs−k+1
comp ,
then Au ∈Hs
comp and (E.4.14) holds. See Exercise E.31.
5. The power h−1 and the norm ∥B1f∥Hs−k+1
h
in (E.4.14) are sharp, see
Exercises E.27 and E.29.
The ﬁrst step of the proof of Theorem E.47 is
E.4. PROPAGATION ESTIMATES
581
0
δ
−T −δ
2
−T + δ
2
ellh(B1)
ellh(B)
WFh(A)
Figure E.2. The escape function ψ0 along one ﬂow line and the restric-
tions of WFh(A), ellh(B), ellh(B1) to this line
LEMMA E.48 (Escape function construction). Assume that the con-
trol condition (E.4.13) holds for all (x, ξ) ∈WFh(A) and ﬁx β ≥0. Then
there exists g ∈C∞
c (T
∗M) such that supp g ⊂ellh(B1) and
• g ≥0 everywhere;
• g > 0 on WFh(A);
• ⟨ξ⟩1−kHpg ≤−βg in a neighbourhood of T
∗M \ ellh(B).
Proof. 1. We ﬁrst consider the case when WFh(A) = {(x0, ξ0)} consists of a
single point. If (x0, ξ0) ∈∂T
∗M, then we embed T
∗M in a manifold without
boundary and extend the vector ﬁeld ⟨ξ⟩1−kHp there. Using (E.4.13), take
T ≥0 such that
ϕ−T (x0, ξ0) ∈ellh(B);
ϕt(x0, ξ0) ∈ellh(B1) for all t ∈[−T, 0].
If ⟨ξ⟩1−kHp(x0, ξ0) = 0, then ϕt(x0, ξ0) = (x0, ξ0) for all t. This implies that
(x0, ξ0) ∈ellh(B) ∩ellh(B1) and it suﬃces to take any g such that g ≥0
everywhere, g(x0, ξ0) > 0, and supp g ⊂ellh(B) ∩ellh(B1).
We now assume that ⟨ξ⟩1−kHp(x0, ξ0)̸ = 0. Taking a smaller value of T if
necessary we can guarantee that the trajectory {ϕt(x0, ξ0) | t ∈[−T, 0]} has
no self-intersections. Then there exist δ > 0 and a hypersurface Σ passing
through (x0, ξ0) such that the map
Φ : (−T −δ, δ) × Σ →T
∗M,
Φ(t, x, ξ) = ϕt(x, ξ),
is a diﬀeomorphism onto its image and
Φ
 (−T −δ, −T + δ) × Σ

⊂ellh(B),
Φ
 (−T −δ, δ) × Σ

⊂ellh(B1).
Take a function ψ ∈C∞
c ((−T −δ, δ)) with the following properties:
• ψ ≥0 everywhere;
582
E. PROPAGATION ESTIMATES
• ψ(0) > 0;
• ψ′ ≤−βψ outside of (−T −δ/2, −T + δ/2).
A function ψ0 with these properties for β = 0 is easy to construct explicitly,
see Figure E.2; for general β, it suﬃces to put ψ(t) := e−βtψ0(t). Take also
nonnegative χ ∈C∞
c (Σ) such that χ(x0, ξ0) > 0. Then the function
g := (ψ ⊗χ) ◦Φ−1,
extended by zero outside of the image of Φ, has the required properties.
2. We now consider the general case. For each (x0, ξ0) ∈WFh(A), let
g(x0,ξ0) ∈C∞
c (T
∗M) be the function constructed in part 1 of the proof. Then
g(x0,ξ0) > 0 on some open neighbourhood U(x0,ξ0) of (x0, ξ0). Using compact-
ness of WFh(A), we cover it with ﬁnitely many sets U(x1,ξ1), . . . , U(xm,ξm).
The sum of the corresponding functions
g = g(x1,ξ1) + · · · + g(xm,ξm)
then has the required properties.
□
Armed with Lemma E.48, we now prove Theorem E.47 by means of a
positive commutator argument (more pedantically, a negative commutator
argument but we will use the standard nomenclature). The argument below
is technically complicated, so we suggest considering the following special
case at ﬁrst reading:
s = 0,
k = 1,
P∗= P ∈Ψ1
h(M),
where steps 3 and 5 of the proof are not needed, we have
G = Oph(g),
Y = I,
σh(Z) = gHpg,
but we get an additional term Ch1/2∥B1u∥H−1/2
h
on the right-hand side.
Proof of Theorem E.47. 1. Fix a volume form on M. We use the notation
(E.4.15)
Re R := R + R∗
2
,
Im R := R −R∗
2i
for operators R : C∞
c (M) →D′(M).
Fix a constant β > 0, to be chosen later, and let g be the escape function
constructed in Lemma E.48. By Proposition E.4, g is a symbol in the class
S0(T ∗M). We also ﬁx a metric on M and deﬁne ⟨ξ⟩:=
p
1 + |ξ|2.
Let Oph = OpM
h be a quantization procedure deﬁned in (E.1.38). Take
the compactly supported operator
(E.4.16)
G := Oph(⟨ξ⟩s+ 1−k
2 g) ∈Ψ
s+ 1−k
2
h
(M),
WFh(G) ⊂ellh(B1),
E.4. PROPAGATION ESTIMATES
583
and the properly supported operator
Y := Oph(⟨ξ⟩
k−1
2 ) ∈Ψ
k−1
2
h
(M).
Using Lemma E.45 we reduce to the case u ∈C∞(M). Denoting f = Pu,
we write
(E.4.17)
Im⟨f, G∗Gu⟩= Im⟨(Re P)u, G∗Gu⟩+ Re⟨(Im P)u, G∗Gu⟩.
We will proceed by bounding from above the terms on the right-hand side.
2. We ﬁrst write (using that u ∈C∞(M))
Im⟨(Re P)u, G∗Gu⟩= ⟨(Re P)u, G∗Gu⟩−⟨G∗Gu, (Re P)u⟩
2i
= ⟨G∗G(Re P)u, u⟩−⟨(Re P)G∗Gu, u⟩
2i
= h⟨Zu, u⟩,
where the symmetric compactly supported operator Z is a commutator:
(E.4.18)
Z = i
2h[Re P, G∗G] ∈Ψ2s
h (M),
WFh(Z) ⊂ellh(B1).
The semiclassical principal symbol of Z is
(E.4.19)
σh(Z) = 1
2{p, ⟨ξ⟩2s+1−kg2}
= ⟨ξ⟩2s
g⟨ξ⟩1−kHpg +

s + 1 −k
2
⟨ξ⟩1−kHp⟨ξ⟩
⟨ξ⟩
g2
.
Choose a constant C1 ≥0 independent of the choice of G such that
(E.4.20)

s + 1 −k
2
⟨ξ⟩1−kHp⟨ξ⟩
⟨ξ⟩
≤C1
on ellh(B1) ⊃supp g.
By Lemma E.48, we have in a neighbourhood of T
∗M \ ellh(B),
⟨ξ⟩−2sσh
 Z + (β −C1)(Y G)∗(Y G)

≤0.
By the microlocal G˚arding inequality, Proposition E.34, applied to the op-
erator −
 Z + (β −C1)(Y G)∗(Y G)

∈Ψ2s
h (M), we get the bound
(E.4.21)
h⟨Zu, u⟩≤(C1 −β)h∥Y Gu∥2
L2 + Ch∥Bu∥2
Hs
h
+ Ch2∥B1u∥2
Hs−1/2
h
+ O(h∞)∥χu∥2
H−N
h
.
3. We next compute (using again that u ∈C∞(M))
Re⟨(Im P)u, G∗Gu⟩= Re⟨G(Im P)u, Gu⟩
= ⟨(Im P)Gu, Gu⟩+ Re⟨[G, Im P]u, Gu⟩.
584
E. PROPAGATION ESTIMATES
We have σh(Im P) = −q. The sign condition (E.4.12) implies that
⟨ξ⟩−kσh(Im P) ≤0
on ellh(B1) ⊃WFh(G).
Using a pseudodiﬀerential partition of unity (Proposition E.30), we write
Im P as a sum of two operators, one of which has nonpositive principal
symbol and the wavefront set of the other one does not intersect WFh(G).
Applying sharp G˚arding inequality, Proposition E.23, to the ﬁrst of these
operators, we get
(E.4.22)
⟨(Im P)Gu, Gu⟩≤C′
2h∥Gu∥2
H(k−1)/2
h
+ O(h∞)∥χu∥2
H−N
h
≤C2h∥Y Gu∥2
L2 + O(h∞)∥χu∥2
H−N
h
for some constants C′
2, C2 which are independent of the choice of G; for the
last inequality, we used the elliptic estimate, Theorem E.33. Next,
Re⟨[G, Im P]u, Gu⟩= ⟨Re(G∗[G, Im P])u, u⟩.
The operator G∗[G, Im P] lies in hΨ2s
h (M) and
σh(h−1G∗[G, Im P]) = ig{g, q}
is purely imaginary; therefore we have Re(G∗[G, Im P]) ∈h2Ψ2s−1
h
(M).
Since WFh(G∗[G, Im P]) ⊂ellh(B1), we get by Theorem E.33
(E.4.23)
⟨Re(G∗[G, Im P])u, u⟩≤Ch2∥B1u∥2
Hs−1/2
h
+ O(h∞)∥χu∥2
H−N
h
.
Adding together (E.4.22) and (E.4.23), we get
(E.4.24)
Re⟨(Im P)u, G∗Gu⟩≤C2h∥Y Gu∥2
L2
+ Ch2∥B1u∥2
Hs−1/2
h
+ O(h∞)∥χu∥2
H−N
h
.
4. Adding (E.4.21) and (E.4.24) and using (E.4.17), we arrive to
Im⟨f, G∗Gu⟩≤(C1 + C2 −β)h∥Y Gu∥2
L2 + Ch∥Bu∥2
Hs
h
+ Ch2∥B1u∥2
Hs−1/2
h
+ O(h∞)∥χu∥2
H−N
h
.
We now put β := C1 +C2 +1 and use the following corollary of the Cauchy–
Schwarz inequality and Theorem E.33:
(E.4.25)
|⟨f, G∗Gu⟩| = |⟨Gf, Gu⟩| ≤C∥Gf∥H(1−k)/2
h
∥Gu∥H(k−1)/2
h
≤C∥B1f∥Hs−k+1
h
∥Y Gu∥L2 + O(h∞)∥χu∥2
H−N
h
to get
(E.4.26)
∥Y Gu∥2
L2 ≤C∥Bu∥2
Hs
h + Ch−1∥B1f∥Hs−k+1
h
∥Y Gu∥L2
+ Ch∥B1u∥2
Hs−1/2
h
+ O(h∞)∥χu∥2
H−N
h
.
E.4. PROPAGATION ESTIMATES
585
This implies the following estimate:
(E.4.27)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ Ch1/2∥B1u∥Hs−1/2
h
+ O(h∞)∥χu∥H−N
h
where we have used Theorem E.33 and the fact that WFh(A) ⊂ellh(G) to
bound ∥Au∥Hs
h in terms of ∥Y Gu∥L2.
5. We ﬁnally remove the term Ch1/2∥B1u∥Hs−1/2
h
in (E.4.27). For that, we
use induction to prove the following estimate for each ℓ∈N:
(E.4.28)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ Chℓ/2∥B1u∥Hs−ℓ/2
h
+ O(h∞)∥χu∥H−N
h
.
For ℓ= 1, this is exactly (E.4.27). Now, assuming that (E.4.28) is true
for some ℓ, we prove it for ℓ+ 1. Take compactly supported B2 ∈Ψ0
h(M)
such that the control condition (E.4.13) holds for (A, B, B1) replaced by
(A, B, B2) and by (B2, B, B1); in particular, WFh(B2) ⊂ellh(B1). To con-
struct B2, it suﬃces to make it microlocalized in a small neighbourhood of
the union of segments {ϕt(x, ξ) | t ∈[−T, 0]} with (x, ξ) ∈WFh(A) and T
given by (E.4.13) – see Figure E.1.
Applying (E.4.28) to (A, B, B2) and (E.4.27) to (B2, B, B1), we get
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B2f∥Hs−k+1
h
+ Chℓ/2∥B2u∥Hs−ℓ/2
h
+ O(h∞)∥χu∥H−N
h
,
∥B2u∥Hs−ℓ/2
h
≤C∥Bu∥Hs−ℓ/2
h
+ Ch−1∥B1f∥Hs−ℓ/2−k+1
h
+ Ch1/2∥B1u∥Hs−ℓ/2−1/2
h
+ O(h∞)∥χu∥H−N
h
.
Combining these estimates (and using Theorem E.33 to bound ∥B2f∥via
∥B1f∥) we obtain (E.4.28) for ℓ+ 1. The fact that (E.4.28) holds for all ℓ
immediately implies (E.4.14), ﬁnishing the proof.
□
We now state a basic positive commutator estimate for the case when P
has real principal symbol, which assumes the existence of an escape function
which satisﬁes a sign condition (E.4.29). This estimate will be used in the
proofs of radial source/sink estimates in §E.4.3 below.
LEMMA E.49. Let P ∈Ψk
h(M) be properly supported, p := Re σh(P),
A, B, B1 ∈Ψ0
h(M) be compactly supported, and g ∈C∞
c (T
∗M) satisfy
(1) ⟨ξ⟩−k Im σh(P) = 0 in a neighborhood of supp g;
(2) g ≥0 everywhere, WFh(A) ⊂{g > 0}, and supp g ⊂ellh(B1);
586
E. PROPAGATION ESTIMATES
(3) we have in a neighbourhood of T
∗M \ ellh(B), for some constant
δ > 0 and a ﬁxed Riemannian metric on M in the deﬁnition of ⟨ξ⟩,
(E.4.29)
⟨ξ⟩1−k
Hpg + σh(h−1 Im P)g +

s + 1 −k
2
Hp⟨ξ⟩
⟨ξ⟩g

≤−δg.
Then there exists χ ∈C∞
c (M) such that for all N and u ∈Hs
loc(M), f :=
Pu ∈Hs−k+1
loc
(M),
(E.4.30)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ Ch1/2∥B1u∥Hs−1/2
h
+ O(h∞)∥χu∥H−N
h
.
REMARK. The expression ⟨ξ⟩1−kσh(h−1 Im P) does not make sense glob-
ally unless σh(Im P) = Im σh(P) is identically zero. However, we can deﬁne
this expression as a smooth real valued function on a neighborhood of supp g
in T
∗M, since supp(⟨ξ⟩−kσh(Im P)) ∩supp g = ∅. Namely we put
(E.4.31)
σh(h−1 Im P) := σh(X(h−1 Im P))
near
supp g
where X ∈Ψ0
h(M) is properly supported and
WFh(X) ∩supp(⟨ξ⟩−kσh(Im P)) = ∅,
X = I + O(h∞) microlocally near supp g.
Here X Im P ∈hΨk−1
h
(M) and two diﬀerent choices of X produce the same
function in a neighbourhood of supp g.
Proof. Using Lemma E.45 we reduce to the case u ∈C∞(M). As in the
proof of Theorem E.47 we put
G := Oph(⟨ξ⟩s+ 1−k
2 g),
Y := Oph(⟨ξ⟩
k−1
2 ).
Following steps 1–2 in the proof of Theorem E.47, we obtain
Im⟨f, G∗Gu⟩= h Re⟨Z′u, u⟩,
where
Z′ = Z + h−1G∗G(Im P) ∈Ψ2s
h (M),
WFh(Z′) ⊂ellh(B1),
Z ∈Ψ2s
h (M) is deﬁned in (E.4.18), and h−1G∗G(Im P) ∈Ψ2s
h (M) since
σh(G∗G(Im P)) = 0 by assumption (1). Using (E.4.19), we calculate
⟨ξ⟩−2sσh(Z′) = g⟨ξ⟩1−kHpg
+

⟨ξ⟩1−kσh(h−1 Im P) +

s + 1 −k
2
⟨ξ⟩1−kHp⟨ξ⟩
⟨ξ⟩

g2.
By (E.4.29), we see that
⟨ξ⟩−2sσh
 Z′ + δ(Y G)∗(Y G)

≤0
in a neighbourhood of T
∗M \ ellh(B).
E.4. PROPAGATION ESTIMATES
587
By Proposition E.34 applied to −
 Z′ + δ(Y G)∗(Y G)

, we have
h Re⟨Z′u, u⟩≤−δh∥Y Gu∥2
L2 + Ch∥Bu∥2
Hs
h
+ Ch2∥B1u∥2
Hs−1/2
h
+ O(h∞)∥χu∥2
H−N
h
.
Arguing similarly to step 4 of the proof of Theorem E.47, we obtain (E.4.30).
□
E.4.3. Radial source/sink estimates. We now show that the control
condition (E.4.13) can in some situations be relaxed. In these cases, the posi-
tivity in the positive commutator argument comes not from the Hamiltonian
derivative of the escape function Hpg, but from the other terms in (E.4.29).
More speciﬁcally, our estimates will be associated to radial sources/sinks,
deﬁned as follows:
DEFINITION E.50 (Radial source/sink). Let κ : T ∗M \ 0 →∂T
∗M
be the projection map, see (E.1.11). Take p ∈Sk(T ∗M; R) and consider the
ﬂow (see Proposition E.5)
(E.4.32)
ϕt := exp(t⟨ξ⟩1−kHp) : T
∗M →T
∗M.
We say that a nonempty compact ϕt-invariant set
L ⊂{⟨ξ⟩−kp = 0} ∩∂T
∗M
is a radial source for p, if there exists a neighbourhood U ⊂T
∗M of L
such that uniformly in (x, ξ) ∈U ∩T ∗M,
κ(ϕt(x, ξ)) →L,
t →−∞;
(E.4.33)
|ϕt(x, ξ)| ≥C−1eθ|t||ξ|,
t ≤0,
(E.4.34)
for some C, θ > 0. Here | · | denotes a norm on the ﬁbers of T ∗M.
A radial sink for p is by deﬁnition a radial source for −p. (See Fig-
ure E.4 below.)
REMARKS. 1. The convergence in (E.4.33) is understood as follows: if d
is a distance function on T
∗M then
sup
(x,ξ)∈U
d
 κ(ϕt(x, ξ)), L

→0
as
t →−∞.
2. Note that (E.4.33) and (E.4.34) together imply
(E.4.35)
ϕt(x, ξ) →L
in T
∗M
as
t →−∞.
3. In order for p ∈Sk(T ∗M; R) to have a radial source or sink we need
k > 0. Indeed, assume instead that k ≤0. Let L be a radial source and
U be the neighborhood of L from Deﬁnition E.50.
Denote ep := ⟨ξ⟩−kp.
588
E. PROPAGATION ESTIMATES
L
L
∂T
∗M
∂T
∗M
{ξ = 0}
Figure E.3. The phase space picture of the Hamiltonian ﬂow of p = xξ
on T
∗R. The horizontal direction is x and the vertical direction is a
compactiﬁcation of ξ; the top and bottom lines correspond to {ξ =
±∞} ⊂∂T
∗M. The set L, consisting of two points, is a radial source.
Take any (x, ξ) ∈U ∩T ∗M, then p(ϕt(x, ξ)) = p(x, ξ).
On the other
hand ep(ϕt(x, ξ)) →0 as t →−∞since ep|L = 0.
By (E.4.34) we get
p(x, ξ) = 0. That is, p vanishes on U. In particular, Hp = 0 on U which
contradicts (E.4.34).
4. We say that (x, ξ) ∈∂T
∗M is a radial point if it is a ﬁxed point for ϕt,
that is ⟨ξ⟩1−kHp(x, ξ) = 0. (If p is homogeneous, this means that on the ray
κ−1(x, ξ) the vector ﬁeld Hp is radial, i.e. it is parallel to ξ·∂ξ. This explains
the term ‘radial point’.) The radial sources/sinks arising in the study of
asymptotically hyperbolic manifolds in Chapter 5 do consist of radial points.
However, the radial estimates presented here also apply to settings where
L contains non-radial points, such as Kerr–de Sitter metrics [Va13] and
Anosov ﬂows [DZ16].
EXAMPLE. Consider the following operator P ∈Ψ1
h(R):
(E.4.36)
P := x(hDx) + iγh = −ihx∂x + iγh,
γ ∈C.
Its principal symbol p := σh(P) is given by
p(x, ξ) = xξ,
Hp = x∂x −ξ∂ξ.
Then the following set is a radial source for p (consisting of radial points):
L := ∂T
∗R ∩{x = 0}.
See Figure E.3 for a phase space picture of the ﬂow ϕt = etHp. We encourage
the reader to look at Exercises E.34 and E.37 which explain the deﬁnitions
and statements below for this example.
E.4. PROPAGATION ESTIMATES
589
To make the subprincipal condition in our estimates invariant, we use
the following deﬁnition. Recall that by Proposition E.4, for a ∈Sk−1(T ∗M)
the function ⟨ξ⟩1−ka extends smoothly to T
∗M.
PROPOSITION E.51 (Eventual positivity/negativity). Assume that
p ∈Sk(T ∗M; R), ϕt is deﬁned by (E.4.32), L ⊂T
∗M is a compact ϕt-
invariant set, and a ∈Sk−1(T ∗M; R). The following are equivalent:
(1) there exists T > 0 such that
(E.4.37)
Z T
0
(⟨ξ⟩1−ka) ◦ϕt dt > 0
on L;
(2) there exists b ∈S0(T ∗M; R) such that
(E.4.38)
⟨ξ⟩1−k(a + Hpb) > 0
on L.
If the above conditions hold, we say that a is eventually positive on L with
respect to p. We say a is eventually negative if −a is eventually positive.
REMARKS. 1. It follows from (E.4.38) that eventual positivity of a does
not depend on the choice of the Riemannian metric in the deﬁnition of ⟨ξ⟩.
Moreover, since L is ϕt-invariant, the direction of propagation in (E.4.37)
does not matter.
2. In the case when ⟨ξ⟩1−kHp vanishes on L (in particular, in the application
in Chapter 5), eventual positivity of a is simply equivalent to ⟨ξ⟩1−ka being
positive on L.
Proof. 1. Assume that there exists T > 0 such that (E.4.37) holds. Put
b := 1
T
Z T
0
(T −t)(⟨ξ⟩1−ka) ◦ϕt dt ∈S0(T ∗M),
then integration by parts shows that
⟨ξ⟩1−kHpb = 1
T
Z T
0
(T −t)∂t
 (⟨ξ⟩1−ka) ◦ϕt

dt
= −⟨ξ⟩1−ka + 1
T
Z T
0
(⟨ξ⟩1−ka) ◦ϕt dt,
therefore
⟨ξ⟩1−k(a + Hpb) = 1
T
Z T
0
(⟨ξ⟩1−ka) ◦ϕt dt > 0
on L
and (E.4.38) follows.
2. Now, assume that (E.4.38) holds. Fix ε > 0 such that
a1 := ⟨ξ⟩1−k(a + Hpb) ≥ε
on L,
590
E. PROPAGATION ESTIMATES
and a constant C such that |b| ≤C on L. Since L is ϕt-invariant, we have
Z T
0
(⟨ξ⟩1−ka) ◦ϕt dt =
Z T
0
a1 ◦ϕt dt −
Z T
0
(⟨ξ⟩1−kHpb) ◦ϕt dt
≥εT −b ◦ϕT + b
≥εT −2C
on L. For T large enough, this implies (E.4.37).
□
We are now ready to state the ﬁrst radial estimate, which gives a priori
bounds near a radial source provided we are in suﬃciently high Sobolev
regularity. (See Figure E.4.)
THEOREM E.52 (High regularity radial estimate). Let P ∈Ψk
h(M)
be properly supported, k > 0, p := Re σh(P) ∈Sk(T ∗M),
L ⊂{⟨ξ⟩−kp = 0} ∩∂T
∗M
be a radial source for p (see Deﬁnition E.50) and ⟨ξ⟩−k Im σh(P) = 0 near L.
Let s ∈R satisfy the following threshold condition: the symbol
(E.4.39)
σh(h−1 Im P) +

s + 1 −k
2
Hp⟨ξ⟩
⟨ξ⟩
is eventually negative on L with respect to p as deﬁned in Proposition E.51.
Fix compactly supported B1 ∈Ψ0
h(M) such that L ⊂ellh(B1). Then
there exists compactly supported A ∈Ψ0
h(M) such that L ⊂ellh(A) and
χ ∈C∞
c (M) such that for all N and u ∈Hs
loc(M), f := Pu ∈Hs−k+1
loc
(M)
(E.4.40)
∥Au∥Hs
h ≤Ch−1∥B1f∥Hs−k+1
h
+ ChN∥χu∥H−N
h
.
REMARKS. 1.
The symbol σh(h−1 Im P) ∈Sk−1(T ∗M; R) is deﬁned
near L using (E.4.31).
2.
The condition that (E.4.39) is eventually negative is independent of
the choice of the density in the deﬁnition of Im P and the metric in the
deﬁnition of ⟨ξ⟩. Moreover, this condition is satisﬁed for s > 0 large enough.
See Exercises E.32 and E.33 for details.
3. Changing P to −P, we obtain an estimate for the case when L is a radial
sink. Similarly Theorem E.54 below can be applied to radial sources.
4.
Combining Theorem E.47 and Theorem E.52, we get bounds of the
form (E.4.40) for each A such that every backwards trajectory of ϕt starting
at WFh(A) converges to L, as long as the sign condition (E.4.12) holds.
5.
A stronger statement is available which gives a priori regularity of u
assuming that u lies in a suﬃciently high Sobolev class – see Exercise E.35.
E.4. PROPAGATION ESTIMATES
591
∂T
∗M
L
A
B1
B2
∂T
∗M
L
A
B1
B
Figure E.4. An illustration of Theorem E.52 for radial sources (left)
and Theorem E.54 for radial sinks (right). The horizontal line on the
top denotes ∂T
∗M. The dashed half-disk on the left denotes the wave-
front set of the operator B2 used in the proof of Theorem E.52. The
dashed half-annulus on the right denotes the wavefront set of B, reﬂect-
ing the fact that WFh(A) ∩WFh(B)̸ = ∅for the speciﬁc operators A, B
constructed in the proof of Theorem E.54.
Similarly to Theorem E.47, the proof of Theorem E.52 relies on an escape
function construction:
LEMMA E.53. Assume that L ⊂∂T
∗M is a radial source for p and let
U ⊂T
∗M be an open neighbourhood of L. Then there exists a function
χ ∈C∞
c (U) such that
• χ ≥0 everywhere;
• χ > 0 on L;
• ⟨ξ⟩1−kHpχ ≤0 everywhere.
Proof. By (E.4.35), we may shrink U so that ϕt(x, ξ) →L as t →−∞
uniformly in (x, ξ) ∈U. Take ψ ∈C∞
c (U; [0, 1]) such that ψ = 1 near L.
Then for T > 0 large enough, we have
(E.4.41)
t ≥T, (x, ξ) ∈supp ψ
=⇒
ψ
 ϕ−t(x, ξ)

= 1.
Put
χ :=
Z 2T
T
ψ ◦ϕt dt.
Then χ ≥0 everywhere and, since L is ϕt-invariant, χ > 0 on L. We also
see from (E.4.41) that supp χ ⊂U. It remains to show that
⟨ξ⟩1−kHpχ = ψ ◦ϕ2T −ψ ◦ϕT ≤0.
Indeed, suppose that ψ(ϕ2T (x, ξ)) > ψ(ϕT (x, ξ)) for some (x, ξ). Since 0 ≤
ψ ≤1 everywhere, this implies that ψ(ϕ2T (x, ξ)) > 0 and ψ(ϕT (x, ξ)) < 1.
By (E.4.41) applied to ϕ2T (x, ξ), we arrive to a contradiction.
□
We now give the proof of the high regularity radial estimate, using the
positive commutator estimate from Lemma E.49:
592
E. PROPAGATION ESTIMATES
Proof of Theorem E.52. 1. Using Proposition E.51 and the fact that (E.4.39)
is eventually negative on L, choose b ∈C∞(T
∗M; R) such that
(E.4.42)
⟨ξ⟩1−k
σh(h−1 Im P) +

s + 1 −k
2
Hp⟨ξ⟩
⟨ξ⟩
+ Hpb

< 0
on L.
Let B2 ∈Ψ0
h(M) be compactly supported and satisfy L ⊂ellh(B2); we will
ﬁx it in the second step of the proof. Take a neighbourhood U of L such
that for some constant δ > 0,
U ⊂ellh(B2),
(E.4.43)
⟨ξ⟩−k Im σh(P) = 0
on U,
(E.4.44)
⟨ξ⟩1−k
σh(h−1 Im P) +

s + 1 −k
2
Hp⟨ξ⟩
⟨ξ⟩
+ Hpb

≤−δ
on U.
(E.4.45)
Let χ ∈C∞
c (U) be the function constructed in Lemma E.53 and put
g := ebχ ∈C∞
c (U).
Put B := 0 and take A ∈Ψ0
h(M) which is elliptic on L and satisﬁes
WFh(A) ⊂{χ > 0}.
Then the assumptions of Lemma E.49 are satis-
ﬁed, with B1 replaced by B2. In particular, (E.4.29) follows from (E.4.45)
together with the inequality ⟨ξ⟩1−kHpχ ≤0. The estimate (E.4.30) then
gives
(E.4.46)
∥Au∥Hs
h ≤Ch−1∥B2f∥Hs−k+1
h
+ Ch1/2∥B2u∥Hs−1/2
h
+ O(h∞)∥χu∥H−N
h
.
2. It remains to remove the term Ch1/2∥B2u∥Hs−1/2
h
from (E.4.46). Let
V be a neighbourhood of L such that
V ⊂ellh(B1),
⟨ξ⟩−k Im σh(P) = 0
on V.
We choose B2 elliptic on L and with the following property: for each (x, ξ) ∈
WFh(B2), the trajectory ϕt(x, ξ) converges to L as t →−∞and lies inside V
for all t ≤0. The existence of such operator is guaranteed by (E.4.35).
By propagation of singularities (Theorem E.47), we have
∥B2u∥Hs−1/2
h
≤C∥Au∥Hs−1/2
h
+ Ch−1∥B1f∥Hs−k+1/2
h
+ ChN∥χu∥H−N
h
.
Combined with (E.4.46), this gives (using the elliptic estimate, Theorem E.33,
to bound ∥B2f∥Hs−k+1
h
in terms of ∥B1f∥Hs−k+1
h
)
∥Au∥Hs
h ≤Ch−1∥B1f∥Hs−k+1
h
+ Ch1/2∥Au∥Hs−1/2
h
+ ChN∥χu∥H−N
h
.
E.4. PROPAGATION ESTIMATES
593
By the interpolation inequality, Proposition E.21, with α := (2Ch1/2)−1,
r := s −1/2, s1 := −N, s2 := s, and putting the resulting term 1
2∥Au∥Hs
h
on the left-hand side, we get
∥Au∥Hs
h ≤Ch−1∥B1f∥Hs−k+1
h
+ ChN+s∥Au∥H−N
h
+ ChN∥χu∥H−N
h
.
Since N can be chosen arbitrarily large, this implies (E.4.40).
□
The second radial estimate bounds the solution near a radial sink, pro-
vided that we control it in a punctured neighbourhood of the sink and work
in suﬃciently low Sobolev regularity. (See Figure E.4.)
THEOREM E.54 (Low regularity radial estimate). Let P ∈Ψk
h(M)
be properly supported, k > 0, p := Re σh(P) ∈Sk(T ∗M),
L ⊂{⟨ξ⟩−kp = 0} ∩∂T
∗M
be a radial sink for p (see Deﬁnition E.50), and ⟨ξ⟩−k Im σh(P) = 0 near L.
Let s ∈R satisfy the following threshold condition: the symbol
(E.4.47)
σh(h−1 Im P) +

s + 1 −k
2
Hp⟨ξ⟩
⟨ξ⟩
is eventually negative on L with respect to p as deﬁned in Proposition E.51.
Fix compactly supported B1 ∈Ψ0
h(M) such that L ⊂ellh(B1). Then
there exist compactly supported A, B ∈Ψ0
h(M) such that L ⊂ellh(A),
WFh(B) ⊂ellh(B1) \ L and there exists χ ∈C∞
c (M) such that for all N
and u ∈Hs
loc(M), f := Pu ∈Hs−k+1
loc
(M), we have
(E.4.48)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ ChN∥χu∥H−N
h
.
REMARKS. 1. Similarly to Theorem E.52, the expression (E.4.47) makes
sense near L and its eventual negativity is invariant. Moreover, the threshold
condition is satisﬁed for large negative s – see Exercise E.33.
2. A stronger statement is available: if u is merely a distribution and Bu ∈
Hs
comp(M), B1f ∈Hs−k+1
comp (M), then Au ∈Hs
comp. See Exercise E.36.
Proof. As in the proof of Theorem E.52, choose b ∈C∞(T
∗M; R) and a
neighbourhood U of L such that for some constant δ > 0,
U ⊂ellh(B1),
(E.4.49)
⟨ξ⟩−k Im σh(P) = 0
on U,
(E.4.50)
⟨ξ⟩1−k
σh(h−1 Im P) +

s + 1 −k
2
Hp⟨ξ⟩
⟨ξ⟩
+ Hpb

≤−δ
on U.
(E.4.51)
594
E. HYPERBOLIC ESTIMATES
Let χ1, χ2 ∈C∞
c (U; [0, 1]) and ψ ∈C∞
c (U \ L; [0, 1]) satisfy
χ2 = 1
near L,
χ1 = 1
near supp χ2,
ψ = 1
near supp χ1 ∩supp(1 −χ2).
Using a quantization procedure Oph = OpM
h from Proposition E.15, put
g := ebχ1,
A := Oph(χ2),
B := Oph(ψ),
B2 := A + B.
Then the assumptions of Lemma E.49 are satisﬁed, with B1 replaced by B2.
In particular, the condition (E.4.29) follows from (E.4.51) and the fact that
supp(Hpχ1) ⊂{ψ = 1}. The estimate (E.4.30) (using Theorem E.33 to
bound ∥B2f∥Hs−k+1
h
in terms of ∥B1f∥Hs−k+1
h
) then gives
(E.4.52)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ Ch1/2∥B2u∥Hs−1/2
h
+ O(h∞)∥χu∥H−N
h
.
Recalling that B2 = A + B, we see that
(E.4.53)
∥Au∥Hs
h ≤C∥Bu∥Hs
h + Ch−1∥B1f∥Hs−k+1
h
+ Ch1/2∥Au∥Hs−1/2
h
+ O(h∞)∥χu∥H−N
h
.
It remains to use Proposition E.21 as in the proof of Theorem E.52.
□
