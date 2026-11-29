---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-056-62-resonances-in-strips
section_title: "Resonances in strips"
section_number: 6.2
pages: 388-400
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
6. RESONANCES IN STRIPS
Arguing as in Step 1 of the proof we see that same is true for all t ≥T0,
giving (6.1.16).
□
With Lemma 6.7 in place Propositions 6.3–6.5 apply to asymptotically
hyperbolic manifolds. Indeed, their proofs only used Lemma 6.2, which in
the asymptotically hyperbolic case should be replaced by Lemma 6.7. In
fact, these statements hold under more general assumptions near inﬁnity –
see Exercises 6.1–6.8.
6.2. RESONANCES IN STRIPS
In this section we study the properties of the scattering resolvent of an
operator P of the form (6.0.5) or (6.0.6) where the spectral parameter z lies
in an h-sized strip
(6.2.1)
Re z ∈[α, β] ⊂(0, ∞),
Im z ∈[−C0h, C0h],
α, β, C0 are ﬁxed and the semiclassical parameter h tends to zero. We show
that in the nontrapping case, the strip (6.2.1) has no resonances for h small
enough – see Theorems 6.10 and 6.13. We also prove existence of semiclassi-
cal defect measures associated to sequences of resonant states and show that
they are supported on the outgoing tail – see Theorems 6.11 and 6.14. In
fact, one way to establish existence of resonance free strips is by using these
defect measures and that will be exploited in a situation in which there is
trapping – see §6.3.
We assume that P(h) is a second order semiclassical diﬀerential operator
on a manifold M of the form (6.0.5) or (6.0.6). The L2 resolvent
R(z, h) = (P(h) −z)−1 : L2(M) →H2(M),
Im z > 0
admits a meromorphic continuation to the region (6.2.1),
(6.2.2)
R(z, h) : L2
comp(M) →H2
loc(M),
z ∈[α, β] + i[−C0h, C0h].
Indeed, for the case (6.0.5) this follows from Theorem 4.4 since the operator
P(h) satisﬁes the black box assumptions of §4.1, see Example 1 preceding
Lemma 4.12. For the case (6.0.6) this follows from Theorem 5.33 (assuming
h is small enough).
Fix h and assume that z is a resonance, that is a pole of R(z, h), in the
region (6.2.1). Then
(6.2.3)
R(w, h) =
J
X
j=1
Bj
(w −z)j + B(w, z),
where w 7→B(w, z) is holomorphic near z and BJ̸ = 0.
6.2. RESONANCES IN STRIPS
389
The space of resonant states at z is the range of the operator BJ – see
Theorems 4.7 and 4.9. It is a ﬁnite-dimensional subspace of C∞(M) and
each resonant state u solves the equation
(P(h) −z)u = 0.
6.2.1. The Euclidean case. We start with the case (6.0.5), where P =
P(h) is a Schr¨odinger operator on a metric perturbation of Rn, with n odd.
To study the resolvent at high energies, we will use the method of com-
plex scaling as presented in §4.5. More precisely, ﬁx a constant r1 > r0, with
r0 given by (6.1.1), take a scaling angle θ ∈(0, π/2), and deﬁne the contour
Γθ ⊂Cn by
Γθ = fθ(Rn);
fθ : Rn →Cn,
fθ(x) = x + i∂xFθ(x),
where Fθ : Rn →R is a smooth convex function satisfying
(6.2.4)
Fθ(x) = 0
near B(0, r1);
Fθ(x) = tan θ
2
|x|2,
x ≥2r1.
Consider the complex scaled operator Pθ = Pθ(h), which is a second order
semiclassical diﬀerential operator on Γθ (see §E.1.1) deﬁned as follows:
• on fθ(B(0, r1)) = B(0, r1) ⊂Rn, Pθ(h) = P(h) = −h2∆g + V ;
• on fθ(Rn \B(0, r0)), Pθ(h) = −h2∆Γθ, with ∆Γθ deﬁned by (4.5.7).
The two deﬁnitions agree in the transition region by (6.1.1). We use the
map fθ to identify Γθ with Rn; then Pθ −z deﬁnes an operator
(6.2.5)
Pθ −z : H2(Rn) →L2(Rn).
By Theorem 4.36, (6.2.5) is a Fredholm operator for z in the region C \
e−2iθ[0, ∞).
We henceforth assume that h is small enough so that this
region contains (6.2.1). Moreover, (6.2.5) has a meromorphic inverse
(Pθ −z)−1 : L2(Rn) →H2(Rn).
By Theorem 4.38, resonances in the region (6.2.1) coincide with the poles
of the inverse of (6.2.5).
We record here some basic facts about the semiclassical principal symbol
of Pθ:
LEMMA 6.8. Suppose that pθ = σh(Pθ) is the semiclassical principal sym-
bol of Pθ. Then
(1) Im pθ(x, ξ) ≤0 everywhere.
(2) For E ∈R,
(6.2.6)
{⟨ξ⟩−2(pθ −E) = 0} ⊂p−1(E).
390
6. RESONANCES IN STRIPS
Moreover, if 0 < α ≤β, then there exists δ > 0 such that for E ∈[α, β] and
|x| ≥2r1 (see (6.2.4))
|pθ(x, ξ) −E| ≥δ⟨ξ⟩2.
(6.2.7)
(3) If
(6.2.8)
ϕt := exp(t⟨ξ⟩−1HRe pθ) : T
∗Rn →T
∗Rn,
then for all (x, ξ) and t0 ≤t1,
(6.2.9)
ϕt(x, ξ) ∈{⟨ξ⟩−2 Im pθ = 0}
for all t ∈[t0, t1]
=⇒ϕt(x, ξ) = exp(t⟨ξ⟩−1Hp)(x, ξ)
for all t ∈[t0, t1].
Proof. 1. For r1 > r0 introduced before (6.2.4)
(6.2.10)
pθ(x, ξ) =
(
(1 + i∇2Fθ(x))−2ξ, ξ

,
|x| ≥r0;
p(x, ξ) = |ξ|2
g + V (x),
|x| ≤r1.
Since Fθ is convex, ∇2Fθ(x) deﬁnes a nonnegative real quadratic form. Di-
agonalizing it, we derive the following properties of pθ:
Im pθ(x, ξ) ≤0
everywhere;
(6.2.11)
Im pθ(x, ξ) = 0 =⇒∇2Fθ(x)ξ = 0.
(6.2.12)
In particular we obtain part (1) or the lemma.
2. Since ∇2Fθ(x) is nonnegative,
∇2Fθ(x)ξ = 0 =⇒⟨∂xj∇2Fθ(x)ξ, ξ⟩= 0.
This implies that for each (x, ξ) such that Im pθ(x, ξ) = 0,
(6.2.13)
pθ(x, ξ) = p(x, ξ),
∇pθ(x, ξ) = ∇p(x, ξ).
3. From (6.2.13) we obtain (6.2.6). Moreover, for α > 0, it follows from (6.2.4)
and (6.2.10) that there exists δ > 0 such that
|pθ(x, ξ) −Re z| ≥1
2 (| Re pθ(x, ξ) −Re z| + | Im pθ(x, ξ)|)
≥δ⟨ξ⟩2
for |x| ≥2r1.
That gives (6.2.7).
4. We ﬁnally relate the rescaled Hamiltonian ﬂow associated to Re pθ given
by (6.2.8) to the corresponding object for the unscaled symbol p. By (6.2.13),
ϕt agrees with the ﬂow generated by p as long as Im pθ = 0: that gives
(6.2.9).
□
6.2. RESONANCES IN STRIPS
391
REMARK. It is convenient to use the rescaled ﬂow (6.2.8) so that it is
deﬁned on the compactiﬁed co-tangent bundle T
∗Rn (see §E.1.3) and we can
quote general propagation results of §E.4. Since ξ is bounded on Γ±
[α,β] all
the statements from §6.1 remain valid for the ﬂow ϕt.
We now show that at high frequency, L2 solutions to the equation (Pθ −
z)u = f are controlled away from the outgoing tail. We also show that
a positive fraction of their mass is localized near the trapped set.
The
resulting statement essentially reduces the analysis of resonance free regions
inside (6.2.1) to a neighbourhood of the trapped set. We use the notion
of semiclassical pseudodiﬀerential operators, their wavefront sets WFh, and
their elliptic sets ellh, see §§E.1,E.2.
PROPOSITION 6.9 (Semiclassical outgoing estimates). Fix 0 <
α ≤β and C0 > 0. Then the following estimates hold for all N, z sat-
isfying (6.2.1) and u ∈L2(Rn), f := (Pθ −z)u ∈L2(Rn), with constants
independent of u, z, h:
1. Let A ∈Ψ0
h(Rn) be compactly supported and WFh(A) ∩Γ+
[α,β] = ∅. Then
(6.2.14)
∥Au∥L2 ≤Ch−1∥f∥L2 + ChN∥u∥L2.
2. Let B ∈Ψ0
h(Rn) be compactly supported and K[α,β] ⊂ellh(B). Then for
h small enough,
(6.2.15)
∥u∥L2 ≤C∥Bu∥L2 + Ch−1∥f∥L2.
Proof. 1. We start by remarking that Im z = O(h) and (6.2.6) imply that
σh(Pθ −z) = pθ −Re z,
Re z ∈[α, β],
{⟨ξ⟩−2(pθ −z) = 0} ⊂p−1([α, β]).
To prove (6.2.14) we use the following fact: for each (x, ξ) ∈WFh(A), there
exists T ≥0 such that (with ϕt deﬁned in (6.2.8))
(6.2.16)
ϕ−T (x, ξ) ∈ellh(Pθ −z) = {⟨ξ⟩−2(pθ −Re z)̸ = 0}.
Indeed, we have (x, ξ) /∈Γ+
[α,β]. If (x, ξ) /∈p−1([α, β]), then (x, ξ) ∈ellh(Pθ −
z) by (6.2.6). Otherwise, (x, ξ) /∈Γ+, therefore there exists T1 ≥0 such that
e−T1⟨ξ⟩−1Hp(x, ξ) ∈{r ≥2r1}. By (6.2.7) and (6.2.9), we see that (6.2.16)
holds for some T ∈[0, T1].
The estimate (6.2.14) follows from applying propagation of singularities,
Theorem E.47, to the operator P = Pθ −z, with the controlling operator
(denoted by B in Theorem E.47) equal to Pθ −z as well. Here the sign con-
dition (E.4.12) is satisﬁed by Lemma 6.8 and the control condition (E.4.13)
is satisﬁed by (6.2.16). (See also Remark 1 after Theorem E.47.)
392
6. RESONANCES IN STRIPS
2. We now prove (6.2.15). Fix a cutoﬀfunction
χ ∈C∞
c (Rn),
χ = 1 near {|x| ≤2r1}.
We ﬁrst show the estimate
(6.2.17)
∥χu∥L2 ≤C∥Bu∥L2 + Ch−1∥f∥L2 + ChN∥u∥L2.
We use the following fact: there exists T ≥0 such that for each (x, ξ) ∈
T
∗Rn, x ∈supp χ,
(6.2.18)
ϕ−T (x, ξ) ∈ellh(Pθ −z −iB∗B) = ellh(Pθ −z) ∪ellh(B).
Indeed, if (x, ξ) /∈Γ+
[α,β], this follows from (6.2.16). If (x, ξ) ∈Γ+
[α,β], then
by Proposition 6.4, and since K[α,β] ⊂ellh(B), there exists T1 ≥0 such that
e−T1⟨ξ⟩−1Hp(x, ξ) ∈ellh(B). By (6.2.9), we see that (6.2.18) holds for some
T ∈[0, T1].
To show (6.2.17), it remains to use propagation of singularities, Theo-
rem E.47, with the controlling operator Pθ −z −iB∗B, together with the
inequality (here B∗∈Ψ0
h is uniformly bounded on L2)
∥(Pθ −z −iB∗B)u∥L2 ≤∥f∥L2 + C∥Bu∥L2.
In fact, we replace A with χ, B with Pθ −z −iB∗B ∈Ψ2
h(Rn) and B1 = I
in (E.4.14) to obtain (6.2.17).
3. To conclude the proof of (6.2.15) it remains to show the estimate
(6.2.19)
∥(1 −χ)u∥L2 ≤C∥f∥L2 + ChN∥u∥L2.
The operator Pθ −z can be written in terms of the standard quantiza-
tion (E.1.18) as follows:
Pθ −z = Oph(˜p),
˜p = pθ −Re z + O(h)S1
1,0 ∈S
2
1,0
where the classes S
k
1,0 = S
k
1,0(T ∗Rn), deﬁned in (E.1.16), require uniform
control on derivatives as x →∞.
Using (6.2.7) (1−χ is supported in the region |x| > 2r1) and the elliptic
parametrix construction from the proof of Proposition E.32 for the S
k
1,0
calculus reviewed in §E.1.5, we construct an operator
(6.2.20)
Q ∈Oph(S
−2
1,0),
1 −χ = Q(Pθ −z) + Oph(h∞S
−∞
1,0 ).
By Proposition E.19, ∥Q∥L2→L2 ≤C, and the remainder in (6.2.20) is
O(h∞)L2→L2. Applying (6.2.20) to u ∈L2, we get (6.2.19).
Combining (6.2.17) and (6.2.19), and taking h small enough, we ob-
tain (6.2.15).
□
6.2. RESONANCES IN STRIPS
393
An immediate application of Proposition 6.9 is a resonance free strip of
size C0h for arbitrary C0 when there is no trapping at the energies in [α, β]:
THEOREM 6.10 (Nontrapping estimates in strips). Suppose that P
is given by (6.0.5) and Pθ is its complex scaled version (6.2.5). Fix 0 < α ≤
β, C0 > 0, χ ∈C∞
c (Rn), and assume that
K[α,β] = ∅.
Then the following estimates hold for h small enough, all s ≥0, and all
z ∈[α, β] + i[−C0h, C0h]:
∥(Pθ −z)−1∥Hs
h(Rn)→Hs+2
h
(Rn) ≤Ch−1,
(6.2.21)
∥χR(z, h)χ∥Hs
h(Rn)→Hs+2
h
(Rn) ≤Ch−1.
(6.2.22)
In particular we have a resonance free region
(6.2.23)
Res(P) ∩
 [α, β] + i[−C0h, C0h]

= ∅.
Proof. 1. Since C∞
c (Rn) is dense in Hs(Rn), the estimate (6.2.21) follows
from showing that for each
f ∈C∞
c (Rn),
u := (Pθ −z)−1f ∈H2(Rn),
we have
(6.2.24)
∥u∥Hs+2
h
(Rn) ≤Ch−1∥f∥Hs
h(Rn).
Next, (6.2.22) follows immediately from (6.2.21) and Theorem 4.37, if we
choose the constant r1 in the construction of the complex scaling contour Γθ
such that supp χ ⊂B(0, r1).
2. The operator Pθ −z is elliptic near ﬁber (ξ) inﬁnity, that is, there exists
a constant C1 > 0 such that
|pθ(x, ξ) −Re z| ≥⟨ξ⟩2/C1
for |ξ| ≥C1.
Take χ ∈C∞
c (Rn) with χ = 1 near B(0, C1). Using an elliptic parametrix
as in Step 3 of the proof of Proposition 6.9, we get
∥(1 −χ(hDx))u∥Hs+2
h
(Rn) ≤C∥f∥Hs
h(Rn) + O(h∞)∥u∥L2(Rn).
On the other hand,
∥χ(hDx)u∥Hs+2
h
(Rn) ≤C∥u∥L2(Rn).
Adding these estimates, we get
(6.2.25)
∥u∥Hs+2
h
(Rn) ≤C∥f∥Hs
h(Rn) + C∥u∥L2(Rn).
394
6. RESONANCES IN STRIPS
3. We will now use the fact that K[α,β] = ∅. This means that the estimate
(6.2.15) holds with B ≡0, giving
∥u∥L2 ≤Ch−1∥f∥L2.
Combining this with (6.2.25), we get (6.2.24), ﬁnishing the proof.
□
6.2.2. Semiclassical defect measures. One way to understand families
of functions depending on h →0 is by associating to them measures on the
cotangent bundle. Properties of these measures capture classical properties
in a rougher way than propagation estimates – see §E.3. However, results
about measures can be suﬃcient for obtaining, say, resonance free strips. In
this section we study semiclassical measures associated to resonant states.
We will use them in §6.3 to obtain resonance free regions in the case of
normally hyperbolic trapping.
We keep working in the Euclidean setting (6.0.5) and use the complex
scaled operator Pθ(h), see §6.2.1.
We endow Rn with the volume form
induced by the metric g, so that the operator P is symmetric.
Assume that we have sequences hj →0, zj satisfying (6.2.1), and
uj ∈H2(Rn)
is a family of L2 normalized o(h)-quasimodes to the operator Pθ −z:
∥uj∥L2 = 1,
(6.2.26)
∥(Pθ(hj) −zj)uj∥L2 = o(hj).
(6.2.27)
In particular, one can take zj to be a sequence of resonances of P and let
uj be elements of the kernel of Pθ(hj) −zj; on {r ≤r1}, uj coincide with
resonant states of R(z, h) by Theorem 4.37.
By Theorem E.42, passing to a subsequence we may assume that uj
converges to some nonnegative Borel measure µ on T ∗Rn in the following
sense (see Deﬁnition E.28 for the class Ψcomp
h
):
(6.2.28)
⟨A(hj)uj, uj⟩→
Z
T ∗Rn σh(A) dµ
as j →∞,
A ∈Ψcomp
h
(Rn).
By (6.2.1), we may moreover pass to a subsequence satisfying
(6.2.29)
Re zj →E ∈[α, β],
Im zj
hj
→ν ∈[−C0, C0]
as j →∞.
Henceforth we will suppress the dependence of h, z, u on j in notation.
The main result of this section is the following
THEOREM 6.11 (Measures associated to resonant states). Under
the assumptions (6.2.26)–(6.2.29), the measure µ has the following proper-
ties:
6.2. RESONANCES IN STRIPS
395
1. µ is supported on Γ+
E, that is µ(T ∗Rn \ Γ+
E) = ∅.
2. For each neighbourhood U of KE, we have µ(U) > 0.
3. For each U ⊂T ∗Rn ∩{r ≤r1} and each t ≥0,
(6.2.30)
µ(e−tHp(U)) = e2νtµ(U).
REMARKS. 1. The condition (6.2.30) can also be written in the form
LHpµ = −2νµ
on {r ≤r1}
where LHp denotes the Lie derivative, d
dt

t=0(etHp)∗µ.
2. By (6.1.9) (strictly speaking, its analogue for Γ+), we have
(6.2.31)
e−tHp(Γ+
E ∩{r ≤r1}) ⊂Γ+
E ∩{r ≤r1},
t ≥0,
therefore (6.2.30) implies that ν ≤0. This is consistent with the fact that
there are no resonances in the upper half z-plane.
3. Theorem 6.11 implies the resonance free strip of Theorem 6.10; indeed,
if K[α,β] = ∅then we may take U = ∅in part 2 of Theorem 6.11. Of course,
both Theorem 6.10 and Theorem 6.11 rely on Proposition 6.9, where most
of the hard work is done.
Proof. 1. By Theorem E.43 applied to the operator Pθ−E and using (6.2.27)
we have
µ(T ∗Rn \ p−1
θ (E)) = 0.
By (6.2.6) this implies that µ(T ∗Rn \ p−1(E)) = 0.
Moreover, for each
A ∈Ψcomp
h
(T ∗Rn) with WFh(A) ∩Γ+ = ∅, we have by (6.2.14), (6.2.26),
and (6.2.27)
∥Au∥L2 ≤Ch−1∥(Pθ −z)u∥L2 + ChN →0
as j →∞.
(Recall that we suppressed the dependence on j in notation.)
It follows
from (6.2.28) that for each a ∈C∞
c (T ∗Rn),
supp a ∩Γ+ = ∅=⇒
Z
T ∗Rn a dµ = 0.
Therefore, µ(T ∗Rn \ Γ+) = 0, ﬁnishing the proof of the ﬁrst claim.
2. Let U be a neighbourhood of KE and take B ∈Ψcomp
h
(Rn) such that
KE ⊂ellh(B) and WFh(B) ⊂U. Then by (6.2.15), (6.2.26), and (6.2.27),
we have
∥Bu∥L2 ≥C−1∥u∥L2 −h−1∥(Pθ −z)u∥L2 ≥1
2C
for large j.
Applying (6.2.28) to the expression ∥Bu∥2
L2 = ⟨B∗Bu, u⟩, we see that
Z
T ∗Rn |σh(B)|2 dµ > 0,
396
6. RESONANCES IN STRIPS
which implies that µ(U) > 0, proving the second claim.
3. To prove the last claim, take a cutoﬀfunction
χ ∈C∞
c (Rn),
χ = 1
near {r ≤r1},
supp χ ∩supp Fθ = ∅,
where Fθ is the function deﬁning the complex scaling contour, see (6.2.4).
By (6.2.27) we have
∥χ(Pθ −z)u∥L2 = o(h).
Since supp χ ∩supp Fθ = ∅we have
χPθ = χP.
By Theorem E.44 with P replaced by χ(P −Re z −iνh) (whose proof still
applies despite the fact that Re z depends on h, since it does not inﬂuence the
right-hand side of (E.3.12)), we get for each a ∈C∞
c (T ∗Rn) with supp a ⊂
{r ≤r1},
Z
T ∗Rn Hpa −2νa dµ = 0.
Since µ is supported on Γ+
E and by (6.2.31), we see that
Z
T ∗Rn a ◦etHp dµ = e2νt
Z
T ∗Rn a dµ
when supp a ⊂{r ≤r1}, t ≥0.
This implies (6.2.30).
□
6.2.3. The asymptotically hyperbolic case. We now consider the case
of asymptotically hyperbolic Laplacian (6.0.6).
We ﬁx a canonical boundary deﬁning function y1 on M, put x1 := y2
1,
and use the extended modiﬁed Laplacian introduced in §5.3, which is a
diﬀerential operator on the even extension X of M. Since that operator is
denoted P(λ), we ﬁrst ﬁx some notation to avoid conﬂicts with Chapter 5.
Let Ph(ω) be the semiclassical version of the extended modiﬁed Laplacian
introduced in (5.3.8). We assume that h is small. For z in (6.2.1), put
(6.2.32)
eP(z) = eP(z; h) := Ph(ω)
where ω ∈C is uniquely deﬁned by
z = ω2 + (n −1)2
4
h2,
Re ω > 0;
by (6.2.1), we have
ω =
√
Re z + i Im z
2
√
Re z
+ O(h2).
6.2. RESONANCES IN STRIPS
397
Then eP(z) is a second order semiclassical diﬀerential operator on X. It is
related to the operator P = −h2∆g from (6.0.6) by the following corollary
of (5.3.9):
(6.2.33)
eP(z) = x
iω
2h−n+3
4
1
(P −z)x
n−1
4 −iω
2h
1
on M ⊂X.
Fix
(6.2.34)
s > 1
2 + C0
2√α,
where C0 is the constant from (6.2.1). By Theorem 5.30,
eP(z) : X s →¯Hs−1(X),
z ∈[α, β] + i[−C0h, C0h]
is a holomorphic family of Fredholm operators, and it has a meromorphic
inverse eP(z)−1. Here the space X s ⊂¯Hs(X) is deﬁned in (5.6.1) and ¯Hs(X)
denote Sobolev spaces on X as a manifold with boundary (see §E.1.8).
The L2 resolvent of P continues meromorphically from the upper half
plane to (6.2.1) by Theorem 5.33. The resulting resonances are contained
in the set of poles of eP(z)−1 by (5.6.20):
(6.2.35)
R(z, h)f = x
n−1
4 −iω
2h
1
  eP(z)−1x
iω
2h−n+3
4
1
f


M,
f ∈C∞
c (M).
The analogue of Proposition 6.9 in the asymptotically hyperbolic case is
given by the next result. To formulate it we recall from (5.4.30) the following
deﬁnition:
j : T ∗M \ 0 →T ∗M,
j(x, ξ) :=

x, ξ + |ξ|g
dx1
2x1

.
The purpose of j is to map the Hamiltonian dynamics of p = |ξ|2
g into that
of σh( eP(z)), see Lemma 5.20. (Recall from §6.1.2 that the use of the letter p
in this chapter is diﬀerent from Chapter 5.) It is possible to make x1 equal
to 1, and thus j the identity map, on an arbitrary ﬁxed compact subset
of M.
PROPOSITION 6.12 (Semiclassical outgoing estimates, asymp-
totically hyperbolic case). The following estimates hold for all N, z
satisfying (6.2.1), and u ∈¯Hs(X), f := eP(z)u ∈¯Hs−1(X), with constants
independent of u, z, h:
1. Let A ∈Ψ0
h(M) be compactly supported and WFh(A) ∩j(Γ+
[α,β]) = ∅.
Then
(6.2.36)
∥Au∥Hs
h ≤Ch−1∥f∥¯Hs−1
h
(X) + ChN∥u∥¯Hs
h(X).
398
6. RESONANCES IN STRIPS
2. Let B ∈Ψ0
h(M) be compactly supported and j(K[α,β]) ⊂ellh(B). Then
for h small enough,
(6.2.37)
∥u∥¯Hs
h(X) ≤C∥Bu∥Hs
h + Ch−1∥f∥¯Hs−1
h
(X).
Proof. 1. The estimate (6.2.36) follows directly from Theorem 5.35 where
we put Q := 0. Indeed, the control condition (5.6.29) follows from the fact
that WFh(A) ∩j(Γ+
[α,β]) = ∅, see (5.6.31).
2. For (6.2.37), we use Theorem 5.34. (A more direct approach would be as
follows: we ﬁrst prove Lemma 5.23 with A0 := B which is possible since the
control condition (5.5.14) holds by Lemmas 5.19–5.20 and Proposition 6.4.
We next combine it with Lemma 5.25 similarly to the proof of (5.5.27). Here
we give a diﬀerent proof using results already established in §5.6.3.)
Take Q, Z ∈Ψcomp
h
(M) such that
σh(Q) ≥0,
WFh(Q) ⊂ellh(B),
j(K[α,β]) ⊂ellh(Q);
WFh(Z) ⊂ellh(B),
WFh(I −Z) ∩WFh(Q) = ∅.
By Proposition 6.4 and since j(K[α,β]) ⊂ellh(Q), the condition (5.6.25)
is satisﬁed. Thus Q controls trapping in the sense of (5.6.23). Applying
Theorem 5.34 to (I −Z)u and recalling (6.2.32) we get
∥(I −Z)u∥¯Hs
h(X) ≤Ch−1∥( eP(z) −iQ)(I −Z)u∥¯Hs−1
h
(X)
≤Ch−1∥eP(z)(I −Z)u∥¯Hs−1
h
(X) + ChN∥u∥¯Hs
h(X)
where in the last inequality we used that Q(I −Z) = O(h∞)Ψ−∞. This
implies that
∥u∥¯Hs
h(X) ≤∥(I −Z)u∥¯Hs
h(X) + ∥Zu∥Hs
h
≤Ch−1∥f∥¯Hs−1
h
(X) + Ch−1

[ eP(z), Z]u

Hs−1
h
+ ∥Zu∥Hs
h + ChN∥u∥¯Hs
h(X).
Now (6.2.37) follows using the elliptic estimate, Theorem E.33, since Z and
h−1[ eP(z), Z] lie in Ψcomp
h
(M) and have wavefront sets contained in ellh(B).
Here we take h small enough to remove the ChN∥u∥¯Hs
h(X) remainder.
□
Armed with Proposition 6.12, we prove the asymptotically hyperbolic
version of the nontrapping estimate, Theorem 6.10:
THEOREM 6.13. Fix 0 < α ≤β, C0 > 0, χ ∈C∞
c (M), and assume that
K[α,β] = ∅.
6.2. NORMALLY HYPERBOLIC TRAPPING
399
Then the following estimates hold for h small enough, s satisfying (6.2.34),
and all z ∈[α, β] + i[−C0h, C0h]:
∥eP(z)−1∥¯Hs−1
h
(X)→¯Hs
h(X) ≤Ch−1,
(6.2.38)
∥χR(z, h)χ∥Hs−1
h
→Hs
h ≤Ch−1.
(6.2.39)
Proof. Assume that u ∈¯Hs(X) and f := eP(z)u ∈¯Hs−1(X). By (6.2.37)
with B = 0, we have
∥u∥¯Hs
h(X) ≤Ch−1∥f∥¯Hs−1
h
(X),
implying (6.2.38).
Next, (6.2.39) follows directly from (6.2.38), (6.2.35), and the fact that
we may choose the deﬁning function x1 to be equal to 1 on supp χ.
□
Finally we discuss semiclassical measures associated to o(h) quasimodes
for the operator eP(z), see §6.2.2. Namely, assume that we have sequences
hj →0, zj satisfying (6.2.1), s satisﬁes (6.2.34), E, ν are deﬁned by (6.2.29),
and uj ∈X s satisfy
∥uj∥¯Hs
hj (X) = 1,
(6.2.40)
∥eP(zj, hj)uj∥¯Hs−1
hj
(X) = o(hj).
(6.2.41)
Similarly to (6.2.28) we assume that the restrictions uj|M converge to a non-
negative Borel measure µ on T ∗M, where we use the volume form induced
by the metric g to deﬁne the inner product on L2(M).
The properties of semiclassical measures associated to uj are given by
the following analogue of Theorem 6.11 (whose proof applies to the asymp-
totically hyperbolic case, substituting Proposition 6.12 in place of Proposi-
tion 6.9):
THEOREM 6.14. Under the assumptions (6.2.34), (6.2.40), (6.2.41), (6.2.28)
(for all A ∈Ψcomp
h
(M)), and (6.2.29), the semiclassical measure µ on T ∗M
has the following properties:
1. µ is supported on j(Γ+
E), that is µ(T ∗M \ j(Γ+
E)) = 0.
2. For each neighbourhood U of j(KE), we have µ(U) > 0.
3.
If we choose the function x1 in (6.2.33) such that2 x1 = 1 near
{r ≤r0}, where r is deﬁned in (6.1.13) and r0 is deﬁned in Lemma 6.6,
then for all U ⊂T ∗M ∩{r ≤r0} and t ≥0 we have
(6.2.42)
µ(e−tHp(U)) = e2νtµ(U).
2Strictly speaking this means that we have to use two canonical boundary deﬁning functions
on M: one in (6.1.13) and another one in (6.2.33).
