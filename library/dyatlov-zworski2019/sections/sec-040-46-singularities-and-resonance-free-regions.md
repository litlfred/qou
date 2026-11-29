---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-040-46-singularities-and-resonance-free-regions
section_title: "Singularities and resonance free regions"
section_number: 4.6
pages: 296-308
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
REGIONS
In this section we present an abstract non-trapping condition which guaran-
tees the presence of resonance free regions for black box Hamiltonians. This
generalizes Theorem 3.10 and provides an expansion of scattered waves for
“non-trapping black boxes”. In §6.2 we will present a semiclassical version
of the non-trapping resolvent estimates, see also §6.6.
To explain the idea of the proof we ﬁrst present the result in the simpler
case of potential scattering. It improves Theorem 3.10 in the case of smooth
potential since the logarithmic region is now arbitrarily large:
4.6. SINGULARITIES AND RESONANCE FREE REGIONS
297
THEOREM 4.41 (Non-trapping estimates for smooth potentials).
Suppose that V ∈C∞
c (Rn; R), n ≥3, odd, and RV (λ) := (−∆+ V −λ2)−1,
Im λ > 0. For any M > 0 there exists C0 such that RV (λ) : L2
comp →L2
loc
continues holomorphically to
(4.6.1)
ΩM := {λ ∈C : Im λ > −M log |λ|, |λ| > C0}.
Moreover, for any χ ∈C∞
c (Rn) there exist C1 and T such that
(4.6.2)
∥χRV (λ)χ∥L2→L2 ≤C1|λ|−1eT(Im λ)−,
λ ∈ΩM.
Proof. 1. Let
UV (t) := sin t
√
−∆+ V
√
−∆+ V
,
where functions of −∆+ V are deﬁned using the spectral theorem.
Then UV (t) : L2(Rn) →H1(Rn) solves the wave equation
□V UV (t) = 0,
UV (0) = 0,
∂tUV (0) = I,
□V := ∂2
t −∆+ V.
We use the same notation for the Schwartz kernel of the operator UV (t):
UV (t)f(x) =
Z
Rn UV (t, x, y)f(y)dy,
f ∈C∞
c (Rn),
UV ∈C∞(Rt, D′(Rn
x × Rn
y)).
The sharp Huyghens principle in odd dimensions states
(4.6.3)
supp U0(t, •) = {(x, y) : |x −y| = |t|},
and singsupp U0(t) = supp U0(t).
The Huyghens principle/ﬁnite speed of propagation holds for UV :
supp UV (t, •) ⊂{(x, y) : |x −y| ≤|t|}.
The key to the proof is the following result about the singular support (see
Exercise E.15) of UV (t):
singsupp UV (t, •) = {(x, y) : |x −y| = |t|}.
(4.6.4)
This follows from general results presented in Theorem E.47 but in this
simple case can also be deduced from an explicit parametrix construction
for ∂2
t −∆+ V – see for instance [MU, §§1,4].
2. Property (4.6.4) implies the following statement. Suppose ψa ∈C∞(R ×
Rn) satisﬁes
supp ψa ⊂{(t, x) : |x| + Ta ≤t ≤|x| + Ta + 1},
Ta ≥a,
(we can take Ta = a but this generality will be useful in later) with a large
enough so that
supp V ⊂B(0, a).
298
4. BLACK BOX SCATTERING IN Rn
We claim that for χ ∈C∞
c (B(0, a))
(4.6.5)
ψaUV (t)χ ∈C∞(R; L(L2, H1)).
Since
t ≥|x| + Ta, |x −y| = t =⇒|y| ≥t −|x| ≥Ta ≥a,
we see that if (t, x) ∈supp ψa and y ∈supp χ then |x−y|̸ = t so that (4.6.4)
implies that
ψa(t, x)UV (t, x, y)χ(y) ∈C∞(Rt × R2n
(x,y)),
and that implies a stronger statement than (4.6.5).
3. Just as in (3.1.11), we can use spectral theorem to relate the propagator
UV to the resolvent by the formula
(4.6.6)
RV (λ) := F∗
t→λ(H(t)UV (t)) :=
Z ∞
0
eiλtUV (t)dt,
Im λ > 0,
where H(t) is the Heaviside function. We will use related formulas to obtain
an eﬀective expression for RV (λ).
4. For ζ ∈C∞(R) equal to 1 for s ≤1
3 and 0 for s ≥2
3 we put
(4.6.7)
ζa(x, t) := ζ(t −Ta −|x|),
so that
ζa(x, t) =
 1
