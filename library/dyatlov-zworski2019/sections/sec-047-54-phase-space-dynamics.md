---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-047-54-phase-space-dynamics
section_title: "Phase space dynamics"
section_number: 5.4
pages: 331-340
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
331
5.4. PHASE SPACE DYNAMICS
We now study the zero set and the Hamiltonian ﬂow of the principal symbol p
of the semiclassically rescaled modiﬁed Laplacian Ph(ω) (see (5.3.11)), in
preparation for the propagation estimates of §5.5. In this section, we always
consider the case of ω ∈R.
To understand the behavior of p both for bounded ξ and for |ξ| go-
ing to inﬁnity, we use the ﬁber-radially compactiﬁed cotangent bundle T
∗X,
see §E.1.3. The values of |ξ| = ∞correspond to the boundary ∂T
∗X (called
the ﬁber inﬁnity), which is diﬀeomorphic to the cosphere bundle over X.
Since p is a polynomial of order 2 in ξ, the rescaled symbol ⟨ξ⟩−2p and
the rescaled Hamiltonian vector ﬁeld ⟨ξ⟩−1Hp extend smoothly to T
∗X (see
Propositions E.4 and E.5). Therefore, we consider the ﬂow
(5.4.1)
exp(t⟨ξ⟩−1Hp)
on {⟨ξ⟩−2p = 0} ⊂T
∗X.
Note that the symbol p depends on the choice of ω.
We will often use the following coordinates on the ﬁbers of T
∗Y \ 0,
where Y ⊂X is deﬁned in (5.3.1):
(5.4.2)
ρ = (ξ2
1 + |ξ′|2
g1)−1/2 ∈[0, ∞),
ˆξ = (ˆξ1, ˆξ′) = ρξ ∈S∗
xY.
Here S∗Y denotes the cosphere bundle:
S∗Y = {(x, ˆξ1, ˆξ′): ˆξ2
1 + |ˆξ′|2
g1 = 1}.
Using (5.3.13), we calculate in the coordinates (x, ρ, ˆξ),
(5.4.3)
ρ2p = 4x1ˆξ2
1 −4ρωˆξ1 + |ˆξ′|2
g1.
5.4.1. Characteristic set. We ﬁrst study the characteristic set
{⟨ξ⟩−2p = 0} ⊂T
∗X.
We will show that for ω̸ = 0 it splits into two components. To deﬁne them,
we use an auxiliary function
(5.4.4)
ϕ = ϕ(x1) ∈C∞(X; R),
such that, with ε1 > 0 deﬁned in (5.3.1)
ϕ(x1) = 1
2 log x1
for x1 ≥ε2
1;
(5.4.5)
ϕ′(x1) > 0, x1ϕ′(x1) < 1
for all x1.
(5.4.6)
To construct ϕ(x1) it suﬃces to construct ϕ′ which is straightforward, see
Figure 5.4. We have
(5.4.7)

dϕ −dx1
2x1

g < 1
on M = {x1 > 0}.
332
5. PHASE SPACE DYNAMICS
x1
0
ε2
1
−ε
1
x1
1
2x1
ϕ′(x1)
Figure 5.4. The derivative of the function ϕ from (5.4.4). Here (5.4.5)
means that ϕ′ =
1
2x1 for x1 ≥ε2
1 and (5.4.6) means that the graph of ϕ′
lies in the shaded region.
On {x1 ≥ε2
1} this follows from (5.4.5) and on {0 < x1 ≤ε2
1} this follows
from (5.3.3) and (5.4.6).
LEMMA 5.14 (Splitting of the characteristic set). There exist closed
ω-dependent sets Σ± ⊂T
∗X such that (see Figure 5.5)
{⟨ξ⟩−2p = 0} = Σ+ ⊔Σ−,
ω ∈R \ {0};
(5.4.8)
{⟨ξ⟩−2p = 0} ∩∂T
∗X = bΣ+ ⊔bΣ−,
ω ∈R;
(5.4.9)
here bΣ± := Σ± ∩∂T
∗X are independent of ω. Moreover,
(5.4.10)
± ⟨ξ⟩−1(∂ωp + ∂ξp · ∂xϕ) > 0
on Σ±,
ω ∈R \ {0}
where ϕ was deﬁned in (5.4.4). Finally,
Σ± ∩∂T
∗M = ∅
for ω ∈R;
(5.4.11)
Σ± ∩T
∗M = ∅
for ± ω > 0.
(5.4.12)
REMARK. See (5.7.12) below for a general relativistic interpretation of
the sets Σ± in terms of two halves of the light cone.
Proof. 1. Deﬁne the function
q := ∂ωp + ∂ξp · ∂xϕ ∈Poly1(T ∗X).
We put
(5.4.13)
Σ± := {⟨ξ⟩−2p = 0} ∩{±⟨ξ⟩−1q ≥0}.
5.4. PHASE SPACE DYNAMICS
333
Clearly, Σ± are closed and their union equals the characteristic set. To show
that Σ+ ∩Σ−= ∅, as well as (5.4.10), we need
(5.4.14)
{⟨ξ⟩−2p = 0} ∩{⟨ξ⟩−1q = 0} = ∅
for ω ∈R \ {0}.
The splitting (5.4.9) follows from (5.4.8) and the fact that Σ± ∩∂T
∗X are
independent of ω (since ∂ωp ∈Poly1(T ∗X), ∂ωq ∈Poly0(T ∗X)).
2. We ﬁrst show (5.4.14) on T
∗M = {x1 > 0}. By Proposition 5.12,
{⟨ξ⟩−2p = 0} ∩∂T
∗M = ∅;
this proves (5.4.11). In the interior T ∗M, we have by (5.3.12),
p = 0
=⇒

ξ −ωdx1
2x1

g = |ω|,
q = 2
x1
D
ξ −ωdx1
2x1
, dϕ −dx1
2x1
E
g −ω