t ≤|x| + Ta
0
t ≥|x| + Ta + 1.
Suppose that
supp χa ⊂B(0, a),
χa|supp V ≡1
and write
□V ζaUV (t)χa = [□V , ζa]UV (t)χa =: Fa(t),
ζaUV (t)χa|t=0 = 0,
∂t(ζaUV (t)χa)|t=0 = χa.
(4.6.8)
From (4.6.5) we deduce that
(4.6.9)
Fa(t) ∈C∞(R; L(L2, L2)).
5. Putting
(4.6.10)
eRa(λ)g := F∗
t→λ(ζaH(t)UV (t)χag),
g ∈L2
we obtain
(4.6.11)
(−∆+ V −λ2) eRa(λ)g = χag + F∗
t→λ(Fa(t))g).
We note that the Fourier transforms are well deﬁned because of the ζa(t, x)
factor and (4.6.7).
6. We will modify eRa(λ) to obtain R#
a (λ) such that
(4.6.12)
(−∆+ V −λ2)R#
a (λ) = χa(I + Ka(λ)),
4.6. SINGULARITIES AND RESONANCE FREE REGIONS
299
|x|
t
a
Ta
Ta + 1
Ca
V
supp ζaU(t)χag
supp Fa(t)g
supp Wa(t)g
Figure 4.4.
Support properties of operators appearing in the proof
of Theorem 4.41: ζaUV (t)χa, Fa(t) and Wa(t), applied to g ∈L2 –
the support of Fa(t)g is contained in the intersection of the supports of
ζaUV (t)χa and Wa(t)g. Condition (4.6.2) implies that Fa(t)g, Wa(t)g ∈
C∞.
An approximation of R(λ)χa is obtained by taking R#(λ) =
F ∗
t→λ (ζaU(t)χa + Wa(t)) which is well deﬁned because of the support
properties shown in the ﬁgure.
where K(λ) has small norm for λ ∈ΩM (see (4.6.1) for the deﬁnition of
ΩM) and R#
a (λ) satisﬁes the estimate (4.6.2). We will then have
(4.6.13)
R(λ)χa = R#
a (λ)(I + Ka(λ))−1,
from which (4.6.2) will follow.
7. The modiﬁcation is achieved by solving the free wave equation:
(4.6.14)
□0Wa(t) = −Fa(t),
Wa(0) = 0,
∂tWa(0) = 0.
We will use Wa(t) to cancel most of the second term on the right in (4.6.11).
We ﬁrst observe that (4.6.9) shows that for any g ∈L2,
Fa(t)g(x) ∈C∞(Rt, L2(Rn
x)), supp Fa(t)g(x) ⊂{(t, x) : |x|+Ta ≤|x|+Ta+1}.
Consequently, the Duhamel formula
(4.6.15)
[Wa(t)g](x) = −
Z t
0
U0(t −s, x, y)[Fa(s)g](y)dyds,
300
4. BLACK BOX SCATTERING IN Rn
and (4.6.3) show that
(4.6.16)
[Wa(t)g](x) ∈C∞(Rt, L2(Rn)).
(In fact [Wa(t)g(x)] is smooth but that is not important here.) We claim
that
(4.6.17)
supp[Wa(t)g](x) ⊂{(x, t) : |x| + Ta ≤t ≤|x| + Ca}.
The lower bound on t in the support comes from the support properties of
Fa and the ﬁnite speed of propagation. Hence we only need to check the
upper bound.
8. To establish (4.6.17) we rewrite Wa(t) as follows
(4.6.18)
Wa(t) = ζaH(t)UV (t)χa −H(t)U0(t)χa + Qa(t).
The ﬁrst two terms satisfy the support property (4.6.17) with Ca = Ta + 1
and Ca = |a| respectively.
The last term satisﬁes Qa(t) ≡0 for t ≤0, and
□0Qa(t) = □0Wa(t) −□V (ζaH(t)UV (t)χa) + V ζaH(t)UV (t)χa
−□0(H(t)U0(t)χa)
= −Fa(t) + [□V , ζa]UV (t)χa + V ζaH(t)UV (t)χ0
= V ζaH(t)UV (t)χa.
(4.6.19)
Here we used the deﬁnition of Fa(t) in (4.6.8) and the fact that
□V (H(t)UV (t)χag) = □0(H(t)U0(t)χag) = δ(t)χag,
g ∈L2.
In view of (4.6.7) the right hand side of (4.6.19) is compactly supported
in both x and t. The sharp Huyghens principle (4.6.3) and the Duhamela
formula (see (4.6.15)) show
Qa(t) = −
Z t
0
U0(t −s)V ζaUV (s)χads,
then show that for any g ∈L2, (recall that supp V ⊂B(0, a))
supp[Qa(t)g(x)] ⊂{(t, x) : ∃|y| ≤a, 0 ≤s ≤|y| + Ta + 1, |x −y| = t −s}
⊂{(t, x) : 0 ≤t ≤2a + |x| + Ta + 1}.
Hence (4.6.17) holds with Ca = 2a + Ta + 1.
In particular this means that F∗
t→λ(Wa(t)g) is well deﬁned. (This is the
crucial part of the argument: the compact support of the perturbation –
V ∈C∞
c (Rn) – forces the compact support in time of Wa(t) which compares
the truncated perturbed evolution with the free evolution.)
9. We now put
R#
a (λ)g := eRa(λ)g + F∗
t→λ(Wa(t)g),
g ∈L2,
4.6. SINGULARITIES AND RESONANCE FREE REGIONS
301
where eRa(λ) was deﬁned in (4.6.10). If
χa = 1 on supp V
(which is possible since supp V ⊂B(0, a)) then
(−∆+ V −λ2)R#
a (λ)g = χag + V F∗
t→λ(Wa(t)g)
= χa(I + Ka(λ))g,
where Ka(λ) := V F∗
t→λ(Wa(t)).
10. In view of the deﬁnitions of eRa and R#
a (λ), (4.6.2) will follow once we
show the following estimates
∥F∗
t→λζaH(t)UV (t)χa∥L2→L2 ≤C0⟨λ⟩−1eC0(Im λ)−,
χ ∈C∞
c (Rn),
(4.6.20)
∥χF∗
t→λ(Wa(t))∥L2→L2 ≤C0⟨λ⟩−1eC0(Im λ)−,
(4.6.21)
∥F∗
t→λ(V Wa(t))∥L2→L2 ≤CN⟨λ⟩−NeC1(Im λ)−,
(4.6.22)
where C0 depends on χ and a and C1 depends on a, and N is arbitrary.
11.
We start with the last two bounds.
In fact, a stronger bound than
(4.6.21) is valid: for any χ ∈C∞
c (Rn),
∥χF∗
t→λ(Wa(t))∥L2→L2 ≤CN⟨λ⟩−NeC1(Im λ)−.
In fact, the regularity property (4.6.16) and the support property (4.6.17)
imply that χWa(t) ∈C∞
c ((0, ∞); L(L2, L2)), and the bound on the Fourier
transform follows. This also implies (4.6.22) as we can take χ = V .
12. To prove (4.6.20) we use an argument similar to that in the proof of
Theorem 3.1. We ﬁrst note that
UV (t), ∂tUV (t) = O(exp C|t|)L2→L2
where the exponential growth is due to the possible presence of negative
eigenvalues of −∆+ V . Hence
χF∗
t→λ(ζaH(t)UV (t)χa) = O(eC(Im λ)−)L2→L2,
where C depends on χ and a. We also have (since UV (0) = 0)
iλχF∗
t→λ(ζaH(t)UV (t)χa) = −F∗
t→λ(ζaH(t)∂tUV (t)χa)
= O(eC(Im λ)−)L2→L2,
from which (4.6.20) follows. This completes the proof of (4.41).
□
We now move to the general black box case. The proof follows the same
strategy but we need more cut-oﬀfunctions.
All of them will be either
identically 0 or 1 in a neighbourhood of the black box.
302
4. BLACK BOX SCATTERING IN Rn
We also require an abstract condition which will replace (4.6.2). Let
P be a black box Hamiltonian in the sense of Deﬁnition 4.1. Since it is a
self-adjoint operator we use the spectral theorem to deﬁne
(4.6.23)
U(t) := sin t
√
P
√
P
.
We assume here that h = 1.
DEFINITION 4.42 (Non-trapping black box). Suppose that P is a
black box Hamiltonian and that U(t) is given by (4.6.23). We say that P is
non-trapping if
(4.6.24)
P ≥−C
for some C and if the following condition holds:
∀a > R0
∃Ta
∀χ ∈C∞
c (B(0, a)), χ|B(0,R0+ε) ≡1,
χU(t)χ|t>Ta ∈C∞((Ta, ∞); L(H, D)),
(4.6.25)
where the space D is the domain of P.
EXAMPLE. Suppose that P = −∆g where g is a Riemannian metric on
Rn, n odd, with the property that gij −δij ∈C∞
c (B(0, R0)). Suppose that
the metric is classically non-trapping that is,
∀(x, ξ) ∈T ∗Rn \ 0
π(exp tHp(x, ξ)) →∞,
t →±∞,
p(x, ξ) =
n
X
i,j=1
gij(x)ξiξj.
Here π : T ∗Rn →Rn is the natural projection and Hp is the Hamilton vector
ﬁeld of p – see Proposition E.5.
In particular this implies that for any a > 0 there exists Ta such that
|x| < a, p(x, ξ) = 1, |t| > Ta =⇒|π((exp tHp)(x, ξ))| > a.
Hence the result on propagation of singularities – see Theorem E.47 – shows
that for χ ∈C∞
c (B(0, a)) and any N > 0.
χ(sin t
p
−∆g/
p
−∆g)χ ∈C∞((Ta, ∞); L(L2(Rn), HN(Rn)).
This means that classical non-trapping for the metric g implies non-trapping
for the propagator in the sense of Deﬁnition 4.42.
We can now state a theorem relating propagation of singularities to
resonance region for general black box Hamiltonians in odd dimensions.
The proof follows the same idea as the proof of Theorem 4.41 but with more
cut-oﬀs related to the abstract black box.
4.6. SINGULARITIES AND RESONANCE FREE REGIONS
303
THEOREM 4.43 (Non-trapping estimates for black box Hamilto-
nians). Suppose that P is a black box Hamiltonian in the sense of Deﬁntion
4.1 and R(λ) : Hcomp →Dloc is the meromorphically continued resolvent.
If P is non-trapping in the sense of Deﬁnition 4.42 then for any M there
exists C0 such that R(λ) is holomorphic in
(4.6.26)
ΩM := {λ ∈C : Im λ > −M log |λ|, |λ| > C0}.
Moreover, for any χ ∈C∞
c (Rn), χ = 1 near B(0, R0) (the black box) there
exist C1 and T such that
(4.6.27)
∥χR(λ)χ∥H→H ≤C1|λ|−1eT(Im λ)−,
λ ∈ΩM.
REMARKS. 1.
The estimate (4.6.27) can be improved to an estimate
valid between H and Dα, α = 0, 1
2, 1 – see (4.6.44). That is important for
obtaining resonance expansions for data in natural spaces.
2. The condition (4.6.25) seems weaker that the condition
(4.6.28)
χU(t)χ ∈C∞((Ta, ∞); L(H, DN)),
for all N. However, diﬀerentiation of (4.6.23) with respect to t and changing
the cut-oﬀs χ shows that (4.6.27) implies the seemingly stronger statement
(4.6.28).
3. As observed in [Sj02, §3] condition (4.6.25) can be weakened to demand-
ing that
χU(t)χ ∈C∞((Ta, Ta + c); L(L2, D))
for some c > 0. That can already be seen in the proof of Theorem 4.41: we
only use (4.6.5) and for that only smoothness for in (Ta, Ta + c) for some c
is needed. See [Sj02, §3] for a slightly diﬀerent argument.
4. As pointed out in [BW13] the proof below shows that C∞in (4.6.27) can
be replaced by Ck for any k ≥0. In the case of k = 0 we obtain a resonance
free region of the form Im λ ≥−C, |λ| > C for any C – see Step 6 of the
proof: the Fourier transform of a continuous compactly supported function
is o(1)eC| Im λ|, as | Re λ| →∞. When k > 0 then we obtain a logarithmic
strip Im λ ≥−M0 log |λ|, |λ| ≥C0 for some ﬁxed M0.
Proof. 1. The operator U(t) deﬁned in (4.6.23) has the mapping property
(4.6.29)
U(t) : Dα −→Dα+ 1
2 ,
U(t) ∈C(Rt, L(DαDα+ 1
2 )),
and it solves the equation
□U(t) = 0,
U(0) = 0,
∂tU(0) = IH,
□:= ∂2
t + P.
304
4. BLACK BOX SCATTERING IN Rn
Suppose that a is chosen large enough so that supp χ ⊂B(0, a) and let
χa ∈C∞
c (B(0, a)) be equal to 1 on the support of χ. Let ψa ∈C∞(R × Rn)
satisfy
supp ψa ∩(R × Rn \ B(0, R0)) ⊂{(t, x) : |x| + Ta ≤t ≤|x| + Ta + 1},
ψa|R×B(0,R0+ε) = ψ0
a(t),
ψ0
a ∈C∞
c (Ta + R0, Ta + R0 + 1),
see Figure 4.5. In particular, u 7→ψau is well deﬁned as an operator from
C∞(R, Hloc) to intself.
Using (4.6.25) we see that
(4.6.30)
ψaU(t)χa ∈C∞(R; L(H, D)).
In fact, let χ0, χ1 ∈C∞
c (B(0, a)) satisfy χ0 ≡1 on supp χa and χ1 ≡1 on
supp χ0. Then (4.6.25) gives
(4.6.31)
χ1UV (t)χ1|t>Ta ∈C∞((Ta, ∞); L(L2, D)).
Also,
□0 ((1 −χ0)UV (t)χa) = −[□0, χ0]χ1UV (t)χa|t>Ta =: Ga(t)
Ga(t)|t>Ta ∈C∞((Ta, ∞), L(H, H1
comp(B(0, a) \ B(0, R0) )),
(the support restriction comes from −[□0, χ0] = [∆, χ0]and
(1 −χ0)UV (0)χa = 0,
(1 −χ0)∂tUV (0)χa = 0.
The Duhamel formula and the support properties of U0 (4.6.3) and Ga(t)
give
ψa(1 −χ0)UV (t)χa = ψa
Z t
0
U0(t −s) [Ga(s)|s>Ta] ds
∈C∞((Ta, ∞), L(H, D)),
(4.6.32)
see Figure 4.5. (Here we used (4.6.29) with α = 1
2.)
Since (1 −χ0)(1 −χ1) = (1 −χ1) and ψaχ1|t>Ta = ψaχ1, (4.6.31) and
(4.6.32) show (4.6.30).
2. We now modify the function ζa ∈C∞in (4.6.7) so that it is independent
of x in B(0, R0):
ζa(x, t)||x|>R0+2ε =
 1
t ≤|x| + Ta,
0
t ≥|x| + Ta + 1,
ζa(x, t)||x|<R0+ε = ζ0
a(t) =
 1
t ≤R0 + ε + Ta,
0
t ≥R0 + ε + Ta + 1.
(4.6.33)
Using ζa we put
(4.6.34)
Fa(t) := [□, ζa]U(t)ψa ∈C∞(R; L(H, D
1
2 )),
4.6. SINGULARITIES AND RESONANCE FREE REGIONS
305
|x|
t
a ≤Ta
R0
a
Ta + R0
Ta + 2R0
supp ψa
supp Ga(t)
supp(1 −χ0)
Figure 4.5.
Supports of ψa, 1 −χ0 and Ga(t) showing the validity of
(4.6.32). The cone represents the support of U(t −s) in the Duhamel
formula.
where the regularity comes from (4.6.30) and we change from D to D
1
2 (in
fact H1 since the cut-oﬀs move us outside of the “black box”) because of
the ﬁrst order operator [□, ζa] – see (4.1.9) and (4.1.10).
3. Now choose χb ∈C∞
c (B(0, a)) such that χb = 1 near B(0, R0) and χa ≡1
on supp χb and solve
(4.6.35)
□0Wa(t) = −(1 −χb)Fa(t),
Wa(t) ≡0,
t ≤0.
We then proceed as in Step 7 of Theorem 4.41 to see that for g ∈H,
supp[Wa(t)g](x) ⊂{(x, t) : |x| + Ta ≤t ≤|x| + Ca},
[Wa(t)g](x) ∈C∞(Rt, D
1
2 ).
(4.6.36)
The smoothness statement comes from (4.6.34) and to see the support prop-
erty we write
Wa(t) = (1 −χb)ζaH(t)U(t)χa −H(t)U0(t)(1 −χb)χa + Qa(t),
306
4. BLACK BOX SCATTERING IN Rn
where H(t) is the Heaviside function and where Qa(t) solves
□0Qa(t) = □0Wa(t) −(1 −χb)□(ζaH(t)U(t)χa)
+ [□0, χb]ζaH(t)U(t)χa −□0(H(t)U0(t)(1 −χb)χa)
= −(1 −χb)Fa(t) + (1 −χb)(χa + Fa(t))
+ [□0, χb]ζaH(t)U(t)χa(1 −χb)χa −χa(1 −χb)χa
= −[∆, χb]ζaH(t)U(t)χa.
For any g ∈H,
[∆, χb]ζaH(t)U(t)χa ∈L2(B(0, a) \ B(0, R0)),
that is the support is contained in a ﬁxed compact subset of Rt × Rn
x. (The
compactness in t comes from ζa.) The sharp Huyghens principle (see Step
8 of the proof of Theorem 4.41) then shows that
supp[Qa(t)g](x) ⊂{(t, x) : 0 ≤t ≤Ca + |x|}.
The lower bound on t in (4.6.36) follows from the support property of (1 −
χb)Fa(t) and the ﬁnal speed of propagation.
5. The support property in (4.6.36) allows us to deﬁne the following approx-
imation of the resolvent R(λ)χa: choose χc ∈C∞
c (B(0, a)) equal to 1 near
B(0, R0) and such that χb = 1 on supp χc and put
(4.6.37)
R#
a (λ) = F∗
t→λ (ζaH(t)U(t)χa + (1 −χc)Wa(t)) .
We note that R#
a (λ) : H →D for Im λ > 0 except for poles given by a
discrete set of eigenvalues – see Theorem 4.5, (4.6.24) and (4.6.6).
4. We calculate
(P −λ2)R#
a (λ) = χa(I + Ka(λ)),
(4.6.38)
where, using (4.6.35),
Ka(λ) := F∗
t→λ (χbFa(t) + [∆, χc]Wa(t)) .
We prove (4.6.25) by showing that
χR#
a (λ) = O(eC(Im λ)−⟨λ⟩−1)H→H,
(4.6.39)
Ka(λ) = ON(eC(Im λ)−⟨λ⟩−N)H→H,
(4.6.40)
for any N.
In fact, for Im λ > 0, in view of mapping properties of R#
a (λ) discussed
in Step 3, we have
(4.6.41)
R(λ)χa = R#
a (λ)(I + Ka(λ))−1,
and by analytic continuation in holds in ΩM: the bound (4.6.40) implies
invertibility of I + Ka(λ) there.
4.6. SINGULARITIES AND RESONANCE FREE REGIONS
307
5. To obtain (4.6.39) we proceed as in Step 12 of the proof of Theorem
4.41. Since P is bounded from below (see (4.6.24)) the functional calculus
of self-adjoint operators implies that
U(t), ∂tU(t) = O(exp C|t|)H→H.
Hence
χF∗
t→λ(ζaH(t)UV (t)χa) = O(eC(Im λ)−)H→H,
where C depends on χ and a. We also have (since U(0) = 0)
iλχF∗
t→λ(ζaH(t)U(t)χa) = −F∗
t→λ(ζaH(t)∂tU(t)χa)
= O(eC(Im λ)−)H→H.
The second term in R#
a (λ) satisﬁes an even better bound in view of (4.6.36):
F∗
t→λ(χWa(t)) = O(eC(Im λ)−⟨λ⟩−N)H→H. This proves (4.6.39).
6. It remains to show (4.6.40). Since the cut-oﬀs χb and [∆, χc] restrict t to
a compact set smoothness in t – from (4.6.34) and (4.6.36) – we obtain the
estimates O(eC(Im λ)−⟨λ⟩−N)H→H. (It is here that we need D rather than
D
1
2 in (4.6.25) as we need to apply the ﬁrst operator [∆, χc] to Wa(t).) That
completes the proof.
□
We can state a theorem about the expansion of scattered waves. The
proof follows the same lines as the proof of Theorem 2.9.
THEOREM 4.44 (Resonance expansions for non-trapping black
box Hamiltonians.). Suppose that P is a non-trapping black box Hamil-
tonian in the sense of Deﬁnition 4.42 and that that w(t) is the solution
of
(∂2
t + P)w(t) = 0 ,
w(0) = w0 ∈D
1
2comp ,
∂tw(0) = w1 ∈Hcomp .
Then, for any A > 0,
w(t) =
X
λj∈Res(P)
Im λj>−A
mR(λj)−1
X
ℓ=0
tje−iλjtfj,ℓ+ EA(t) ,
(4.6.42)
where sum is ﬁnite,
mR(λj)−1
X
ℓ=0
tℓe−iλjtfj,ℓ= Resµ=λj
 (iR(µ)w1 + λR(µ)w0) e−iµt
,
(P −λj)ℓ+1fj,ℓ= 0 ,
(4.6.43)
308
4. BLACK BOX SCATTERING IN Rn
and for any K > 0, such that supp wj ⊂B(0, K), there exist constants CK,A
and TK,A
∥EA(t)∥D ≤CK,Ae−tA 
∥w0∥D
1
2 + ∥w1∥H

,
t ≥TK,A .
Proof. To repeat the proof of Theorem 2.9 we need the following improve-
ment of the estimate (4.6.25):
(4.6.44)
∥χR(λ)χ∥H→Dα ≤C⟨λ⟩α/2−1eC(Im λ)−,
α = 0, 1, 2.
From (4.6.41) we see that it is enough to prove these estimates with R(λ)χ,
supp χ ⊂B(0, a), replaced by R#
a (λ), where R#
a (λ) is given by (4.6.37)
with χa = χ. But this follow from the support and mapping properties
of ζaU(t)χa and Wa(t) following the argument in the proof of (3.1.12) in
Theorem 3.1 with −∆replaced by P.
□