.
By (5.4.7) and the Cauchy–Schwarz inequality for the metric g, for ω ∈R\0
the function q has the same sign as −ω on {p = 0}∩T ∗M. This gives (5.4.12)
and ﬁnishes the proof of (5.4.14) on T
∗M.
3. It remains to show (5.4.14) on T
∗(X \M) = {x1 ≤0}. Using (5.3.13)
we compute on Y
(5.4.15)
q = −4ξ1 + 4(2x1ξ1 −ω)ϕ′(x1).
In the interior T ∗(X \ M) ∩{p = 0} ∩{q = 0}, we have by (5.3.13),
4(x1ξ1 −ω)ξ1 + |ξ′|2
g1(x1,x′) = 0,
(5.4.16)
(2x1ξ1 −ω)ϕ′(x1) = ξ1.
(5.4.17)
Since ω̸ = 0, we have ξ1̸ = 0. Solving (5.4.17) for ω and substituting it
into (5.4.16), we get a contradiction with (5.4.6).
On the ﬁber inﬁnity ∂T
∗(X \M)∩{⟨ξ⟩−2p = 0}∩{⟨ξ⟩−1q = 0}, we have
in the coordinates (5.4.2),
4x1ˆξ2
1 + |ˆξ′|2
g1(x1,x′) = 0,
(5.4.18)
ˆξ1(2x1ϕ′(x1) −1) = 0.
(5.4.19)
Since x1 ≤0, (5.4.6) implies that 2x1ϕ′(x1) −1 < 0. Therefore, (5.4.19)
implies that ˆξ1 = 0, giving a contradiction with (5.4.18) and ﬁnishing the
proof.
□
334
5. PHASE SPACE DYNAMICS
L−
L+
bΣ−
bΣ+
ω < 0
Σ−
Σ+
L−
L+
bΣ−
bΣ+
ω = 0
L−
L+
bΣ−
bΣ+
ω > 0
Σ+
Σ−
Figure 5.5. The ﬂow of ⟨ξ⟩−1Hp, with p given by (5.3.13), projected
to the x1, ξ1 plane.
The horizontal coordinate is x1; the dashed line
is {x1 = 0}. The vertical coordinate is ξ1/(1 + ⟨ξ1⟩), so that the top
and bottom lines correspond to the ﬁber inﬁnity. The characteristic set
{⟨ξ⟩−2p = 0} is shaded. In the case ω = 0, the midline {ξ = 0} lies in
the characteristic set and consists of ﬁxed points of the ﬂow.
5.4.2. Local dynamics of the Hamiltonian ﬂow and the radial sets.
We now analyse the Hamiltonian ﬂow (5.4.1), concentrating on its behavior
on T
∗Y (see (5.3.1)). Using (5.3.13), we calculate in the coordinates induced
by (5.3.2),
Hp = 4(2x1ξ1 −ω)∂x1 −4ξ2
1∂ξ1 + Hp1,
where Hp1 is the sum of −(∂x1p1)∂ξ1 and the generator of the geodesic ﬂow
of the metric g1(x1, •).
In the coordinates (5.4.2) near the ﬁber inﬁnity ∂T
∗Y , we compute
(5.4.20)
ρHp = 4(2x1ˆξ1 −ρω)∂x1
+ 4ˆξ2
1(ˆξ1ρ∂ρ −|ˆξ′|2
g1∂ˆξ1 + ˆξ1ˆξ′ · ∂ˆξ′) + ρHp1;
the resulting ﬂow is a reparametrization of (5.4.1).
Let bΣ± be given by Lemma 5.14. Using the coordinates (5.4.2), deﬁne
the radial sets (see Figure 5.5)
(5.4.21)
L± := {ρ = 0, x1 = 0, ˆξ′ = 0, ˆξ1 = ∓1} = bΣ± ∩{x1 = 0};
5.4. PHASE SPACE DYNAMICS
335
note that L+⊔L−is the intersection of the conormal bundle to {x1 = 0} with
the ﬁber inﬁnity. See (5.7.15) below for a general relativistic interpretation
of the sets L± in terms of the red-shift trajectories.
The importance of the sets L± comes from the following
LEMMA 5.15 (Radial sources/sinks). L± are invariant under the Hamil-
tonian ﬂow (5.4.1). Moreover, L+ is a radial sink and L−is a radial source
for the ﬂow (5.4.1) in the sense of Deﬁnition E.50, for all ω ∈R.
Proof. 1. We argue in a neighborhood of L+⊔L−, using the coordinates (5.4.2)
and replacing the ﬂow (5.4.1) by its rescaling exp(tρHp). Using the function
ρ2p1(x, ξ) = |ˆξ′|2
g1, we write
L+ ⊔L−= {ρ = 0, x1 = 0, ρ2p1 = 0}.
Using (5.4.20), we compute
(5.4.22)
ρHpρ = (4ˆξ3
1 + Hp1ρ)ρ,
ρHpx1 = 8ˆξ1x1 −4ωρ,
ρHp(ρ2p1) = (8ˆξ3
1 + 2Hp1ρ)ρ2p1 + 4(ρ2∂x1p1)(2ˆξ1x1 −ωρ).
Here Hp1ρ is a symbol of order 0 and thus extends smoothly to the ﬁber
inﬁnity. We have ρ−2 = ξ2
1 + p1, thus Hp1(ρ−2) = −2ξ1∂x1p1. Since p1 is a
quadratic form in ξ′, so is ∂x1p1, and we obtain near L+ ⊔L−,
(5.4.23)
ρ2∂x1p1 = O(ρ2p1),
Hp1ρ = ˆξ1ρ2∂x1p1 = O(ρ2p1).
By (5.4.22) and (5.4.23), in a neighborhood of L± we have
±ρHp(x2
1 + ρ2p1) ≤−4(x2
1 + ρ2p1) + C0ρ|x1|,
(5.4.24)
±ρHpρ ≤−2ρ
(5.4.25)
where the constant C0 > 0 depends on ω.
2. It follows from (5.4.24), (5.4.25) that
±ρHpf ≤−2f
near L±,
f := x2
1 + ρ2p1 + C2
0ρ2,
where we have used the inequality 2C0ρ|x1| ≤x2
1 + C2
0ρ2.
Since f is a quadratic deﬁning function of L±, we see that L± are in-
variant under the ﬂow (5.4.1). Moreover, we have uniformly in (x, ξ) in a
neighborhood of L±,
e±tρHp(x, ξ) →L±
as t →∞,
ρ(e±tρHp(x, ξ)) ≤e−2tρ(x, ξ)
for t ≥0,
336
5. PHASE SPACE DYNAMICS
ξ1
ξ+
1
ξ−
1
−
ωϕ′(x1)
1 −2x1ϕ′(x1)
Figure 5.6. The graph of the left-hand side of (5.4.27), as a function of ξ1.
where for the second inequality we used (5.4.25). This shows that L+ is a
radial sink and L−is a radial source.
□
5.4.3. Global dynamics of the Hamiltonian ﬂow. We next study the
global behavior of the ﬂow on T
∗X. We use the following technical
LEMMA 5.16. For ω ∈R \ 0, we have (see Figure 5.5)
(5.4.26)
± ⟨ξ⟩−1Hpx1 > 0
on
Σ± ∩{x1 ≤0} \ L±.
REMARK. See (5.7.13) for a general relativistic interpretation of (5.4.26)
in terms of an observer being pushed farther into the black hole region.
Proof. 1. We ﬁrst consider the case of x1 < 0 and ﬁnite ξ. Fix x1 < 0, x′, ξ′.
We write the equation p = 0 using (5.3.13):
(5.4.27)
4x1ξ2
1 −4ωξ1 + |ξ′|2
g1 = 0.
This is a quadratic equation in ξ1 with discriminant 16(ω2 −x1|ξ′|2
g1) > 0,
therefore it has two roots ξ−
1 < ξ+
1 . See Figure 5.6.
By (5.4.10), (5.4.15), and (5.4.6), Σ± are characterized by the inequali-
ties
±

ξ1 +
ωϕ′(x1)
1 −2x1ϕ′(x1)

< 0.
Substituting ξ1 = −ωϕ′(x1)/(1−2x1ϕ′(x1)) into the left-hand side of (5.4.27),
we obtain a positive number. Therefore,
(x1, x′, ξ∓
1 , ξ′) ∈Σ±.
On the other hand, Hpx1 = ∂ξ1p is positive at ξ−
1 and negative at ξ+
1 ; (5.4.26)
follows.
2. The case of the ﬁber inﬁnity ∂T
∗X ∩{x1 < 0} is considered similarly,
writing the equation ⟨ξ⟩−2p = 0 in the coordinates (5.4.2) as
4x1ˆξ2
1 + |ˆξ′|2
g1 = 0
and solving it in ˆξ1.
By (5.4.21), the remaining case is x1 = 0 and ξ ﬁnite. It is handled
similarly to the ﬁrst case, with (5.4.27) now a linear equation whose only
root lies in Σ∓for ±ω > 0.
□
5.4. PHASE SPACE DYNAMICS
337
Since X is a manifold with boundary, some Hamiltonian trajectories
may exit T
∗X through the boundary X. This is formalized in
DEFINITION 5.17. We say that a trajectory γ(t) = et⟨ξ⟩−1Hp(x, ξ), (x, ξ) ∈
T
∗X, exits T
∗X at time t0 ∈R, if the projection of γ(t0) to the base lies
in {x1 = −ε} = ∂X, with ε ﬁxed in the beginning of §5.3.
Combining (5.4.26) with (5.4.11), we see that
±⟨ξ⟩Hpx1 > 0
on bΣ± \ L±.
Together with Lemma 5.15 this gives the structure of the ﬂow on the ﬁber
inﬁnity (see the proof of Lemma 5.19 below for a detailed argument; note
that the restriction of ⟨ξ⟩−1Hp to ∂T
∗X does not depend on ω by (5.3.14)):
LEMMA 5.18 (Global dynamics at ﬁber inﬁnity). Let (x, ξ) ∈bΣ±
and put γ(t) = et⟨ξ⟩−1Hp(x, ξ). Then:
1. γ(t) →L± as t →±∞.
2. If (x, ξ) /∈L±, then γ exits T
∗X at some time t0, ±t0 ≤0.
The situation on the entire T
∗X is more complicated because trajectories
may become trapped inside the manifold M (see also Figure 5.5):
LEMMA 5.19 (Global dynamics in general). There exists δ > 0 such
that for all ω ∈R \ {0} and (x, ξ) ∈T
∗X, γ(t) := et⟨ξ⟩−1Hp(x, ξ), the
following holds:
1. If (x, ξ) ∈Σ±, then either
(a) γ(t) →L± as t →±∞, or
(b) there exists t0 ≥0 such that γ(t) ∈{x1 > δ} for all t, ±t ≥t0.
2. If (x, ξ) ∈Σ± \ L±, then there exists t0 ≥0 such that either
(a) γ(t) exits T
∗X at time ∓t0, or
(b) γ(t) ∈{x1 > δ} for all t, ∓t ≥t0.
Proof. 1. We concentrate on the case (x, ξ) ∈Σ+; the case (x, ξ) ∈Σ−can
be handled similarly, reversing the direction of the ﬂow. Using (5.3.15) we
reduce to the case ω ∈{1, −1}.
By Lemma 5.15, there exists a neighborhood U+ of L+ such that
(5.4.28)
et⟨ξ⟩−1Hp(x, ξ) →L+
as t →∞
uniformly in (x, ξ) ∈U+.
By Lemma 5.16, there exists δ > 0 such that
(5.4.29)
⟨ξ⟩−1Hpx1 ≥δ
on Σ+ ∩{x1 ≤δ} \ U+.
338
5. PHASE SPACE DYNAMICS
Indeed, if (5.4.29) failed for each δ, we could ﬁnd a sequence of counterex-
amples; the limit of any its convergent subsequence would give a counterex-
ample to (5.4.26).
2.
We ﬁrst prove part 1.
Note that γ(t) ∈Σ+ for all t for which it is
well-deﬁned. Put
x1(t) := x1(γ(t)),
˙x1(t) = ⟨ξ⟩−1Hpx1(γ(t)).
By (5.4.26) we have x1(t) = −ε
⇒
˙x1(t) > 0. Thus the trajectory γ(t)
cannot exit T
∗X for positive times.
Next, if γ(t) ∈U+ for some t ≥0, then case 1(a) holds. On the other
hand, if γ(t) ∈Σ+ \ U+ for all t ≥0, then it follows from (5.4.29) that
x1(t) ≤δ ⇒
˙x1(t) ≥δ for all t ≥0. Then γ(t) ∈{x1 > δ} for all t ≥0
large enough, thus case 1(b) holds.
3.
We now prove part 2.
Assume that case 2(a) does not hold; then
γ(t) ∈Σ+ is well-deﬁned for all t ≤0. Since (x, ξ) /∈L+, we may take
a neighborhood V+ of L+ such that (x, ξ) /∈V+. By (5.4.28), there exists
T > 0 such that
et⟨ξ⟩−1Hp(U+) ⊂V+
for all t ≥T.
Since (x, ξ) /∈V+, it follows that
γ(t) ∈Σ+ \ U+
for all t ≤−T.
By (5.4.29), we have x1(t) ≤δ
⇒
˙x1(t) ≥δ for all t ≤−T.
Since
x1(t) ≥−ε for all t ≤−T, we have x1(t) > δ for all t ≤−T, thus case 2(b)
holds.
□
5.4.4. Hamiltonian ﬂow and geodesics on M. We ﬁnally study the re-
lation of Hamiltonian trajectories of p inside T ∗M to geodesics on the orig-
inal Riemannian manifold (M, g). This relation is exploited in §§5.6.3,6.2.3.
Deﬁne the smooth map
(5.4.30)
j : T ∗M \ 0 →T ∗M,
j(x, ξ) :=

x, ξ + |ξ|g
dx1
2x1

.
Then (5.3.12) implies that for each ω > 0, the characteristic set of p inter-
sected with T
∗M is the image of a rescaled cosphere bundle under j:
(5.4.31)
{⟨ξ⟩−2p = 0} ∩T
∗M = j
 {(x, ξ) ∈T ∗M : |ξ|g = ω}

.
On M, geodesics are the trajectories of the Hamiltonian ﬂow exp(tH|ξ|2g),
and they give rise to trajectories of Hp on the characteristic set as follows:
LEMMA 5.20 (Geodesics and bicharacteristics of the modiﬁed
Laplacian). Fix ω > 0 and let (x, ξ) ∈T ∗M, |ξ|g = ω. Then we have
(5.4.32)
j
 exp(tH|ξ|2g)(x, ξ)

= exp(s(t)⟨ξ⟩−1Hp)
 j(x, ξ)

5.4. PHASE SPACE DYNAMICS
339
for some smooth function s : R →R, depending on (x, ξ) and such that
s(0) = 0, s′(t) > 0 for all t. Moreover, limt→−∞s(t) = −∞.
Proof. 1. Put ˜γ(t) = (x(t), ξ(t)) := exp(tH|ξ|2g)(x, ξ). Then |ξ(t)|g = ω, thus
j(˜γ(t)) = jω(˜γ(t)),
t ∈R,
where jω : T ∗M →T ∗M is the symplectomorphism deﬁned by
jω(x, ξ) =

x, ξ + ωdx1
2x1

.
By (5.3.12), we have on T ∗M
(x1p) ◦jω = |ξ|2
g −ω2.
Since symplectomorphisms preserve Hamiltonian ﬂows, we have
∂tjω(˜γ(t)) = djω(˜γ(t))H|ξ|2g(˜γ(t)) = Hx1p
 jω(˜γ(t))

= x1(t)Hp
 jω(˜γ(t))

where x1(t) := x1(x(t)) > 0. Now (5.4.32) follows with
(5.4.33)
s(t) :=
Z t
0
x1(r)
D
ξ(r) + ωdx1
2x1
(r)
E
dr.
2.
To show that s(t) →−∞as t →−∞, we argue by contradiction,
assuming that
s−:= limt→−∞s(t) ∈(−∞, 0).
By (5.4.33) there exists a sequence tj →−∞with x1(tj) →0. Put γ(s) :=
exp(s⟨ξ⟩−1Hp)(j(x, ξ)). Using the identity
(5.4.34)
x1(t) = x1(γ(s(t)))
and taking the limit along the subsequence tj, we get x1(γ(s−)) = 0. More-
over, by (5.4.12) γ(s−) ∈Σ−∩T ∗X. Finally, x1(γ(s)) > 0 for s ∈(s−, 0].
Therefore
γ(s−) ∈Σ−∩{x1 = 0} \ L−,
⟨ξ⟩−1Hpx1(γ(s−)) = ∂s|s=s−x1(γ(s)) ≥0.
This gives a contradiction with Lemma 5.16.
□
REMARK. For a geodesic ˜γ(t) = exp(tH|ξ|2g)(x, ξ) on M, |ξ|g = ω > 0, we
have two possibilities as t →−∞(see §6.1):
• either ˜γ escapes to inﬁnity, that is x1(˜γ(t)) →0 as t →−∞,
• or ˜γ is trapped, that is x1(˜γ(t)) ≥c > 0 for some c and all t ≤0.
Lemma 5.20 together with part 1 of Lemma 5.19 shows that when ˜γ(t)
escapes as t →−∞, the corresponding trajectory of the ﬂow (5.4.1)
γ(s) := exp(s⟨ξ⟩−1Hp)(j(x, ξ)),
j(x, ξ) ∈Σ−
satisﬁes x1(γ(s)) →0 as s →−∞and thus converges to L−.
